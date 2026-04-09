<script setup lang="ts">
import { useGameStore } from '../stores/game'
import { computed } from 'vue'

const gameStore = useGameStore()

const victim = computed(() => gameStore.players.find(p => p.id === gameStore.victimId))

const wheelModifierLabel = computed(() => {
  switch (gameStore.wheelModifier) {
    case 'bad_is_good': return 'Bad is Good'
    case 'score_your_chips': return 'Score Your Chips'
    default: return 'Standard'
  }
})

const wheelModifierDescription = computed(() => {
  switch (gameStore.wheelModifier) {
    case 'bad_is_good': return 'Bonus points for nailing #1!'
    case 'score_your_chips': return 'Your own chips earn points!'
    default: return '1 point per matching position'
  }
})

const wheelModifierEmoji = computed(() => {
  switch (gameStore.wheelModifier) {
    case 'bad_is_good': return '🔥'
    case 'score_your_chips': return '🎰'
    default: return '⚡'
  }
})

const getChipOption = (optionId: string) => {
  return gameStore.currentScenario?.options.find(o => o.id === optionId)?.item_name || '?'
}

const getMatchers = (position: number) => {
  if (gameStore.phase !== 'chip_reveal' && gameStore.phase !== 'question_results') return []
  if (position > gameStore.chipRevealIndex && gameStore.phase === 'chip_reveal') return []
  
  const optionId = gameStore.victimRanking[position]
  const matchers: string[] = []
  
  gameStore.guesserSubmissions.forEach((ranking, playerId) => {
    if (ranking[position] === optionId) {
      const p = gameStore.players.find(pl => pl.id === playerId)
      if (p) matchers.push(p.nickname)
    }
  })
  
  return matchers
}

const showRevealForPosition = (position: number) => {
  return gameStore.phase === 'question_results' || (gameStore.phase === 'chip_reveal' && position <= gameStore.chipRevealIndex)
}

const rankColors = ['bg-amber-400', 'bg-orange-400', 'bg-rose-400', 'bg-purple-400', 'bg-indigo-400', 'bg-cyan-400']
const rankEmojis = ['👑', '🥈', '🥉', '4️⃣', '5️⃣', '6️⃣']
</script>

