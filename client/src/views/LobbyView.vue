<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'
import { useRouter } from 'vue-router'
import { useGameStore } from '../stores/game'
import { realtimeService } from '../services/realtime'
import { soundService } from '../services/sounds'
import QRCode from 'qrcode'

const props = defineProps<{ code: string }>()
const router = useRouter()
const gameStore = useGameStore()

const qrCodeUrl = ref('')
const connectedPlayers = ref<any[]>([])
const copied = ref(false)
const copiedLink = ref(false)

  const canStart = computed(() => gameStore.players.length >= 1 && gameStore.isHost)

  onMounted(async () => {
    // Generate QR code
    const joinUrl = `${window.location.origin}/join/${props.code}`
    qrCodeUrl.value = await QRCode.toDataURL(joinUrl, {
      width: 200,
      margin: 2,
      color: { dark: '#1c00a0', light: '#ffffff' },
    })

  // Track presence
  realtimeService.onPresenceSync((state) => {
    connectedPlayers.value = Object.values(state).flat()
  })

  realtimeService.onPresenceJoin((_key, _presences) => {
    soundService.play('join')
  })

  realtimeService.onPresenceLeave((_key, _presences) => {
    soundService.play('click')
  })

  // Reload players from DB
  await gameStore.loadPlayers()
})

// Watch for game start
watch(() => gameStore.phase, (newPhase) => {
  if (newPhase === 'countdown') {
    router.push(`/game/${props.code}`)
  }
})

async function startGame() {
  if (!canStart.value) return
  soundService.play('gamestart')
  await gameStore.startGame()
  router.push(`/game/${props.code}`)
}

function fallbackCopyTextToClipboard(text: string) {
  const textArea = document.createElement("textarea");
  textArea.value = text;
  
  // Avoid scrolling to bottom
  textArea.style.top = "0";
  textArea.style.left = "0";
  textArea.style.position = "fixed";

  document.body.appendChild(textArea);
  textArea.focus();
  textArea.select();

  try {
    const successful = document.execCommand('copy');
    if (!successful) throw new Error('Copy command was unsuccessful');
  } catch (err) {
    console.error('Fallback: Oops, unable to copy', err);
    throw err;
  } finally {
    document.body.removeChild(textArea);
  }
}

async function copyCode() {
  try {
    if (navigator.clipboard) {
      await navigator.clipboard.writeText(props.code)
    } else {
      fallbackCopyTextToClipboard(props.code)
    }
    copied.value = true
    soundService.play('click')
    setTimeout(() => { copied.value = false }, 2000)
  } catch (err) {
    console.error('Failed to copy code: ', err)
  }
}

async function shareLink() {
  const joinUrl = `${window.location.origin}/join/${props.code}`
  
  // navigator.share requires secure context (HTTPS)
  if (navigator.share && window.isSecureContext) {
    try {
      await navigator.share({
        title: 'Join my Game!',
        text: `Join my game room: ${props.code}`,
        url: joinUrl
      })
      soundService.play('click')
    } catch (err: any) {
      if (err.name !== 'AbortError') {
        copyLinkText(joinUrl) 
      }
    }
  } else {
    copyLinkText(joinUrl)
  }
}

async function copyLinkText(url: string) {
  try {
    if (navigator.clipboard) {
      await navigator.clipboard.writeText(url)
    } else {
      fallbackCopyTextToClipboard(url)
    }
    copiedLink.value = true
    soundService.play('click')
    setTimeout(() => { copiedLink.value = false }, 2000)
  } catch (err) {
    console.error('Failed to copy link: ', err)
  }
}

const showLeaveConfirm = ref(false)

async function confirmLeave() {
  showLeaveConfirm.value = false
  try {
    await gameStore.leaveSession()
  } catch (e) {
    console.error(e)
  } finally {
    router.push('/')
  }
}
</script>

