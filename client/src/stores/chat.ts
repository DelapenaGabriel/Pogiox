import { defineStore } from 'pinia'
import { ref, watch } from 'vue'
import { realtimeService } from '../services/realtime'
import { useGameStore } from './game'

export interface ChatMessage {
  id: string
  playerId: string
  nickname: string
  avatarUrl: string | null
  text: string
  timestamp: number
  isSystem?: boolean
}

export const useChatStore = defineStore('chat', () => {
  const messages = ref<ChatMessage[]>([])
  const isOpen = ref(false)
  const unreadCount = ref(0)
  
  const gameStore = useGameStore()
  let unsubscribeGlobalEvent: (() => void) | null = null

  function initChat() {
    clearChat()
    
    if (unsubscribeGlobalEvent) {
      unsubscribeGlobalEvent()
    }
    
    unsubscribeGlobalEvent = realtimeService.on('chat_message', (payload: ChatMessage) => {
      // Don't duplicate if it's our own message echoing back strangely
      if (!messages.value.some(m => m.id === payload.id)) {
        addMessage(payload)
        
        if (!isOpen.value) {
          unreadCount.value++
        }
      }
    })

    // Listen to history sync
    realtimeService.on('chat_history', (payload: { messages: ChatMessage[] }) => {
      if (messages.value.length === 0) {
        messages.value = payload.messages
      }
    })

    // If host, broadcast history to new joiners
    realtimeService.onPresenceJoin((_key, _newPresences) => {
      if (gameStore.isHost && messages.value.length > 0) {
        realtimeService.broadcast('chat_history', { messages: messages.value })
      }
    })
  }
  
  function stopChat() {
    clearChat()
    if (unsubscribeGlobalEvent) {
      unsubscribeGlobalEvent()
      unsubscribeGlobalEvent = null
    }
  }

  function clearChat() {
    messages.value = []
    unreadCount.value = 0
  }

  function toggleChat() {
    isOpen.value = !isOpen.value
    if (isOpen.value) {
      unreadCount.value = 0
    }
  }

  function addMessage(msg: ChatMessage) {
    messages.value.push(msg)
    // Keep it reasonable by truncating history over 100
    if (messages.value.length > 100) {
      messages.value.shift()
    }
  }

  function generateId(): string {
    // crypto.randomUUID() requires a secure context (HTTPS/localhost).
    // Players on phones over LAN (http://192.168.x.x) don't have that.
    try {
      return crypto.randomUUID()
    } catch {
      return `${Date.now()}-${Math.random().toString(36).substring(2, 11)}`
    }
  }

  async function sendMessage(text: string) {
    const trimmed = text.trim()
    if (!trimmed || !gameStore.myPlayer) return

    const msg: ChatMessage = {
      id: generateId(),
      playerId: gameStore.myPlayer.id,
      nickname: gameStore.myPlayer.nickname,
      avatarUrl: gameStore.myPlayer.avatar_url,
      text: trimmed,
      timestamp: Date.now()
    }

    // Add locally for the sender immediately
    addMessage(msg)

    // Broadcast to others
    await realtimeService.broadcast('chat_message', msg)
  }

  // Auto clean up or initialize based on game session status
  watch(() => gameStore.session, (newSession) => {
    if (newSession) {
      initChat()
    } else {
      stopChat()
      isOpen.value = false
    }
  }, { immediate: true })

  return {
    messages,
    isOpen,
    unreadCount,
    toggleChat,
    sendMessage,
    addMessage,
    clearChat,
  }
})
