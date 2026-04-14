<script setup lang="ts">
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { useRouter } from 'vue-router'
import { useGameStore } from '../stores/game'
import { realtimeService } from '../services/realtime'
import { soundService } from '../services/sounds'
import confetti from 'canvas-confetti'
import {
  createUnoGame,
  playCard,
  playerDrawCard,
  callUno,
  catchUno,
  forceDrawOnTimeout,
  getHostView,
  getPlayerView,
  type UnoGameState,
  type UnoHostView,
  type UnoCard,
} from '../services/unoEngine'

const router = useRouter()
const gameStore = useGameStore()

// === State ===
const hostView = ref<UnoHostView | null>(null)
const unoGameState = ref<UnoGameState | null>(null)
const turnTimerRemaining = ref(0)
const turnTimerInterval = ref<ReturnType<typeof setInterval> | null>(null)
const showWinOverlay = ref(false)
const winnerName = ref('')
const winnerScore = ref(0)
const unoCallFlash = ref(false)
const unoCallPlayerName = ref('')
const showLeaveConfirm = ref(false)

async function confirmLeave() {
  showLeaveConfirm.value = false;
  try {
    await gameStore.leaveSession();
  } catch (e) {
    console.error(e);
  } finally {
    router.push("/");
  }
}

// Clean nickname: if it looks like a raw ID, show first 6 chars
function displayName(name: string): string {
  if (!name) return 'Player'
  if (name.match(/^[0-9a-f]{8}-/) || name.startsWith('player_')) {
    return name.slice(0, 8)
  }
  return name
}

// === Computed ===
const currentPlayerName = computed(() => {
  if (!hostView.value) return ''
  const name = hostView.value.players.find(p => p.id === hostView.value!.currentPlayerId)?.nickname || ''
  return displayName(name)
})

// Position players around a table — always circular
const playerPositions = computed(() => {
  if (!hostView.value) return []
  const count = hostView.value.players.length
  const positions: { top: string; left: string; transform: string }[] = []

  // Always distribute around an ellipse for a polished circular layout
  const rx = count <= 2 ? 28 : count <= 4 ? 35 : 38
  const ry = count <= 2 ? 30 : count <= 4 ? 33 : 35
  const cx = 50
  const cy = 46
  // Start from top (- PI/2) so first player is at the top
  for (let i = 0; i < count; i++) {
    const angle = (i / count) * Math.PI * 2 - Math.PI / 2
    positions.push({
      top: `${cy + ry * Math.sin(angle)}%`,
      left: `${cx + rx * Math.cos(angle)}%`,
      transform: 'translate(-50%, -50%)',
    })
  }

  return positions
})

// Compute arrow angle from center to current player
const activePlayerIndex = computed(() => {
  if (!hostView.value) return -1
  return hostView.value.players.findIndex(p => p.id === hostView.value!.currentPlayerId)
})

const arrowAngle = computed(() => {
  if (!hostView.value || activePlayerIndex.value < 0) return 0
  const count = hostView.value.players.length
  const idx = activePlayerIndex.value
  // Same angle formula as playerPositions
  const angle = (idx / count) * Math.PI * 2 - Math.PI / 2
  return (angle * 180) / Math.PI + 90 // +90 to point the CSS arrow correctly
})

// === Helpers ===
function getCardColorClass(card: UnoCard): string {
  if (card.color === 'wild') return card.chosenColor ? `uno-card-${card.chosenColor}` : 'uno-card-wild'
  return `uno-card-${card.color}`
}

function getCardDisplay(card: UnoCard): string {
  const map: Record<string, string> = {
    skip: '⊘', reverse: '⟲', draw2: '+2', wild: '★', wild4: '+4',
  }
  return map[card.value] || card.value
}

function getSmallCardValue(card: UnoCard): string {
  const map: Record<string, string> = {
    skip: '⊘', reverse: '⟲', draw2: '+2', wild: '★', wild4: '+4',
  }
  return map[card.value] || card.value
}