<template>
  <div class="px-6 pt-8 pb-20 flex flex-col items-center w-full min-h-[100dvh]">
    <!-- Leave Confirmation Modal -->
    <Transition name="page">
      <div
        v-if="showLeaveConfirm"
        class="fixed inset-0 z-[200] bg-black/60 backdrop-blur-sm flex items-center justify-center p-5"
      >
        <div class="bg-white border-[4px] border-black rounded-3xl w-full max-w-sm shadow-[12px_12px_0_rgba(0,0,0,1)] overflow-hidden animate-bounce-in relative">
          <!-- Pattern Header -->
          <div class="h-24 bg-[#ff6b6b] border-b-[4px] border-black flex items-center justify-center relative overflow-hidden">
             <!-- Background pattern -->
             <div class="absolute inset-0 opacity-20 pointer-events-none" style="background-image: radial-gradient(#000 2px, transparent 2px); background-size: 16px 16px;"></div>
             <!-- Icon -->
             <span class="material-symbols-outlined text-white text-[64px] font-black relative z-10 drop-shadow-md">door_open</span>
          </div>
          
          <div class="p-6 text-center">
            <h2 class="text-3xl font-black uppercase text-black mb-2 leading-tight">Leave Game?</h2>
            <p class="text-black/70 font-bold mb-8 mt-2 leading-snug">
              <template v-if="gameStore.isHost && gameStore.hostMode === 'local'">This will end the game for all players on the big screen.</template>
              <template v-else-if="gameStore.isHost">This will end the game room and kick everyone out.</template>
              <template v-else>Are you sure you want to leave the room?</template>
            </p>
            
            <div class="flex gap-4">
              <button 
                @click="showLeaveConfirm = false"
                class="flex-1 bg-gray-100 border-[3px] border-black text-black font-extrabold py-3.5 px-2 rounded-2xl shadow-[4px_4px_0_rgba(0,0,0,1)] hover:-translate-y-1 hover:shadow-[6px_6px_0_rgba(0,0,0,1)] transition-all active:translate-y-1 active:shadow-none uppercase text-sm"
              >
                Cancel
              </button>
              <button 
                @click="confirmLeave"
                class="flex-1 bg-[#ff6b6b] border-[3px] border-black text-white font-extrabold py-3.5 px-2 rounded-2xl shadow-[4px_4px_0_rgba(0,0,0,1)] hover:-translate-y-1 hover:shadow-[6px_6px_0_rgba(0,0,0,1)] transition-all active:translate-y-1 active:shadow-none uppercase text-sm"
              >
                Leave
              </button>
            </div>
          </div>
        </div>
      </div>
    </Transition>

    <!-- Top Bar -->
    <div class="w-full max-w-md flex items-center justify-between mb-8 relative z-10">
      <button @click="showLeaveConfirm = true" class="w-max flex items-center gap-2 bg-white border-[3px] border-black px-4 py-2 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] hover:-translate-y-[2px] active:translate-y-[2px] active:translate-x-[2px] active:shadow-none transition-all">
        <span class="material-symbols-outlined font-black">arrow_back</span>
        <span class="font-black uppercase tracking-widest text-sm">Leave</span>
      </button>
    </div>

    <!-- Hosting Mode Badge -->
    <div class="w-full max-w-md mb-6 flex justify-center animate-slide-up" v-if="gameStore.isHost">
      <div
        class="inline-flex items-center justify-center gap-2 py-2.5 px-5 rounded-full font-black text-xs uppercase tracking-widest border-[3px] border-black shadow-[4px_4px_0_rgba(0,0,0,1)] transform -rotate-1"
        :class="gameStore.hostMode === 'local'
          ? 'bg-[#feca57] text-black'
          : 'bg-[#48dbfb] text-black'"
      >
        <span v-if="gameStore.hostMode === 'local'">📺 Local Party Mode</span>
        <span v-else>🌐 Online Mode</span>
      </div>
    </div>

    <!-- Room Code -->
    <div class="w-full max-w-md mb-8 animate-slide-up">
      <div class="bg-white border-[3px] border-black rounded-3xl p-6 text-center shadow-[6px_6px_0_rgba(0,0,0,1)] relative overflow-hidden">
        <div class="absolute -top-4 -right-4 w-16 h-16 bg-[#ff6b6b] border-[3px] border-black rounded-full shadow-[2px_2px_0_rgba(0,0,0,1)] z-0"></div>
        <p class="font-black uppercase tracking-widest text-black mb-3 relative z-10">Room Code</p>

        <button
          @click="copyCode"
          class="flex items-center justify-center gap-3 mx-auto group cursor-pointer relative z-10 bg-[#f0f0f0] border-[3px] border-black rounded-2xl px-6 py-4 shadow-[4px_4px_0_rgba(0,0,0,1)] hover:-translate-y-1 hover:bg-[#1dd1a1] transition-all active:translate-y-1 active:translate-x-1 active:shadow-none"
        >
          <h2 class="text-4xl sm:text-5xl font-black text-black tracking-[0.2em] uppercase">{{ code }}</h2>
          <div class="w-10 h-10 bg-white border-2 border-black rounded-lg flex items-center justify-center shadow-[2px_2px_0_rgba(0,0,0,1)] group-hover:rotate-12 transition-transform">
             <span class="material-symbols-outlined text-black font-black">
               {{ copied ? 'check' : 'content_copy' }}
             </span>
          </div>
        </button>

        <Transition name="bounce">
          <p v-if="copied" class="absolute left-1/2 -translate-x-1/2 -mt-2 z-20 text-sm text-black font-black uppercase tracking-widest bg-[#1dd1a1] border-2 border-black inline-block px-3 py-1 rounded-full shadow-[2px_2px_0_rgba(0,0,0,1)]">Copied!</p>
        </Transition>

        <!-- Share Link Button -->
        <div class="mt-5 flex justify-center relative z-10">
          <button
            @click="shareLink"
            class="flex items-center justify-center gap-2 bg-[#ff6b6b] border-[3px] border-black rounded-xl px-5 py-3 shadow-[4px_4px_0_rgba(0,0,0,1)] hover:-translate-y-1 hover:bg-[#ff8787] transition-all active:translate-y-1 active:translate-x-1 active:shadow-none w-full sm:w-auto"
          >
            <span class="material-symbols-outlined font-black text-black">share</span>
            <span class="font-black text-black uppercase tracking-widest text-sm">
              {{ copiedLink ? 'Link Copied!' : 'Share Link' }}
            </span>
          </button>
        </div>

        <!-- QR Code -->
        <div class="mt-6 flex justify-center relative z-10">
          <div class="bg-white p-3 rounded-2xl border-[3px] border-black shadow-[4px_4px_0_rgba(0,0,0,1)] transform rotate-2 hover:rotate-0 transition-transform">
            <img :src="qrCodeUrl" alt="QR Code" class="w-32 h-32" v-if="qrCodeUrl" />
          </div>
        </div>
        <p class="text-[10px] font-black uppercase text-black mt-4 tracking-widest relative z-10">Scan to join on another device</p>
      </div>
    </div>

    <!-- Players List -->
    <div class="w-full max-w-md mb-8">
      <div class="flex items-center justify-between mb-4">
        <div class="inline-block bg-[#feca57] border-[3px] border-black px-4 py-1.5 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] transform -rotate-1">
           <h3 class="text-lg font-black text-black uppercase tracking-widest">
             Players <span class="bg-white border-2 border-black rounded-full px-2 py-0.5 ml-1">{{ gameStore.players.length }}</span>
           </h3>
        </div>
        <span class="font-black text-[10px] uppercase tracking-widest text-black bg-[#ff9ff3] border-2 border-black px-3 py-1.5 rounded-full shadow-[2px_2px_0_rgba(0,0,0,1)]">{{ gameStore.session?.max_players }} max</span>
      </div>

      <div class="space-y-3 mt-4">
        <TransitionGroup name="list">
          <div
            v-for="player in gameStore.players"
            :key="player.id"
            class="bg-white border-[3px] border-black rounded-2xl flex items-center gap-4 p-3 shadow-[4px_4px_0_rgba(0,0,0,1)] animate-bounce-in transform hover:-translate-y-1 transition-transform"
          >
            <div class="relative">
              <img
                :src="player.avatar_url || `https://api.dicebear.com/7.x/fun-emoji/svg?seed=${player.nickname}`"
                :alt="player.nickname"
                class="w-14 h-14 rounded-full border-[3px] border-black bg-gray-100 object-cover"
              />
              <div class="absolute -bottom-1 -right-1 w-4 h-4 bg-[#1dd1a1] border-2 border-black rounded-full animate-pulse shadow-[1px_1px_0_rgba(0,0,0,1)]"></div>
            </div>
            <div class="flex-1">
              <p class="font-black text-black text-lg uppercase tracking-wide leading-tight">{{ player.nickname }}</p>
              <p class="text-xs font-bold text-gray-500 uppercase tracking-widest">Ready to play</p>
            </div>
          </div>
        </TransitionGroup>

        <!-- Empty state -->
        <div v-if="gameStore.players.length === 0" class="bg-gray-50 border-[3px] border-dashed border-gray-300 rounded-2xl text-center py-10 shadow-[inner_0_0_10px_rgba(0,0,0,0.05)]">
          <span class="material-symbols-outlined text-5xl text-gray-300 mb-3 block">group_add</span>
          <p class="text-gray-400 font-black uppercase tracking-widest">Waiting for players...</p>
        </div>
      </div>
    </div>

    <!-- Game Settings (Host Only) -->
    <div v-if="gameStore.isHost" class="w-full max-w-md mb-8">
      <div class="inline-block bg-[#48dbfb] border-[3px] border-black px-4 py-1.5 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] mb-4 transform rotate-1">
           <h3 class="text-lg font-black text-black uppercase tracking-widest">Game Settings</h3>
      </div>
      
      <div class="bg-white border-[3px] border-black rounded-2xl space-y-4 p-5 shadow-[4px_4px_0_rgba(0,0,0,1)]">
        <template v-if="gameStore.gameMode === 'worst_case_scenario'">
          <div class="flex items-center justify-between">
            <div class="flex items-center gap-3">
              <div class="w-8 h-8 bg-[#ff6b6b] border-2 border-black rounded-lg flex items-center justify-center">
                <span class="material-symbols-outlined font-black text-black text-sm">view_list</span>
              </div>
              <span class="font-black text-black uppercase tracking-wide">Scenarios</span>
            </div>
            <span class="font-black text-lg bg-[#f0f0f0] border-2 border-black px-3 rounded-lg shadow-[2px_2px_0_rgba(0,0,0,1)]">{{ gameStore.scenarios?.length || 0 }}</span>
          </div>
        </template>
        <template v-else-if="gameStore.gameMode === 'uno'">
          <div class="flex items-center justify-between">
            <div class="flex items-center gap-3">
              <div class="w-8 h-8 bg-[#ff9ff3] border-2 border-black rounded-lg flex items-center justify-center">
                <span class="material-symbols-outlined font-black text-black text-sm">timer</span>
              </div>
              <span class="font-black text-black uppercase tracking-wide">Turn Limit</span>
            </div>
            <span class="font-black text-lg bg-[#f0f0f0] border-2 border-black px-3 rounded-lg shadow-[2px_2px_0_rgba(0,0,0,1)]">
              {{ gameStore.lastSettings?.timerOverride === 'default' || !gameStore.lastSettings?.timerOverride ? '∞' : (gameStore.lastSettings?.timerOverride + 's') }}
            </span>
          </div>
        </template>
        <template v-else>
          <div class="flex items-center justify-between border-b-[3px] border-black pb-3">
            <div class="flex items-center gap-3">
              <div class="w-8 h-8 bg-[#ff9ff3] border-2 border-black rounded-lg flex items-center justify-center">
                <span class="material-symbols-outlined font-black text-black text-sm">timer</span>
              </div>
              <span class="font-black text-black uppercase tracking-wide">Time Limit</span>
            </div>
            <span class="font-black text-lg bg-[#f0f0f0] border-2 border-black px-3 rounded-lg shadow-[2px_2px_0_rgba(0,0,0,1)]">
              {{ gameStore.lastSettings?.timerOverride === 'default' || !gameStore.lastSettings?.timerOverride ? 'Mix' : (gameStore.lastSettings?.timerOverride + 's') }}
            </span>
          </div>
          <div class="flex items-center justify-between border-b-[3px] border-black pb-3">
            <div class="flex items-center gap-3">
              <div class="w-8 h-8 bg-[#feca57] border-2 border-black rounded-lg flex items-center justify-center">
                <span class="text-lg leading-none">🌀</span>
              </div>
              <span class="font-black text-black uppercase tracking-wide">Chaos Mode</span>
            </div>
            <span class="font-black text-sm uppercase tracking-widest border-2 border-black px-3 py-1 rounded-lg"
                 :class="gameStore.session?.chaos_mode ? 'bg-[#1dd1a1] shadow-[2px_2px_0_rgba(0,0,0,1)]' : 'bg-gray-200 text-gray-500'">
              {{ gameStore.session?.chaos_mode ? 'ON' : 'OFF' }}
            </span>
          </div>
          <div class="flex items-center justify-between">
            <div class="flex items-center gap-3">
              <div class="w-8 h-8 bg-[#48dbfb] border-2 border-black rounded-lg flex items-center justify-center">
                <span class="material-symbols-outlined font-black text-black text-sm">quiz</span>
              </div>
              <span class="font-black text-black uppercase tracking-wide">Questions</span>
            </div>
            <span class="font-black text-lg bg-[#f0f0f0] border-2 border-black px-3 rounded-lg shadow-[2px_2px_0_rgba(0,0,0,1)]">{{ gameStore.questions?.length || 0 }}</span>
          </div>
        </template>
      </div>
    </div>

    <!-- Start Button (Host) -->
    <div class="w-full max-w-md" v-if="gameStore.isHost">
      <button
        @click="startGame"
        :disabled="!canStart"
        class="w-full flex items-center justify-center gap-3 text-2xl font-black uppercase tracking-widest py-4 rounded-2xl border-[3px] border-black transition-all active:translate-y-[2px] active:translate-x-[2px] active:shadow-none"
        :class="canStart ? 'bg-[#1dd1a1] text-black shadow-[6px_6px_0_rgba(0,0,0,1)] hover:-translate-y-1 hover:shadow-[8px_8px_0_rgba(0,0,0,1)]' : 'bg-gray-200 text-gray-400 cursor-not-allowed'"
      >
        <span class="material-symbols-outlined text-[32px] font-black">play_arrow</span>
        Start Game
      </button>
      <p v-if="!canStart" class="text-center text-xs font-black uppercase text-gray-500 mt-4 tracking-widest">
        Need at least 1 player to start
      </p>
    </div>

    <!-- Waiting message (Player) -->
    <div v-else class="w-full max-w-md text-center mt-4">
      <div class="bg-[#f0f0f0] border-[3px] border-black rounded-2xl p-8 shadow-[6px_6px_0_rgba(0,0,0,1)] relative overflow-hidden">
        <!-- decorative elements -->
        <div class="absolute -top-4 -left-4 w-12 h-12 bg-[#48dbfb] border-[3px] border-black rounded-xl transform rotate-12 shadow-[2px_2px_0_rgba(0,0,0,1)]"></div>
        <div class="absolute -bottom-4 -right-4 w-16 h-16 bg-[#ff9ff3] border-[3px] border-black rounded-full shadow-[2px_2px_0_rgba(0,0,0,1)]"></div>
        
        <div class="w-12 h-12 border-[4px] border-black border-t-[#1dd1a1] rounded-full animate-spin mx-auto mb-6 relative z-10"></div>
        <h3 class="text-2xl font-black text-black uppercase tracking-widest leading-tight mb-2 relative z-10">Waiting for Host...</h3>
        <p class="text-sm font-bold text-gray-600 uppercase tracking-widest relative z-10">Get ready! 🎮</p>
      </div>
    </div>
  </div>
</template>

<style scoped>
.list-enter-active,
.list-leave-active {
  transition: all 0.4s ease;
}
.list-enter-from {
  opacity: 0;
  transform: translateX(-30px);
}
.list-leave-to {
  opacity: 0;
  transform: translateX(30px);
}
.list-leave-active {
  position: absolute;
  width: 100%;
}

.bounce-enter-active {
  animation: bounce-in 0.5s;
}
.bounce-leave-active {
  animation: bounce-in 0.5s reverse;
}
@keyframes bounce-in {
  0% { transform: translate(-50%, 0) scale(0); opacity: 0; }
  50% { transform: translate(-50%, -10px) scale(1.1); opacity: 1; }
  100% { transform: translate(-50%, 0) scale(1); opacity: 1; }
}
</style>
