<script setup lang="ts">
import { computed } from 'vue'
import { useGameStore } from '../stores/game'
import { useAuthStore } from '../stores/auth'

const gameStore = useGameStore()
const authStore = useAuthStore()

const leaderboard = computed(() => gameStore.leaderboard)
const me = computed(() => gameStore.myPlayer)

// Find your own rank
const myRank = computed(() => {
  const idx = leaderboard.value.findIndex(
    (p) => p.user_id === authStore.user?.id || p.id === me.value?.id
  )
  return idx >= 0 ? idx + 1 : null
})

const myEntry = computed(() => {
  if (myRank.value === null) return null
  return leaderboard.value[myRank.value - 1]
})

const podium = computed(() => leaderboard.value.slice(0, 3))
const chasers = computed(() => leaderboard.value.slice(3, 8))

const roundLabel = computed(() => {
  if (gameStore.gameMode === 'worst_case_scenario') {
    return `Round ${gameStore.currentQuestionIndex + 1}`
  }
  return `Question ${gameStore.currentQuestionIndex + 1} of ${gameStore.totalQuestions || gameStore.questions.length}`
})

const podiumColors = [
  'bg-[#fde047]',        // 1st — clean yellow
  'bg-[#e2e8f0]',   // Silver
  'bg-[#fdba74]',   // Bronze
]

const podiumHeights = [
  'h-36 md:h-44',
  'h-24 md:h-32',
  'h-20 md:h-24',
]

// Display order: 2nd, 1st, 3rd
const podiumOrder = computed(() => {
  const items = []
  if (podium.value.length > 1) items.push({ player: podium.value[1], rank: 2 })
  if (podium.value.length > 0) items.push({ player: podium.value[0], rank: 1 })
  if (podium.value.length > 2) items.push({ player: podium.value[2], rank: 3 })
  return items
})

const isMe = (player: { id?: string; user_id?: string }) => {
  return player.user_id === authStore.user?.id || player.id === me.value?.id
}
</script>

