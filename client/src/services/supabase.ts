import { createClient } from '@supabase/supabase-js'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY

if (!supabaseUrl || !supabaseAnonKey) {
  throw new Error('Missing Supabase environment variables. Set VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY in .env')
}

export const supabase = createClient(supabaseUrl, supabaseAnonKey, {
  auth: {
    persistSession: true,
    autoRefreshToken: true,
  },
  realtime: {
    params: {
      eventsPerSecond: 40,
    },
  },
})

// ── Background / Foreground reconnection ───────────────────────────
// On mobile (especially iOS PWAs), switching to another app suspends the
// WebSocket.  When the user comes back, the Supabase Realtime connection is
// stale and every subsequent broadcast hangs.  This listener does a full
// reconnect of both the low-level socket AND the game channel.

let _lastHiddenAt = 0
let _reconnectInProgress = false

async function handleVisibilityChange() {
  if (document.visibilityState === 'hidden') {
    _lastHiddenAt = Date.now()
    return
  }

  // Only reconnect if the app was hidden for more than 2 seconds.
  // Short hides (e.g. notification shade pull-down) don't need it.
  const hiddenDuration = Date.now() - _lastHiddenAt
  if (hiddenDuration < 2_000) return
  if (_reconnectInProgress) return

  _reconnectInProgress = true
  console.log('[Supabase] App resumed after', Math.round(hiddenDuration / 1000), 's – reconnecting…')

  // Dispatch a custom event so Vue components can show a "Reconnecting…" overlay
  window.dispatchEvent(new CustomEvent('app-reconnecting', { detail: { hiddenDuration } }))

  try {
    // 1. Refresh the auth session so tokens aren't expired
    const { data } = await supabase.auth.getSession()
    if (data.session) {
      await supabase.auth.refreshSession()
    }

    // 2. Reconnect the low-level Supabase Realtime socket
    try {
      const rt = (supabase as any).realtime
      if (rt) {
        rt.disconnect()
        await new Promise(resolve => setTimeout(resolve, 400))
        rt.connect()
        // Wait a moment for the socket to re-establish
        await new Promise(resolve => setTimeout(resolve, 600))
      }
    } catch (e) {
      console.warn('[Supabase] Low-level realtime reconnect error:', e)
    }

    // 3. Reconnect the game channel (re-subscribe + re-track presence)
    //    This is the critical step — the realtimeService stores the last
    //    room code, user ID, and user data so it can rejoin seamlessly.
    const { realtimeService } = await import('./realtime')
    if (realtimeService.canReconnect) {
      let success = false
      let retries = 0
      const maxRetries = 3

      while (!success && retries < maxRetries) {
        try {
          success = await realtimeService.reconnect()
        } catch (e) {
          retries++
          console.warn(`[Supabase] Channel reconnect attempt ${retries} failed:`, e)
          await new Promise(resolve => setTimeout(resolve, 500 * retries))
        }
      }

      if (success) {
        console.log('[Supabase] Channel reconnected successfully')
      } else {
        console.error('[Supabase] Channel reconnect failed after', maxRetries, 'attempts')
      }
    }

    // 4. Resume iOS AudioContext (iOS suspends it when backgrounded)
    try {
      const { Howler } = await import('howler')
      if (Howler.ctx && Howler.ctx.state === 'suspended') {
        await Howler.ctx.resume()
        console.log('[Supabase] AudioContext resumed')
      }
    } catch (e) {
      // Non-critical
    }
  } finally {
    _reconnectInProgress = false
    // Signal components that reconnection is done
    window.dispatchEvent(new CustomEvent('app-reconnected'))
  }
}

if (typeof document !== 'undefined') {
  document.addEventListener('visibilitychange', handleVisibilityChange)

  // Also handle the iOS-specific 'pageshow' event (fired when navigating back
  // to a cached page or resuming from background)
  window.addEventListener('pageshow', (e) => {
    if (e.persisted) {
      // Page was restored from bfcache — force reconnect
      _lastHiddenAt = Date.now() - 10_000
      handleVisibilityChange()
    }
  })
}

