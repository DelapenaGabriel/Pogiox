import { supabase } from './supabase'
import type { RealtimeChannel } from '@supabase/supabase-js'

export type GameEvent =
  | 'question_start'
  | 'question_end'
  | 'game_over'
  | 'chaos_effect'
  | 'answer_submit'
  | 'reaction'
  | 'power_up_use'
  | 'player_ready'
  | 'game_start'
  | 'timer_sync'
  | 'leaderboard_update'
  | 'show_leaderboard'
  | 'game_restart'
  | 'host_left'
  // Worst-Case Scenario events
  | 'victim_selected'
  | 'wheel_result'
  | 'victim_rank_locked'
  | 'chip_reveal'
  | 'round_scores'
  | 'player_answered'
  | 'chat_message'
  | 'chat_history'
  // UNO events
  | 'uno_game_state'
  | 'uno_play_card'
  | 'uno_draw_card'
  | 'uno_call_uno'
  | 'uno_catch_uno'
  | 'uno_choose_color'
  | 'uno_turn_timeout'
  | 'uno_request_state'

export interface BroadcastPayload {
  event: GameEvent
  payload: Record<string, any>
}

export class RealtimeService {
  private channel: RealtimeChannel | null = null
  private listeners: Map<GameEvent, Set<(payload: any) => void>> = new Map()
  private presenceSyncListeners: Set<(state: Record<string, any>) => void> = new Set()
  private presenceJoinListeners: Set<(key: string, presences: any[]) => void> = new Set()
  private presenceLeaveListeners: Set<(key: string, presences: any[]) => void> = new Set()

  // Track connection info so we can reconnect after background resume
  private _lastRoomCode: string | null = null
  private _lastUserId: string | null = null
  private _lastUserData: Record<string, any> = {}
  private _reconnecting = false

  get isConnected() {
    if (!this.channel) return false
    // Check if the underlying socket is actually open
    try {
      const state = (this.channel as any).state
      return state === 'joined' || state === 'joining'
    } catch {
      return this.channel !== null
    }
  }

  async joinRoom(roomCode: string, userId: string, userData: Record<string, any> = {}) {
    // Clean up existing channel
    if (this.channel) {
      try {
        await supabase.removeChannel(this.channel)
      } catch (e) {
        console.warn('[Realtime] Error removing old channel:', e)
      }
    }

    // Store connection info for reconnection
    this._lastRoomCode = roomCode
    this._lastUserId = userId
    this._lastUserData = { ...userData }

    this.channel = supabase.channel(`game:${roomCode}`, {
      config: {
        presence: {
          key: userId,
        },
      },
    })

    // Set up broadcast listeners
    this.channel.on('broadcast', { event: '*' }, (msg: any) => {
      const event = msg.event as GameEvent
      const handlers = this.listeners.get(event)
      if (handlers) {
        handlers.forEach(handler => handler(msg.payload))
      }
    })

    // Set up presence listeners *before* subscribing
    this.channel.on('presence', { event: 'sync' }, () => {
      if (!this.channel) return
      const state = this.channel.presenceState()
      this.presenceSyncListeners.forEach(handler => handler(state))
    })
    
    this.channel.on('presence', { event: 'join' }, ({ key, newPresences }) => {
      this.presenceJoinListeners.forEach(handler => handler(key, newPresences))
    })
    
    this.channel.on('presence', { event: 'leave' }, ({ key, leftPresences }) => {
      this.presenceLeaveListeners.forEach(handler => handler(key, leftPresences))
    })

    // Subscribe and track presence with a timeout
    await Promise.race([
      new Promise<void>((resolve, reject) => {
        this.channel!.subscribe(async (status) => {
          if (status === 'SUBSCRIBED') {
            try {
              await this.channel!.track({
                userId,
                ...userData,
                online_at: new Date().toISOString(),
              })
              resolve()
            } catch (e) {
              reject(e)
            }
          } else if (status === 'CHANNEL_ERROR' || status === 'TIMED_OUT') {
            reject(new Error(`Channel subscription failed: ${status}`))
          }
        })
      }),
      new Promise<void>((_, reject) =>
        setTimeout(() => reject(new Error('Channel subscription timed out')), 10_000)
      ),
    ])

    return this.channel
  }

  /**
   * Re-establish the channel after a background disconnect.
   * Preserves all existing event listeners.
   */
  async reconnect(): Promise<boolean> {
    if (this._reconnecting) return false
    if (!this._lastRoomCode || !this._lastUserId) return false

    this._reconnecting = true
    console.log('[Realtime] Reconnecting to room:', this._lastRoomCode)

    try {
      // Remove the dead channel
      if (this.channel) {
        try {
          await supabase.removeChannel(this.channel)
        } catch {
          // Ignore errors when removing a dead channel
        }
        this.channel = null
      }

      // Rejoin — this re-uses the stored listeners (they're in the Maps/Sets,
      // not on the channel object, so they survive the channel swap)
      await this.joinRoom(this._lastRoomCode, this._lastUserId, this._lastUserData)
      console.log('[Realtime] Reconnected successfully')
      return true
    } catch (e) {
      console.error('[Realtime] Reconnect failed:', e)
      return false
    } finally {
      this._reconnecting = false
    }
  }

  onPresenceSync(callback: (state: Record<string, any>) => void) {
    this.presenceSyncListeners.add(callback)
  }

  onPresenceJoin(callback: (key: string, newPresences: any[]) => void) {
    this.presenceJoinListeners.add(callback)
  }

  onPresenceLeave(callback: (key: string, leftPresences: any[]) => void) {
    this.presenceLeaveListeners.add(callback)
  }

  on(event: GameEvent, callback: (payload: any) => void) {
    if (!this.listeners.has(event)) {
      this.listeners.set(event, new Set())
    }
    this.listeners.get(event)!.add(callback)

    // Return unsubscribe function
    return () => {
      this.listeners.get(event)?.delete(callback)
    }
  }

  async broadcast(event: GameEvent, payload: Record<string, any>) {
    if (!this.channel) {
      console.warn('No channel connected, attempting reconnect…')
      const reconnected = await this.reconnect()
      if (!reconnected || !this.channel) {
        console.error('Broadcast failed: could not reconnect')
        return
      }
    }
    await this.channel.send({
      type: 'broadcast',
      event,
      payload,
    })
  }

  async leaveRoom() {
    if (this.channel) {
      await this.channel.untrack()
      await supabase.removeChannel(this.channel)
      this.channel = null
      this.listeners.clear()
      this.presenceSyncListeners.clear()
      this.presenceJoinListeners.clear()
      this.presenceLeaveListeners.clear()
    }
    this._lastRoomCode = null
    this._lastUserId = null
    this._lastUserData = {}
  }

  getPresenceState() {
    return this.channel?.presenceState() ?? {}
  }

  /** Whether we have room info to reconnect to */
  get canReconnect() {
    return !!this._lastRoomCode && !!this._lastUserId
  }
}

// Singleton instance
export const realtimeService = new RealtimeService()