function broadcastState() {
  if (!unoGameState.value) return

  hostView.value = getHostView(unoGameState.value)

  // Send per-player views to each player
  for (const player of unoGameState.value.players) {
    const pv = getPlayerView(unoGameState.value, player.id)
    realtimeService.broadcast('uno_game_state', {
      targetPlayerId: player.id,
      playerView: pv,
      hostView: hostView.value,
    })
  }

  resetTurnTimer()
}

function resetTurnTimer() {
  if (turnTimerInterval.value) {
    clearInterval(turnTimerInterval.value)
    turnTimerInterval.value = null
  }

  if (!unoGameState.value?.turnTimer) return

  turnTimerRemaining.value = unoGameState.value.turnTimer
  turnTimerInterval.value = setInterval(() => {
    turnTimerRemaining.value -= 1
    if (turnTimerRemaining.value <= 3 && turnTimerRemaining.value > 0) {
      soundService.play('tick')
    }
    if (turnTimerRemaining.value <= 0) {
      clearInterval(turnTimerInterval.value!)
      turnTimerInterval.value = null
      if (unoGameState.value) {
        forceDrawOnTimeout(unoGameState.value)
        broadcastState()
        checkWin()
      }
    }
  }, 1000)
}

function checkWin() {
  if (!unoGameState.value) return
  if (unoGameState.value.phase === 'finished' && unoGameState.value.winnerId) {
    const winner = unoGameState.value.players.find(p => p.id === unoGameState.value!.winnerId)
    winnerName.value = displayName(winner?.nickname || 'Someone')
    winnerScore.value = winner?.score || 0
    showWinOverlay.value = true
    soundService.play('victory')
    confetti({
      particleCount: 200,
      spread: 120,
      origin: { y: 0.5 },
      colors: ['#8b5cf6', '#ec4899', '#f59e0b', '#10b981', '#ff4444', '#4488ff', '#44cc44', '#ffcc00'],
    })

    // Sync UNO scores into gameStore so results page shows correct winner
    for (const unoP of unoGameState.value.players) {
      const storePlayer = gameStore.players.find(p => p.id === unoP.id)
      if (storePlayer) {
        storePlayer.score = unoP.score
      }
    }

    setTimeout(() => {
      gameStore.endGame()
    }, 8000)
  }
}

// === Lifecycle ===

// Handler for app resume
function onAppReconnected() {
  // Host re-broadcasts full state after reconnect
  if (unoGameState.value) {
    console.log("[UNO Host Display] Reconnected, re-broadcasting state");
    broadcastState();
  }
}

onMounted(() => {
  // Listen for app resume events
  window.addEventListener("app-reconnected", onAppReconnected);

  // Initialize UNO game
  const playerInfos = gameStore.players
    .filter(p => p.is_connected)
    .map(p => ({
      id: p.id,
      nickname: p.nickname,
      avatar_url: p.avatar_url,
    }))

  const timerSetting = gameStore.lastSettings?.timerOverride
  const turnTimer = timerSetting && timerSetting !== 'default' ? timerSetting as number : null

  unoGameState.value = createUnoGame(playerInfos, turnTimer)
  hostView.value = getHostView(unoGameState.value)

  // Broadcast initial state
  setTimeout(() => {
    broadcastState()
  }, 500)

  // Listen for player actions
  realtimeService.on('uno_play_card', (payload) => {
    if (!unoGameState.value) return
    const result = playCard(unoGameState.value, payload.playerId, payload.cardId, payload.chosenColor)
    if (result.success) {
      soundService.play('correct')
      checkUnoAuto()
      broadcastState()
      checkWin()
    }
  })

  realtimeService.on('uno_draw_card', (payload) => {
    if (!unoGameState.value) return
    const result = playerDrawCard(unoGameState.value, payload.playerId)
    if (result) {
      broadcastState()
    }
  })

  realtimeService.on('uno_call_uno', (payload) => {
    if (!unoGameState.value) return
    callUno(unoGameState.value, payload.playerId)
    broadcastState()
  })

  realtimeService.on('uno_catch_uno', (payload) => {
    if (!unoGameState.value) return
    catchUno(unoGameState.value, payload.catcherId, payload.targetId)
    broadcastState()
  })

  // Respond to reconnecting players requesting fresh state
  realtimeService.on('uno_request_state', (payload) => {
    if (!unoGameState.value) return
    console.log("[UNO Host Display] State requested by player:", payload.playerId);
    broadcastState()
  })
})