<template>
  <div class="w-full flex-1 flex flex-col animate-slide-up">
    
    <!-- VICTIM SELECTION -->
    <div v-if="gameStore.phase === 'victim_selection'" class="flex-1 flex flex-col items-center justify-center text-center p-6 relative">
      <!-- Decorative background circles -->
      <div class="absolute inset-0 pointer-events-none overflow-hidden">
        <div class="absolute top-[-60px] left-[-60px] w-[200px] h-[200px] bg-[#ff6b6b]/20 rounded-full blur-2xl wcs-pulse-slow"></div>
        <div class="absolute bottom-[-80px] right-[-40px] w-[240px] h-[240px] bg-[#feca57]/20 rounded-full blur-2xl wcs-pulse-slow" style="animation-delay: 1s;"></div>
      </div>

      <!-- Title with dramatic styling  -->
      <div class="relative z-10 mb-8">
        <div class="bg-black text-white px-6 py-2 rounded-full inline-flex items-center gap-2 shadow-[4px_4px_0_rgba(0,0,0,0.3)] border-2 border-white/20 wcs-slide-down">
          <span class="text-xl">🎯</span>
          <span class="font-black uppercase tracking-widest text-sm">Next Victim</span>
        </div>
      </div>

      <!-- Victim Card with spotlight effect -->
      <div class="relative z-10 wcs-zoom-in">
        <!-- Animated ring behind avatar -->
        <div class="w-[180px] h-[180px] mx-auto relative mb-6">
          <div class="absolute inset-[-6px] rounded-full wcs-ring-spin" style="background: conic-gradient(from 0deg, #ff6b6b, #feca57, #1dd1a1, #48dbfb, #ff6b6b); padding: 6px;">
            <div class="w-full h-full rounded-full bg-white"></div>
          </div>
          <img :src="victim?.avatar_url || `https://api.dicebear.com/7.x/fun-emoji/svg?seed=${victim?.nickname}`" 
               class="w-[180px] h-[180px] rounded-full border-[5px] border-white shadow-[0_12px_40px_rgba(0,0,0,0.3)] bg-white relative z-10 object-cover" />
          <!-- Glow effect -->
          <div class="absolute inset-0 rounded-full shadow-[0_0_60px_rgba(255,107,107,0.5)] pointer-events-none z-0"></div>
        </div>

        <!-- Name with brutalist card -->
        <div class="bg-white border-[4px] border-black rounded-2xl px-8 py-4 shadow-[8px_8px_0_rgba(0,0,0,1)] relative overflow-hidden">
          <div class="absolute inset-0 opacity-10 pointer-events-none" style="background-image: radial-gradient(#000 1.5px, transparent 1.5px); background-size: 12px 12px;"></div>
          <h1 class="text-4xl font-black text-black relative z-10 tracking-tight">{{ victim?.nickname }}</h1>
          <p class="text-sm font-bold text-black/50 uppercase tracking-widest mt-1 relative z-10">Is being judged...</p>
        </div>
      </div>
    </div>

    <!-- WHEEL SPINNING -->
    <div v-else-if="gameStore.phase === 'wheel_spinning'" class="flex-1 flex flex-col items-center justify-center text-center p-6 relative">
      <!-- Radiating background -->
      <div class="absolute inset-0 pointer-events-none overflow-hidden">
        <div class="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[500px] h-[500px]">
          <div class="w-full h-full wcs-spin-slow opacity-30" style="background: conic-gradient(from 0deg, #feca57 0%, transparent 10%, #feca57 20%, transparent 30%, #feca57 40%, transparent 50%, #feca57 60%, transparent 70%, #feca57 80%, transparent 90%, #feca57 100%);"></div>
        </div>
      </div>

      <div class="relative z-10 wcs-zoom-in">
        <!-- Wheel Icon -->
        <div class="w-32 h-32 mx-auto bg-gradient-to-br from-amber-300 via-amber-400 to-orange-500 rounded-full border-[5px] border-black shadow-[8px_8px_0_rgba(0,0,0,1)] flex items-center justify-center mb-8 wcs-wobble">
          <span class="material-symbols-outlined text-black text-[64px] wcs-spin-fast">casino</span>
        </div>

        <!-- Modifier Result Card -->
        <div class="bg-white border-[4px] border-black rounded-3xl overflow-hidden shadow-[10px_10px_0_rgba(0,0,0,1)] w-full max-w-xs">
          <!-- Colored header -->
          <div class="bg-gradient-to-r from-amber-400 to-orange-400 px-6 py-3 border-b-[3px] border-black relative overflow-hidden">
            <div class="absolute inset-0 opacity-15 pointer-events-none" style="background-image: radial-gradient(#000 2px, transparent 2px); background-size: 14px 14px;"></div>
            <p class="text-[10px] font-black uppercase tracking-[0.25em] text-black/70 relative z-10">Modifier Selected</p>
          </div>
          <div class="p-6 text-center">
            <p class="text-4xl mb-2">{{ wheelModifierEmoji }}</p>
            <h1 class="text-2xl font-black text-black uppercase tracking-tight leading-tight mb-1">{{ wheelModifierLabel }}</h1>
            <p class="text-sm font-bold text-black/50">{{ wheelModifierDescription }}</p>
          </div>
        </div>
      </div>
    </div>

    <!-- WAITING FOR PLAYERS (QUESTION ACTIVE) -->
    <div v-else-if="gameStore.phase === 'question_active'" class="flex-1 flex flex-col p-5">
      <!-- Scenario Card -->
      <div class="bg-gradient-to-br from-red-400 via-red-500 to-rose-600 border-[4px] border-black rounded-2xl p-5 mb-5 shadow-[6px_6px_0_rgba(0,0,0,1)] relative overflow-hidden wcs-slide-down">
        <div class="absolute inset-0 opacity-15 pointer-events-none" style="background-image: radial-gradient(#000 2px, transparent 2px); background-size: 14px 14px;"></div>
        
        <div class="relative z-10">
          <div class="flex items-center gap-2 mb-3">
            <span class="inline-block bg-black text-white px-3 py-1 text-[10px] font-black uppercase tracking-widest rounded-full">🚨 Scenario</span>
            <span class="inline-block bg-white/30 backdrop-blur-sm text-black px-3 py-1 text-[10px] font-black uppercase tracking-widest rounded-full border border-black/20">
              Victim: {{ victim?.nickname }}
            </span>
          </div>
          <h2 class="text-xl font-black text-white leading-tight drop-shadow-md">{{ gameStore.currentScenario?.description }}</h2>
        </div>
      </div>

      <!-- Players Status Grid -->
      <div class="flex-1 overflow-y-auto">
        <div class="flex items-center gap-2 mb-4">
          <span class="material-symbols-outlined text-on-surface-variant text-lg">group</span>
          <h3 class="text-base font-black uppercase tracking-wider text-on-surface">Survivors</h3>
          <div class="flex-1 h-[2px] bg-black/10 rounded-full ml-2"></div>
        </div>
        
        <div class="grid grid-cols-2 sm:grid-cols-3 gap-3">
          <div v-for="player in gameStore.players.filter(p => p.is_connected)" :key="player.id" 
               class="bg-white border-[3px] border-black rounded-xl shadow-[3px_3px_0_rgba(0,0,0,1)] p-3 flex items-center gap-3 transition-all duration-300"
               :class="gameStore.lockedInPlayers.has(player.id) ? 'wcs-locked-card' : ''">
            <img :src="player.avatar_url || `https://api.dicebear.com/7.x/fun-emoji/svg?seed=${player.nickname}`" 
                 class="w-9 h-9 rounded-full border-2 border-black bg-gray-100 shrink-0" />
            <span class="font-bold text-sm text-black truncate flex-1">{{ player.nickname }}</span>
            <span v-if="gameStore.lockedInPlayers.has(player.id)" class="material-symbols-outlined text-green-500 font-black text-xl wcs-check-pop">check_circle</span>
            <div v-else class="w-6 h-6 border-[3px] border-black/20 rounded-full flex items-center justify-center">
              <div class="w-2 h-2 bg-black/20 rounded-full animate-pulse"></div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- CHIP REVEAL / RESULTS -->
    <div v-else-if="gameStore.phase === 'chip_reveal' || gameStore.phase === 'question_results'" class="flex-1 flex flex-col p-5">
      <!-- Phase Title -->
      <div class="text-center mb-5 wcs-slide-down">
        <div class="inline-flex items-center gap-2 bg-black text-white px-5 py-2.5 rounded-full shadow-[4px_4px_0_rgba(0,0,0,0.3)] border-2 border-white/10">
          <span v-if="gameStore.phase === 'chip_reveal'" class="text-lg wcs-flip">🔮</span>
          <span v-else class="text-lg">🏆</span>
          <span class="font-black uppercase tracking-widest text-sm">
            {{ gameStore.phase === 'chip_reveal' ? "Revealing Rankings..." : "Round Results" }}
          </span>
        </div>
      </div>
      
      <!-- Ranking Cards -->
      <div class="flex flex-col gap-3 flex-1 overflow-y-auto overflow-x-hidden pb-8 px-2 pt-1 -mx-2 relative">
        <div v-for="(optionId, idx) in gameStore.victimRanking" :key="idx" 
             class="relative transition-all duration-500"
             :style="{ transitionDelay: `${idx * 80}ms` }">
          
          <!-- Covered State -->
          <div v-if="!showRevealForPosition(idx)" 
               class="relative bg-surface-container border-[3px] border-black rounded-xl p-4 shadow-[4px_4px_0_rgba(0,0,0,0.4)] overflow-hidden">
            <div class="flex items-center gap-4">
              <div class="w-11 h-11 rounded-full bg-black/10 border-2 border-black/20 flex items-center justify-center font-black text-lg text-black/30 shrink-0">
                {{ idx + 1 }}
              </div>
              <div class="flex items-center gap-2 text-on-surface-variant/60">
                <span class="material-symbols-outlined text-lg">lock</span>
                <span class="font-bold text-sm uppercase tracking-wider">Hidden</span>
              </div>
            </div>
            <!-- Shimmer overlay -->
            <div class="absolute inset-0 wcs-shimmer pointer-events-none"></div>
          </div>

          <!-- Revealed State -->
          <div v-else 
               class="bg-white border-[3px] border-black rounded-xl shadow-[5px_5px_0_rgba(0,0,0,1)] overflow-hidden wcs-reveal-pop"
               :style="{ animationDelay: `${idx * 100}ms` }">
            
            <!-- Colored top accent -->
            <div :class="rankColors[idx % rankColors.length]" class="h-1.5"></div>
            
            <div class="p-4 flex items-start gap-4">
              <!-- Rank Badge -->
              <div :class="rankColors[idx % rankColors.length]"
                   class="w-12 h-12 shrink-0 rounded-xl border-[3px] border-black flex items-center justify-center font-black text-xl shadow-[2px_2px_0_rgba(0,0,0,1)] text-black">
                <span v-if="idx === 0" class="text-2xl">{{ rankEmojis[0] }}</span>
                <span v-else>{{ idx + 1 }}</span>
              </div>
              
              <div class="flex-1 min-w-0">
                <!-- Item Name -->
                <p class="text-lg font-extrabold text-black leading-tight">{{ getChipOption(optionId) }}</p>
                
                <!-- Matchers -->
                <div v-if="getMatchers(idx).length > 0" class="mt-2.5 flex flex-wrap gap-1.5">
                  <span v-for="match in getMatchers(idx)" :key="match" 
                        class="wcs-match-badge bg-gradient-to-r from-green-400 to-emerald-500 text-white border-2 border-green-600 text-[11px] font-black px-2.5 py-1 rounded-full inline-flex items-center gap-1 shadow-[2px_2px_0_rgba(0,0,0,0.3)]">
                    <span class="material-symbols-outlined text-[13px] filled">check</span> {{ match }}
                  </span>
                </div>
                <div v-else-if="showRevealForPosition(idx)" class="mt-2.5">
                  <span class="bg-red-100 text-red-600 border-2 border-red-300 text-[11px] font-bold px-2.5 py-1 rounded-full inline-flex items-center gap-1 opacity-70">
                    <span class="material-symbols-outlined text-[13px]">close</span> No match
                  </span>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

  </div>