<template>
  <div class="flex-1 w-full flex flex-col absolute inset-0 z-[150] overflow-y-auto overflow-x-hidden safe-area" style="background: linear-gradient(180deg, #ffd93d 0%, #f9a826 100%);">
    <!-- Subtle dot pattern overlay -->
    <div class="absolute inset-0 opacity-[0.06] pointer-events-none" style="background-image: radial-gradient(#000 1.5px, transparent 1.5px); background-size: 20px 20px;"></div>

    <div class="m-auto w-full max-w-lg flex flex-col items-center relative z-10 px-5 py-8">

      <!-- Round Tag -->
      <div class="lb-fade-down mb-2">
        <span class="bg-black/20 backdrop-blur-sm text-white px-3 py-1 rounded-full text-[10px] md:text-xs font-black uppercase tracking-[0.25em] inline-block border border-black/10">{{ roundLabel }}</span>
      </div>

      <!-- Title -->
      <div class="lb-fade-down mb-8" style="animation-delay: 0.05s;">
        <h2 class="text-3xl md:text-4xl font-black text-white tracking-tighter uppercase drop-shadow-lg" style="-webkit-text-stroke: 2px #111827; text-shadow: 4px 4px 0 #111827;">
          Standings
        </h2>
      </div>

      <!-- Podium -->
      <div v-if="podium.length > 0" class="flex items-end justify-center w-full mb-10 border-b-[4px] border-black pb-0 relative">
        <div
          v-for="(item, i) in podiumOrder"
          :key="item.player.id"
          class="flex flex-col items-center lb-pop-up"
          :class="item.rank === 1 ? 'w-[40%] z-30' : 'w-[30%] z-20'"
          :style="{ animationDelay: `${0.1 + i * 0.1}s` }"
        >
          <!-- Crown for 1st -->
          <div v-if="item.rank === 1" class="text-4xl md:text-5xl mb-1 drop-shadow-md lb-bounce relative z-20" style="filter: drop-shadow(0px 3px 0px black);">👑</div>

          <!-- Avatar -->
          <img
            :src="item.player.avatar_url || `https://api.dicebear.com/7.x/fun-emoji/svg?seed=${item.player.nickname}`"
            :class="[
              'rounded-full border-black object-cover bg-white mb-2',
              item.rank === 1
                ? 'w-[76px] h-[76px] md:w-24 md:h-24 border-[4px] shadow-[5px_5px_0_#111827]'
                : 'w-14 h-14 md:w-[72px] md:h-[72px] border-[3px] shadow-[3px_3px_0_#111827]',
              isMe(item.player) ? 'ring-[3px] ring-[#a855f7] ring-offset-2' : '',
            ]"
          />

          <!-- Name -->
          <p
            :class="[
              'font-black text-gray-900 truncate w-full text-center tracking-tighter uppercase px-1 leading-none',
              item.rank === 1 ? 'text-base md:text-lg' : 'text-xs md:text-sm',
            ]"
            style="-webkit-text-stroke: 0.5px #111827; text-shadow: 0 2px 4px rgba(0,0,0,0.15);"
          >
            {{ item.player.nickname }}
          </p>

          <!-- Score pill -->
          <p
            :class="[
              'bg-white border-2 border-black text-gray-900 font-black rounded-full shadow-[2px_2px_0_#111827] mb-3 mt-1',
              item.rank === 1 ? 'text-xs px-3 py-1' : 'text-[10px] px-2 py-0.5',
            ]"
          >
            {{ item.player.score?.toLocaleString() }} pts
          </p>

          <!-- Podium block -->
          <div
            :class="[podiumColors[item.rank - 1], podiumHeights[item.rank - 1]]"
            class="w-full border-[4px] border-black border-b-0 flex items-start justify-center pt-3 md:pt-4 relative overflow-hidden shadow-[inset_-4px_0_0_rgba(0,0,0,0.1)]"
          >
            <div class="absolute inset-x-0 top-0 h-1.5 bg-white/50"></div>
            <div
              :class="item.rank === 1 ? 'w-10 h-10 md:w-12 md:h-12 text-xl md:text-2xl' : 'w-7 h-7 md:w-8 md:h-8 text-sm md:text-base'"
              class="bg-white border-[3px] border-black rounded-full flex items-center justify-center font-black shadow-[2px_2px_0_#111827] relative z-10"
              :style="{ transform: `rotate(${item.rank === 1 ? 5 : item.rank === 2 ? -5 : 10}deg)` }"
            >
              {{ item.rank }}
            </div>
          </div>
        </div>
      </div>

      <!-- Chasers -->
      <div v-if="chasers.length > 0" class="w-full space-y-2.5 mb-8">
        <div
          v-for="(player, index) in chasers"
          :key="player.id"
          class="bg-white border-[3px] border-black rounded-2xl flex items-center gap-3 p-3 shadow-[4px_4px_0_#111827] lb-fade-up"
          :class="isMe(player) ? 'ring-[3px] ring-[#a855f7] ring-offset-1' : ''"
          :style="{ animationDelay: `${0.4 + index * 0.06}s` }"
        >
          <div class="bg-gray-100 border-2 border-black rounded-full w-7 h-7 flex justify-center items-center font-black text-gray-900 shadow-[2px_2px_0_#111827] shrink-0 text-xs">
            {{ index + 4 }}
          </div>
          <img
            :src="player.avatar_url || `https://api.dicebear.com/7.x/fun-emoji/svg?seed=${player.nickname}`"
            class="w-10 h-10 rounded-full border-2 border-black shadow-[2px_2px_0_#111827] object-cover shrink-0"
          />
          <div class="flex-1 min-w-0">
            <p class="font-black text-gray-900 text-sm tracking-tight uppercase leading-none truncate">{{ player.nickname }}</p>
          </div>
          <p class="font-black text-gray-900 bg-gray-100 border-2 border-black rounded-full px-2.5 py-0.5 shadow-[2px_2px_0_#111827] text-[10px] tracking-wider uppercase shrink-0">
            {{ player.score?.toLocaleString() }}
          </p>
        </div>
      </div>

      <!-- Your Position (if not already in top list) -->
      <div
        v-if="myRank && myRank > 8 && myEntry"
        class="w-full lb-fade-up" style="animation-delay: 0.6s;"
      >
        <div class="flex items-center gap-3 w-full mb-3">
          <div class="h-[2px] flex-1 bg-black/20"></div>
          <span class="text-[10px] font-black uppercase tracking-[0.2em] text-white" style="text-shadow: 0 1px 3px rgba(0,0,0,0.3);">Your Position</span>
          <div class="h-[2px] flex-1 bg-black/20"></div>
        </div>
        <div class="bg-white border-[3px] border-black rounded-2xl flex items-center gap-3 p-3 shadow-[4px_4px_0_#111827] ring-[3px] ring-[#a855f7] ring-offset-1">
          <div class="bg-gray-100 border-2 border-black rounded-full w-7 h-7 flex justify-center items-center font-black text-gray-900 shadow-[2px_2px_0_#111827] shrink-0 text-xs">
            {{ myRank }}
          </div>
          <img
            :src="myEntry.avatar_url || `https://api.dicebear.com/7.x/fun-emoji/svg?seed=${myEntry.nickname}`"
            class="w-10 h-10 rounded-full border-2 border-black shadow-[2px_2px_0_#111827] object-cover shrink-0"
          />
          <div class="flex-1 min-w-0">
            <p class="font-black text-gray-900 text-sm tracking-tight uppercase leading-none truncate">{{ myEntry.nickname }}</p>
          </div>
          <p class="font-black text-gray-900 bg-gray-100 border-2 border-black rounded-full px-2.5 py-0.5 shadow-[2px_2px_0_#111827] text-[10px] tracking-wider uppercase shrink-0">
            {{ myEntry.score?.toLocaleString() }}
          </p>
        </div>
      </div>

      <!-- "You" footer for players already visible in list -->
      <div
        v-if="myRank && myRank <= 8 && myEntry"
        class="w-full flex items-center justify-center gap-2.5 mt-4 lb-fade-up"
        style="animation-delay: 0.55s;"
      >
        <div class="bg-white/90 backdrop-blur-sm border-2 border-black rounded-full px-4 py-2 shadow-[3px_3px_0_#111827] inline-flex items-center gap-2.5">
          <img
            :src="myEntry.avatar_url || `https://api.dicebear.com/7.x/fun-emoji/svg?seed=${myEntry.nickname}`"
            class="w-6 h-6 rounded-full border-[1.5px] border-black"
          />
          <span class="text-[11px] font-black text-gray-900 uppercase tracking-wider">
            You're #{{ myRank }}
            <template v-if="myRank === 1">— Keep it up! 🔥</template>
            <template v-else-if="myRank <= 3">— Almost there!</template>
            <template v-else>— You got this! 💪</template>
          </span>
        </div>
      </div>

    </div>
  </div>
</template>

<style scoped>
.safe-area {
  padding: env(safe-area-inset-top, 0) env(safe-area-inset-right, 0) env(safe-area-inset-bottom, 2rem) env(safe-area-inset-left, 0);
}

/* Animations */
@keyframes fadeDown {
  from { opacity: 0; transform: translateY(-12px); }
  to { opacity: 1; transform: translateY(0); }
}
.lb-fade-down {
  animation: fadeDown 0.4s ease-out both;
}

@keyframes fadeUp {
  from { opacity: 0; transform: translateY(16px); }
  to { opacity: 1; transform: translateY(0); }
}
.lb-fade-up {
  animation: fadeUp 0.45s ease-out both;
}

@keyframes popUp {
  0% { opacity: 0; transform: translateY(24px) scale(0.92); }
  70% { opacity: 1; transform: translateY(-4px) scale(1.02); }
  100% { opacity: 1; transform: translateY(0) scale(1); }
}
.lb-pop-up {
  animation: popUp 0.5s cubic-bezier(0.34, 1.56, 0.64, 1) both;
}

@keyframes gentleBounce {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-6px); }
}
.lb-bounce {
  animation: gentleBounce 2.2s ease-in-out infinite;
}
</style>
