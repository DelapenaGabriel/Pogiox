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
// On mobile, switching to another app suspends the WebSocket.  When the
// user comes back, the Supabase Realtime connection is stale and every
// subsequent query or broadcast hangs.  This listener forces a reconnect.

let _lastHiddenAt = 0

function handleVisibilityChange() {
  if (document.visibilityState === 'hidden') {
    _lastHiddenAt = Date.now()
    return
  }

  // Only reconnect if the app was hidden for more than 3 seconds.
  // Short hides (e.g. notification shade) don't need it.
  const hiddenDuration = Date.now() - _lastHiddenAt
  if (hiddenDuration < 3_000) return

  console.log('[Supabase] App resumed after', Math.round(hiddenDuration / 1000), 's – reconnecting…')

  // 1. Refresh the auth session so tokens aren't expired
  supabase.auth.getSession().then(({ data }) => {
    if (data.session) {
      // Force-refresh the token if it's about to expire
      supabase.auth.refreshSession()
    }
  })

  // 2. Reconnect all realtime channels
  //    Supabase JS v2 exposes `realtime` which manages the WS connection.
  //    Calling .connect() when already connected is a safe no-op internally,
  //    but if the socket died it will re-establish the connection.
  try {
    const rt = (supabase as any).realtime
    if (rt) {
      // Disconnect first to clear stale state, then reconnect
      rt.disconnect()
      // Small delay to let the disconnect settle before reconnecting
      setTimeout(() => {
        rt.connect()
      }, 300)
    }
  } catch (e) {
    console.warn('[Supabase] Realtime reconnect failed:', e)
  }
}

if (typeof document !== 'undefined') {
  document.addEventListener('visibilitychange', handleVisibilityChange)
}