</template>

<style scoped>
/* === WCS Animations === */

@keyframes wcs-pulse-slow {
  0%, 100% { transform: scale(1); opacity: 0.2; }
  50% { transform: scale(1.15); opacity: 0.35; }
}
.wcs-pulse-slow { animation: wcs-pulse-slow 4s ease-in-out infinite; }

@keyframes wcs-slide-down {
  from { opacity: 0; transform: translateY(-20px); }
  to { opacity: 1; transform: translateY(0); }
}
.wcs-slide-down { animation: wcs-slide-down 0.5s cubic-bezier(0.34, 1.56, 0.64, 1) both; }

@keyframes wcs-zoom-in {
  from { opacity: 0; transform: scale(0.7); }
  to { opacity: 1; transform: scale(1); }
}
.wcs-zoom-in { animation: wcs-zoom-in 0.6s cubic-bezier(0.34, 1.56, 0.64, 1) both; animation-delay: 0.15s; }

@keyframes wcs-ring-spin {
  from { transform: rotate(0deg); }
  to { transform: rotate(360deg); }
}
.wcs-ring-spin { animation: wcs-ring-spin 4s linear infinite; }

@keyframes wcs-spin-slow {
  from { transform: rotate(0deg); }
  to { transform: rotate(360deg); }
}
.wcs-spin-slow { animation: wcs-spin-slow 12s linear infinite; }

