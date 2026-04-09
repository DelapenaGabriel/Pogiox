<script setup lang="ts">
import { ref, onMounted, nextTick } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useGameStore } from '../stores/game'
import { useAuthStore } from '../stores/auth'
import { soundService } from '../services/sounds'

const router = useRouter()
const route = useRoute()
const gameStore = useGameStore()
const authStore = useAuthStore()

const codeDigits = ref(['', '', '', ''])
const inputRefs = ref<HTMLInputElement[]>([])
const isJoining = ref(false)
const errorMessage = ref('')

onMounted(async () => {
  if (!authStore.isAuthenticated) {
    await authStore.signInAnonymously()
  }

  // Pre-fill from URL param
  if (route.params.code) {
    const code = (route.params.code as string).toUpperCase()
    for (let i = 0; i < 4 && i < code.length; i++) {
      codeDigits.value[i] = code[i]
    }
  }

  nextTick(() => {
    const firstEmpty = codeDigits.value.findIndex(d => d === '')
    inputRefs.value[firstEmpty >= 0 ? firstEmpty : 0]?.focus()
  })
})

function handleInput(index: number, event: Event) {
  const target = event.target as HTMLInputElement
  let value = target.value.toUpperCase().replace(/[^A-Z0-9]/g, '')

  if (value.length > 1) {
    // Handle paste
    const chars = value.split('')
    for (let i = 0; i < 4; i++) {
      codeDigits.value[i] = chars[i] || ''
    }
    inputRefs.value[Math.min(chars.length, 3)]?.focus()
    return
  }

  codeDigits.value[index] = value
  soundService.play('click')

  if (value && index < 3) {
    inputRefs.value[index + 1]?.focus()
  }
}

function handleKeydown(index: number, event: KeyboardEvent) {
  if (event.key === 'Backspace' && !codeDigits.value[index] && index > 0) {
    inputRefs.value[index - 1]?.focus()
  }
}

async function joinGame() {
  const code = codeDigits.value.join('')
  if (code.length !== 4) {
    errorMessage.value = 'Please enter a complete 4-character code'
    return
  }

  isJoining.value = true
  errorMessage.value = ''

  try {
    await gameStore.joinGame(code)
    router.push(`/lobby/${code}`)
  } catch (err: any) {
    errorMessage.value = err.message || 'Game not found. Check the code and try again.'
    soundService.play('incorrect')
  } finally {
    isJoining.value = false
  }
}

</script>

<template>
  <div class="px-6 pt-12 flex flex-col items-center w-full">
    <!-- Back Button -->
    <div class="w-full max-w-md mb-6 flex justify-start pl-1">
      <button @click="$router.push('/')" class="btn-kinetic !py-2.5 !px-5 flex items-center gap-2 group hover:-translate-x-1 transition-all">
        <span class="material-symbols-outlined font-bold group-hover:-translate-x-1 transition-transform">arrow_back</span>
        <span class="font-extrabold uppercase tracking-widest text-sm">Back</span>
      </button>
    </div>

    <!-- Header -->
    <div class="text-center mb-10 animate-slide-up flex flex-col items-center">
      <div class="w-20 h-20 mx-auto mb-5 rounded-3xl bg-gradient-to-br from-tertiary to-tertiary-container flex items-center justify-center border-[3px] border-black shadow-[4px_4px_0_#111827] transform -rotate-3">
        <span class="material-symbols-outlined text-white text-5xl pb-1 drop-shadow-md">gamepad</span>
      </div>
      <h1 class="text-4xl sm:text-5xl font-black text-white mb-4 uppercase tracking-tighter"
          style="-webkit-text-stroke: 2px #111827; text-shadow: 4px 4px 0 #111827, 0 10px 20px rgba(0,0,0,0.2);">
        Join a Game
      </h1>
      <div class="bg-white border-[3px] border-black rounded-full px-5 py-1.5 shadow-[3px_3px_0_#111827] transform rotate-1 mt-1">
        <p class="text-gray-900 font-bold text-xs sm:text-sm tracking-widest uppercase">Enter room code</p>
      </div>
    </div>

    <!-- Code Input -->
    <div class="flex gap-3 mb-6">
      <input
        v-for="(_, index) in 4"
        :key="index"
        :ref="(el) => { if (el) inputRefs[index] = el as HTMLInputElement }"
        type="text"
        maxlength="4"
        :value="codeDigits[index]"
        @input="handleInput(index, $event)"
        @keydown="handleKeydown(index, $event)"
        class="w-16 h-20 text-center text-3xl font-extrabold text-on-surface
          bg-surface-container-low rounded-xl
          focus:bg-surface-container focus:outline-none focus:ring-4 focus:ring-primary-container/50
          transition-all duration-200 uppercase
          shadow-kinetic-sm"
        placeholder="·"
      />
    </div>

    <!-- Error Message -->
    <Transition name="page">
      <p v-if="errorMessage" class="text-error font-semibold text-sm mb-4 flex items-center gap-2">
        <span class="material-symbols-outlined text-lg">error</span>
        {{ errorMessage }}
      </p>
    </Transition>

    <!-- Join Button -->
    <button
      @click="joinGame"
      :disabled="isJoining || codeDigits.join('').length !== 4"
      class="btn-kinetic w-full max-w-xs disabled:opacity-50 disabled:cursor-not-allowed flex items-center justify-center gap-3"
    >
      <div v-if="isJoining" class="w-5 h-5 border-2 border-white border-t-transparent rounded-full animate-spin"></div>
      <span v-else class="material-symbols-outlined">login</span>
      {{ isJoining ? 'Joining...' : 'Join Lobby' }}
    </button>

    <!-- Divider -->
    <div class="flex items-center gap-4 w-full max-w-xs my-8">
      <div class="flex-1 h-px bg-surface-container-highest"></div>
      <span class="label-sm text-on-surface-variant">or</span>
      <div class="flex-1 h-px bg-surface-container-highest"></div>
    </div>

    <!-- Create Room Link -->
    <button
      @click="$router.push('/host')"
      class="btn-secondary w-full max-w-xs flex items-center justify-center gap-2"
    >
      <span class="material-symbols-outlined">add_circle</span>
      Create New Room
    </button>


  </div>
</template>
