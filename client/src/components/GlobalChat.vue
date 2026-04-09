<script setup lang="ts">
import { ref, watch, nextTick } from 'vue'
import { useChatStore } from '../stores/chat'
import { useGameStore } from '../stores/game'

const chatStore = useChatStore()
const gameStore = useGameStore()
const chatInput = ref('')
const messagesContainer = ref<HTMLElement | null>(null)

// Auto-scroll to bottom whenever messages update
watch(() => chatStore.messages, async () => {
  if (chatStore.isOpen) {
    await nextTick()
    if (messagesContainer.value) {
      messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
    }
  }
}, { deep: true })

// Also scroll on open
watch(() => chatStore.isOpen, async (isOpen) => {
  if (isOpen) {
    await nextTick()
    if (messagesContainer.value) {
      messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
    }
  }
})

function formatTime(ms: number) {
  const d = new Date(ms)
  return d.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })
}

function handleSend() {
  if (chatInput.value.trim()) {
    chatStore.sendMessage(chatInput.value)
    chatInput.value = ''
  }
}

function toggle() {
  chatStore.toggleChat()
}
</script>

<template>
  <div class="fixed bottom-4 right-4 z-[999] pointer-events-none flex flex-col items-end">
    
    <!-- Drawer Overlay -->
    <Transition name="slide-up">
      <div 
        v-if="chatStore.isOpen" 
        class="bg-white pointer-events-auto border-4 border-black rounded-xl w-80 sm:w-96 h-[500px] max-h-[70vh] flex flex-col mb-4 brutal-shadow flex-shrink-0"
      >
        <!-- Header -->
        <div class="bg-[#FFE066] border-b-4 border-black p-3 flex justify-between items-center rounded-t-lg flex-shrink-0">
          <h3 class="font-black text-lg uppercase tracking-wider">Lobby Chat</h3>
          <button 
            @click="toggle"
            class="hover:bg-white p-1 rounded border-2 border-transparent hover:border-black transition-colors"
          >
            ❌
          </button>
        </div>

        <!-- Messages Area -->
        <div 
          ref="messagesContainer"
          class="flex-1 overflow-y-auto p-4 space-y-3 bg-[#fdfbf7]"
        >
          <div v-if="chatStore.messages.length === 0" class="h-full flex items-center justify-center text-gray-500 font-bold text-center opacity-50">
            No messages yet.<br>Be the first to say hi!
          </div>

          <div 
            v-for="msg in chatStore.messages" 
            :key="msg.id"
            class="flex gap-2 w-full mt-2"
            :class="msg.playerId === gameStore.myPlayer?.id ? 'flex-row-reverse' : 'flex-row'"
          >
            <!-- Avatar -->
            <div class="flex-shrink-0 mt-3">
              <img 
                v-if="msg.avatarUrl" 
                :src="msg.avatarUrl" 
                class="w-8 h-8 rounded-full border-2 border-black object-cover bg-white" 
                :alt="msg.nickname"
              />
              <div 
                v-else 
                class="w-8 h-8 rounded-full border-2 border-black bg-gray-200 flex items-center justify-center font-bold text-xs uppercase"
              >
                {{ msg.nickname.substring(0, 2) }}
              </div>
            </div>

            <!-- Message Content -->
            <div 
              class="flex flex-col max-w-[80%]"
              :class="msg.playerId === gameStore.myPlayer?.id ? 'items-end' : 'items-start'"
            >
              <span class="text-[10px] font-bold mb-0.5 opacity-60 px-1 flex gap-1 items-center">
                {{ msg.nickname }} <span>•</span> <span class="font-normal">{{ formatTime(msg.timestamp) }}</span>
              </span>
              <div 
                class="px-3 py-2 rounded-xl border-2 border-black break-words inline-block text-sm"
                :class="msg.playerId === gameStore.myPlayer?.id ? 'bg-[#98FF98] rounded-tr-none' : 'bg-white rounded-tl-none shadow-[2px_2px_0px_0px_rgba(0,0,0,1)]'"
              >
                {{ msg.text }}
              </div>
            </div>
          </div>
        </div>

        <!-- Input Area -->
        <div class="p-3 border-t-4 border-black bg-white rounded-b-lg flex gap-2 flex-shrink-0">
          <input 
            v-model="chatInput"
            @keyup.enter="handleSend"
            type="text" 
            placeholder="Type a message..."
            class="flex-1 border-2 border-black rounded-lg px-3 py-2 focus:outline-none focus:ring-2 focus:ring-[#FFE066] font-medium"
          />
          <button 
            @click="handleSend"
            class="bg-[#FF6B6B] text-white px-4 py-2 rounded-lg border-2 border-black font-black hover:translate-y-px hover:shadow-none shadow-[2px_2px_0px_0px_rgba(0,0,0,1)] transition-all"
          >
            Send
          </button>
        </div>
      </div>
    </Transition>

    <!-- Floating Action Button -->
    <button 
      v-if="!chatStore.isOpen"
      @click="toggle"
      class="pointer-events-auto bg-[#4ECDC4] hover:bg-[#45b8b0] text-black w-16 h-16 rounded-full border-4 border-black flex items-center justify-center text-2xl brutal-shadow hover:translate-y-1 hover:shadow-[2px_2px_0px_0px_rgba(0,0,0,1)] transition-all relative z-[999]"
    >
      💬
      <!-- Unread Badge -->
      <Transition name="pop">
        <div 
          v-if="chatStore.unreadCount > 0"
          class="absolute -top-2 -right-2 bg-[#FF6B6B] text-white text-xs font-black w-6 h-6 rounded-full border-2 border-black flex items-center justify-center animate-bounce"
        >
          {{ chatStore.unreadCount > 99 ? '99+' : chatStore.unreadCount }}
        </div>
      </Transition>
    </button>
  </div>
</template>

<style scoped>
.brutal-shadow {
  box-shadow: 4px 4px 0px 0px rgba(0,0,0,1);
}

.slide-up-enter-active,
.slide-up-leave-active {
  transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
}

.slide-up-enter-from,
.slide-up-leave-to {
  opacity: 0;
  transform: translateY(20px) scale(0.95);
}

.pop-enter-active,
.pop-leave-active {
  transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
}
.pop-enter-from,
.pop-leave-to {
  transform: scale(0);
}
</style>