@keyframes wcs-spin-fast {
  from { transform: rotate(0deg); }
  to { transform: rotate(360deg); }
}
.wcs-spin-fast { animation: wcs-spin-fast 1.5s linear infinite; }

@keyframes wcs-wobble {
  0%, 100% { transform: rotate(-5deg) scale(1); }
  25% { transform: rotate(5deg) scale(1.05); }
  50% { transform: rotate(-3deg) scale(1); }
  75% { transform: rotate(4deg) scale(1.03); }
}
.wcs-wobble { animation: wcs-wobble 2s ease-in-out infinite; }

@keyframes wcs-shimmer {
  0% { background: linear-gradient(105deg, transparent 40%, rgba(255,255,255,0.3) 50%, transparent 60%); background-size: 200% 100%; background-position: 200% 0; }
  100% { background: linear-gradient(105deg, transparent 40%, rgba(255,255,255,0.3) 50%, transparent 60%); background-size: 200% 100%; background-position: -200% 0; }
}
.wcs-shimmer { 
  background: linear-gradient(105deg, transparent 40%, rgba(255,255,255,0.4) 50%, transparent 60%);
  background-size: 200% 100%;
  animation: wcs-shimmer-move 2.5s ease-in-out infinite;
}
@keyframes wcs-shimmer-move {
  0% { background-position: 200% 0; }
  100% { background-position: -200% 0; }
}

@keyframes wcs-reveal-pop {
  0% { opacity: 0; transform: scale(0.8) translateY(12px); }
  60% { opacity: 1; transform: scale(1.03) translateY(-2px); }
  100% { opacity: 1; transform: scale(1) translateY(0); }
}
.wcs-reveal-pop { animation: wcs-reveal-pop 0.5s cubic-bezier(0.34, 1.56, 0.64, 1) both; }

@keyframes wcs-check-pop {
  0% { transform: scale(0); }
  60% { transform: scale(1.3); }
  100% { transform: scale(1); }
}
.wcs-check-pop { animation: wcs-check-pop 0.4s cubic-bezier(0.34, 1.56, 0.64, 1) both; }

@keyframes wcs-match-pop {
  from { opacity: 0; transform: scale(0.5); }
  to { opacity: 1; transform: scale(1); }
}
.wcs-match-badge { animation: wcs-match-pop 0.3s cubic-bezier(0.34, 1.56, 0.64, 1) both; }

@keyframes wcs-flip {
  0%, 100% { transform: rotateY(0deg); }
  50% { transform: rotateY(180deg); }
}
.wcs-flip { display: inline-block; animation: wcs-flip 2s ease-in-out infinite; }

.wcs-locked-card {
  background: linear-gradient(135deg, #f0fdf4, #dcfce7) !important;
  border-color: #16a34a !important;
}
</style>