function checkUnoAuto() {
  if (!unoGameState.value) return
  for (const player of unoGameState.value.players) {
    if (player.hand.length === 1 && !player.calledUno) {
      callUno(unoGameState.value, player.id)
      unoCallPlayerName.value = displayName(player.nickname)
      unoCallFlash.value = true
      soundService.play('powerup')
      setTimeout(() => { unoCallFlash.value = false }, 2000)
      broadcastState()
    }
  }
}

onUnmounted(() => {
  if (turnTimerInterval.value) {
    clearInterval(turnTimerInterval.value)
  }
  window.removeEventListener("app-reconnected", onAppReconnected);
})
</script>

<template>
  <div class="flex-1 relative flex flex-col" style="z-index: 1;">

    <!-- Leave Confirm Overlay -->
    <Transition name="page">
      <div v-if="showLeaveConfirm" class="fixed inset-0 z-[600] bg-black/70 backdrop-blur-sm flex items-center justify-center" @click.self="showLeaveConfirm = false">
        <div class="bg-white border-[4px] border-black rounded-3xl p-6 shadow-[6px_6px_0_#111827] max-w-sm w-[90%] text-center animate-bounce-in relative overflow-hidden">
          <div class="absolute -top-4 -right-4 text-7xl opacity-10 rotate-12">🚪</div>
          <h3 class="text-3xl font-black text-black mb-2 uppercase tracking-tighter relative z-10">End Game?</h3>
          <p class="text-black/60 font-bold mb-6 text-sm relative z-10">This will end the game completely.</p>
          <div class="flex gap-4 relative z-20">
            <button @click="showLeaveConfirm = false" class="flex-1 bg-gray-200 border-2 border-black rounded-xl py-3 font-black text-black shadow-[3px_3px_0_#111827] active:translate-y-1 active:shadow-none transition-all">
              STAY
            </button>
            <button @click="confirmLeave" class="flex-1 bg-red-500 border-2 border-black rounded-xl py-3 font-black text-white shadow-[3px_3px_0_#111827] active:translate-y-1 active:shadow-none transition-all">
              END
            </button>
          </div>
        </div>
      </div>
    </Transition>

    <!-- UNO Call Flash -->
    <Transition name="page">
      <div v-if="unoCallFlash"
           class="fixed inset-0 z-[300] flex flex-col items-center justify-center pointer-events-none gap-3">
        <div class="text-[10rem] font-black text-red-500"
             style="text-shadow: 0 0 60px rgba(255,0,0,0.8), 0 0 120px rgba(255,0,0,0.4); animation: unoCallFlash 1.8s ease-out forwards;">
          UNO!
        </div>
        <div class="bg-white border-[4px] border-black rounded-full px-8 py-3 shadow-[6px_6px_0_#111827] animate-bounce-in">
          <span class="text-black font-black text-2xl uppercase tracking-wider">{{ unoCallPlayerName }}</span>
        </div>
      </div>
    </Transition>

    <!-- Win Overlay -->
    <Transition name="page">
      <div v-if="showWinOverlay"
           class="fixed inset-0 z-[250] bg-black/70 backdrop-blur-md flex items-center justify-center">
        <div class="text-center animate-bounce-in">
          <div class="text-8xl mb-6" style="filter: drop-shadow(0 6px 0 black);">🏆</div>
          <div class="bg-white border-[5px] border-black rounded-3xl px-10 py-6 shadow-[8px_8px_0_#111827] transform rotate-1">
            <h2 class="text-5xl font-black text-black mb-2 uppercase tracking-tighter">
              {{ winnerName }} Wins!
            </h2>
            <div class="bg-[#feca57] border-[3px] border-black rounded-full px-5 py-1.5 inline-block shadow-[3px_3px_0_#111827] mt-2">
              <span class="text-black font-black text-xl">+{{ winnerScore }} pts</span>
            </div>
          </div>
        </div>
      </div>
    </Transition>

    <!-- Top Bar -->
    <div v-if="hostView" class="px-6 pt-5 pb-3 flex items-center justify-between relative z-10">
      <div class="flex items-center gap-3">
        <button @click="showLeaveConfirm = true" class="w-8 h-8 rounded-full bg-red-500 border-2 border-black flex items-center justify-center shadow-[2px_2px_0_#111827] hover:bg-red-400 active:translate-y-0.5 active:shadow-[0_0_0_#111827] transition-all shrink-0">
          <span class="material-symbols-outlined text-white text-sm font-bold">close</span>
        </button>
        <span class="text-xs bg-white border-2 border-black text-black font-black px-3 py-1.5 rounded-full shadow-[2px_2px_0_#111827] uppercase tracking-widest">
          📺 LOCAL
        </span>
        <div class="flex items-center gap-2 bg-white border-2 border-black rounded-full px-3 py-1.5 shadow-[2px_2px_0_#111827]">
          <div class="uno-color-dot" :class="hostView.currentColor"></div>
          <span class="text-black text-sm font-black">
            {{ hostView.direction === 1 ? '↻ Clockwise' : '↺ Counter' }}
          </span>
        </div>
      </div>

      <div class="flex items-center gap-3">
        <!-- Pending Draw -->
        <span v-if="hostView.pendingDraw > 0"
              class="bg-red-500 text-white text-sm font-black px-4 py-1.5 rounded-full animate-pulse border-2 border-black shadow-[3px_3px_0_#111827]">
          +{{ hostView.pendingDraw }} Draw
        </span>

        <!-- Turn Timer -->
        <div v-if="hostView.turnTimer && turnTimerRemaining > 0"
             class="bg-white border-[3px] border-black shadow-[4px_4px_0_#111827] rounded-full px-4 py-1.5 flex items-center gap-2"
             :class="{ '!border-red-500 !bg-red-50': turnTimerRemaining <= 5 }">
          <span class="material-symbols-outlined text-black text-base filled">timer</span>
          <span class="text-black font-black text-lg tabular-nums"
                :class="{ '!text-red-600': turnTimerRemaining <= 5 }">
            {{ turnTimerRemaining }}s
          </span>
        </div>

        <!-- Players Count -->
        <div class="flex items-center gap-1.5 bg-white border-2 border-black rounded-full px-3 py-1.5 shadow-[2px_2px_0_#111827]">
          <span class="material-symbols-outlined text-black text-sm">group</span>
          <span class="text-black font-black text-sm">{{ hostView.players.length }}</span>
        </div>
      </div>
    </div>

    <!-- Game Area with Players around table -->
    <div v-if="hostView" class="flex-1 relative" style="z-index: 1;">

      <!-- Players positioned around the table -->
      <div v-for="(player, idx) in hostView.players" :key="player.id"
           class="absolute z-10"
           :style="playerPositions[idx]">
        <div class="uno-player-slot" :class="{ active: player.id === hostView.currentPlayerId }">
          <!-- Avatar with turn ring -->
          <div class="uno-player-avatar-ring"
               :class="player.id === hostView.currentPlayerId ? 'active' : 'inactive'"
               style="width: 64px; height: 64px;">
            <div class="uno-player-avatar" style="font-size: 1.5rem;">
              <img v-if="player.avatar_url" :src="player.avatar_url" :alt="player.nickname" />
              <span v-else>{{ player.nickname.charAt(0).toUpperCase() }}</span>
            </div>
          </div>

          <!-- Name -->
          <span class="uno-player-name-tag"
                :class="{ 'active': player.id === hostView.currentPlayerId }">
            {{ player.nickname }}
          </span>

          <!-- Card Stack -->
          <div class="flex items-center gap-1">
            <div class="uno-card-stack">
              <div v-for="i in Math.min(player.cardCount, 7)" :key="i"
                   class="uno-card-mini-back"></div>
            </div>
            <span class="text-black bg-white border border-black rounded-full px-2 text-xs font-black ml-1 shadow-[1px_1px_0_#111827]">{{ player.cardCount }}</span>
          </div>

          <!-- UNO Badge -->
          <div v-if="player.calledUno"
               class="bg-red-500 text-white text-[10px] font-black px-2.5 py-0.5 rounded-full border-2 border-black shadow-[2px_2px_0_#111827] animate-pulse">
            UNO!
          </div>
        </div>
      </div>

      <!-- Spotlight + Arrow pointing to current player -->
      <div v-if="hostView.phase === 'playing'" class="uno-spotlight-container">
        <!-- Spotlight beam -->
        <div class="uno-spotlight-beam"
             :style="{ transform: `rotate(${arrowAngle}deg)` }">
          <div class="uno-spotlight-ray"></div>
        </div>
        <!-- Arrow -->
        <div class="uno-turn-arrow"
             :style="{ transform: `rotate(${arrowAngle}deg)` }">
          <div class="uno-turn-arrow-head">
            <span class="material-symbols-outlined filled">arrow_upward</span>
          </div>
        </div>
      </div>

      <!-- Center Play Area -->
      <div class="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 flex items-center gap-10 z-20">
        <!-- Draw Pile -->
        <div class="flex flex-col items-center gap-2">
          <div class="relative">
            <!-- Stacked look -->
            <div class="uno-card uno-card-back absolute -top-1 -left-1 pointer-events-none" style="opacity: 0.4; transform: rotate(-3deg);"></div>
            <div class="uno-card uno-card-back relative pointer-events-none" style="width: 80px; height: 120px;">
              <span class="uno-card-back-label" style="font-size: 1.2rem;">UNO</span>
            </div>
          </div>
          <span class="text-black bg-white border-2 border-black rounded-full px-3 py-0.5 shadow-[2px_2px_0_#111827] text-[10px] font-black uppercase tracking-widest">
            Draw ({{ hostView.drawPileCount }})
          </span>
        </div>



        <!-- Discard Pile -->
        <div class="flex flex-col items-center gap-2 relative">
          <div class="uno-discard-glow"
               :class="`uno-discard-glow-${hostView.currentColor}`"
               style="width: 140px; height: 180px;"></div>
          <div v-if="hostView.topDiscard"
               class="uno-card relative z-10 pointer-events-none"
               :class="getCardColorClass(hostView.topDiscard)"
               style="width: 90px; height: 135px; transform: none;">
            <span class="uno-card-value-sm" style="font-size: 0.8rem; top: 8px; left: 10px;">
              {{ getSmallCardValue(hostView.topDiscard) }}
            </span>
            <span class="uno-card-value" style="font-size: 2.6rem;">
              {{ getCardDisplay(hostView.topDiscard) }}
            </span>
            <span class="uno-card-value-sm-br" style="font-size: 0.8rem; bottom: 8px; right: 10px;">
              {{ getSmallCardValue(hostView.topDiscard) }}
            </span>
          </div>
        </div>
      </div>

      <!-- Current Turn Banner -->
      <div class="absolute bottom-6 left-1/2 -translate-x-1/2 z-20">
        <div v-if="hostView.phase === 'playing'"
             class="bg-white border-[4px] border-black rounded-2xl px-8 py-4 text-center shadow-[6px_6px_0_#111827] transform -rotate-1">
          <p class="text-black/50 text-xs font-black uppercase tracking-widest mb-1">Current Turn</p>
          <p class="text-black text-2xl font-black">{{ currentPlayerName }}</p>
        </div>
      </div>
    </div>



    <!-- Loading -->
    <div v-if="!hostView" class="flex-1 flex items-center justify-center relative z-10">
      <div class="text-center">
        <div class="w-20 h-20 border-[6px] border-black border-t-white rounded-full shadow-[4px_4px_0_#111827] animate-spin mx-auto mb-6"></div>
        <div class="bg-white border-[3px] border-black rounded-full px-6 py-2 shadow-[4px_4px_0_#111827] inline-block transform rotate-1">
          <p class="text-black font-black text-2xl uppercase tracking-widest">Shuffling Deck...</p>
        </div>
      </div>
    </div>
  </div>
</template>
