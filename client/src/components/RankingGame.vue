<script setup lang="ts">
import { ref, watch } from 'vue';
import draggable from 'vuedraggable';

export interface ScenarioOption {
  id: string;
  scenario_id?: string;
  item_name: string;
  correct_rank?: number;
}

const props = defineProps<{
  scenarioDescription: string;
  initialOptions: ScenarioOption[];
  currentPhase: 'waiting' | 'ranking' | 'results';
  isHost: boolean;
  role?: 'victim' | 'guesser';
  victimName?: string | null;
}>();

const emit = defineEmits<{
  (e: 'lock-in', orderedIds: string[]): void;
}>();

const items = ref<ScenarioOption[]>([...props.initialOptions]);
const hasLockedIn = ref(false);
const isDragging = ref(false);

// Reset state when phase changes back to waiting
watch(() => props.currentPhase, (newPhase) => {
  if (newPhase === 'waiting') {
    hasLockedIn.value = false;
    items.value = [...props.initialOptions];
  }
});

async function handleLockIn() {
  hasLockedIn.value = true;
  const orderedIds = items.value.map(item => item.id);
  emit('lock-in', orderedIds);
}

const rankColors = [
  'rg-rank-1',
  'rg-rank-2', 
  'rg-rank-3',
  'rg-rank-4',
  'rg-rank-5',
  'rg-rank-6',
];

const rankEmojis = ['1', '2', '3', '4', '5', '6'];
</script>

<template>
  <div class="ranking-game w-full max-w-lg mx-auto p-4 flex flex-col flex-1">
    <!-- WAITING PHASE -->
    <div v-if="currentPhase === 'waiting' && !hasLockedIn" class="flex-1 flex flex-col items-center justify-center text-center p-6 rg-fade-in">
      <div class="bg-white border-[4px] border-black rounded-3xl shadow-[8px_8px_0_rgba(0,0,0,1)] p-8 w-full max-w-sm relative overflow-hidden">
        <!-- Background pattern -->
        <div class="absolute inset-0 opacity-[0.04] pointer-events-none" style="background-image: radial-gradient(#000 2px, transparent 2px); background-size: 16px 16px;"></div>
        
        <div class="relative z-10">
          <!-- Animated icon -->
          <div class="w-20 h-20 mx-auto bg-gradient-to-br from-red-400 to-rose-600 rounded-2xl border-[3px] border-black shadow-[4px_4px_0_rgba(0,0,0,1)] flex items-center justify-center mb-6 rg-float">
            <span class="text-4xl">⏳</span>
          </div>
          <h2 class="text-2xl font-black uppercase mb-2 text-black tracking-tight">Brace Yourself</h2>
          <p class="text-black/50 font-bold text-sm leading-relaxed">Waiting for the Host to declare<br/>the catastrophic event...</p>
          
          <!-- Animated dots -->
          <div class="flex items-center justify-center gap-2 mt-5">
            <div class="w-2.5 h-2.5 bg-black/20 rounded-full rg-dot" style="animation-delay: 0s;"></div>
            <div class="w-2.5 h-2.5 bg-black/20 rounded-full rg-dot" style="animation-delay: 0.2s;"></div>
            <div class="w-2.5 h-2.5 bg-black/20 rounded-full rg-dot" style="animation-delay: 0.4s;"></div>
          </div>
        </div>
      </div>
    </div>
    
    <!-- RANKING PHASE -->
    <div v-else-if="currentPhase === 'ranking' && !hasLockedIn" class="flex flex-col flex-1 rg-fade-in">
      <!-- Scenario description card -->
      <div class="bg-gradient-to-br from-red-400 via-red-500 to-rose-600 border-[4px] border-black rounded-2xl p-5 mb-5 shadow-[6px_6px_0_rgba(0,0,0,1)] relative overflow-hidden rg-slide-down">
        <div class="absolute inset-0 opacity-15 pointer-events-none" style="background-image: radial-gradient(#000 2px, transparent 2px); background-size: 14px 14px;"></div>
        <div class="relative z-10 flex flex-col gap-2.5">
          <span class="inline-flex items-center gap-1.5 bg-black text-white px-3 py-1 text-[10px] font-black uppercase w-max tracking-widest rounded-full">
            <span>🚨</span> Worst-Case Scenario
          </span>
          <h2 class="text-xl font-extrabold text-white leading-tight drop-shadow-md">{{ scenarioDescription }}</h2>
          
          <!-- Role Badge -->
          <template v-if="role === 'victim'">
            <div class="bg-white/90 backdrop-blur-sm p-3 rounded-xl border-[3px] border-black shadow-[3px_3px_0_rgba(0,0,0,0.4)] mt-1">
              <div class="flex items-center gap-2">
                <span class="text-xl">🎯</span>
                <div>
                  <p class="text-xs font-black text-black uppercase tracking-widest">You Are The Victim!</p>
                  <p class="text-[11px] font-bold text-black/60 mt-0.5">Rank these from YOUR perspective</p>
                </div>
              </div>
            </div>
          </template>
          <template v-else>
            <div class="bg-white/90 backdrop-blur-sm p-3 rounded-xl border-[3px] border-black shadow-[3px_3px_0_rgba(0,0,0,0.4)] mt-1">
              <div class="flex items-center gap-2">
                <span class="text-xl">🤔</span>
                <div>
                  <p class="text-xs font-black text-black uppercase tracking-widest">Guess The Victim!</p>
                  <p class="text-[11px] font-bold text-black/60 mt-0.5">How would <strong class="text-black">{{ victimName || 'the victim' }}</strong> rank these?</p>
                </div>
              </div>
            </div>
          </template>
        </div>
      </div>

      <!-- Drag instruction hint -->
      <div class="flex items-center justify-center gap-2 text-on-surface-variant/60 mb-3 rg-fade-in-delayed">
        <span class="material-symbols-outlined text-base">swipe_vertical</span>
        <span class="text-xs font-bold uppercase tracking-wider">Drag to reorder</span>
      </div>

      <!-- Draggable List -->
      <draggable 
        :list="items" 
        item-key="item_name"
        class="flex flex-col gap-2.5 mb-5 flex-1"
        :animation="250"
        ghost-class="rg-ghost"
        drag-class="rg-dragging"
        chosen-class="rg-chosen"
        @start="isDragging = true"
        @end="isDragging = false"
      >
        <template #item="{ element, index }">
          <div class="rg-rank-item bg-white border-[3px] border-black rounded-xl cursor-grab active:cursor-grabbing font-bold flex items-center gap-3 shadow-[4px_4px_0_rgba(0,0,0,1)] relative overflow-hidden transition-shadow duration-200"
               :style="{ animationDelay: `${index * 60}ms` }">
            
            <!-- Rank number badge -->
            <div class="rg-rank-badge shrink-0 ml-3"
                 :class="rankColors[index % rankColors.length]">
              <span v-if="index === 0" class="text-base">{{ rankEmojis[0] }}</span>
              <span v-else class="text-base font-black">{{ index + 1 }}</span>
            </div>
            
            <!-- Item content -->
            <div class="flex-1 py-3 pr-2 min-w-0 flex flex-col justify-center">
              <span class="text-[15px] leading-snug font-extrabold text-black block text-pretty">{{ element.item_name }}</span>
              <span v-if="index === 0" class="text-[10px] font-bold text-amber-600 uppercase tracking-widest mt-0.5">Most likely</span>
              <span v-else-if="index === items.length - 1" class="text-[10px] font-bold text-red-500 uppercase tracking-widest mt-0.5">Least likely</span>
            </div>

            <!-- Drag handle -->
            <div class="pr-3 flex flex-col items-center justify-center opacity-30 shrink-0">
              <span class="material-symbols-outlined text-2xl text-black">drag_indicator</span>
            </div>
          </div>
        </template>
      </draggable>

      <!-- Submit Button -->
      <button 
        @click="handleLockIn"
        class="rg-lock-in-btn w-full bg-gradient-to-r from-[#1dd1a1] to-[#10ac84] border-[4px] border-black text-black font-black py-4 px-6 rounded-2xl shadow-[6px_6px_0_rgba(0,0,0,1)] hover:-translate-y-1 hover:shadow-[8px_8px_0_rgba(0,0,0,1)] active:translate-y-1 active:shadow-[2px_2px_0_rgba(0,0,0,1)] transition-all uppercase text-xl flex items-center justify-center gap-3 relative overflow-hidden"
      >
        <!-- Shimmer effect -->
        <div class="absolute inset-0 rg-btn-shimmer pointer-events-none"></div>
        <span class="material-symbols-outlined filled text-2xl relative z-10">lock</span>
        <span class="relative z-10">Lock In</span>
      </button>
    </div>

    <!-- LOCKED IN / WAITING FOR OTHERS -->
    <div v-else-if="hasLockedIn && currentPhase === 'ranking'" class="flex-1 flex flex-col items-center justify-center text-center p-6 rg-fade-in">
      <div class="bg-white border-[4px] border-black rounded-3xl shadow-[8px_8px_0_rgba(0,0,0,1)] p-8 w-full max-w-sm relative overflow-hidden">
        <div class="absolute inset-0 opacity-[0.04] pointer-events-none" style="background-image: radial-gradient(#000 2px, transparent 2px); background-size: 16px 16px;"></div>
        
        <div class="relative z-10 flex flex-col items-center">
          <!-- Animated success ring -->
          <div class="w-24 h-24 relative mb-6">
            <div class="absolute inset-0 rounded-full rg-success-ring"></div>
            <div class="w-full h-full bg-gradient-to-br from-green-400 to-emerald-600 rounded-full border-[4px] border-black shadow-[4px_4px_0_rgba(0,0,0,1)] flex items-center justify-center relative z-10 rg-success-bounce">
              <span class="material-symbols-outlined filled text-4xl text-white drop-shadow-md">check</span>
            </div>
          </div>
          
          <h2 class="text-2xl font-black uppercase mb-2 text-black tracking-tight">Locked In!</h2>
          <p class="text-black/50 font-bold text-sm leading-relaxed">Waiting for other survivors<br/>to finish their ranking...</p>
          
          <!-- Spinner dots -->
          <div class="flex items-center justify-center gap-2 mt-5">
            <div class="w-2.5 h-2.5 bg-green-400 rounded-full rg-dot" style="animation-delay: 0s;"></div>
            <div class="w-2.5 h-2.5 bg-green-400 rounded-full rg-dot" style="animation-delay: 0.2s;"></div>
            <div class="w-2.5 h-2.5 bg-green-400 rounded-full rg-dot" style="animation-delay: 0.4s;"></div>
          </div>
        </div>
      </div>
    </div>

    <!-- RESULTS & OTHER PHASES -->
    <div v-else-if="currentPhase === 'results'" class="flex-1 flex flex-col items-center justify-center text-center p-6 rg-fade-in">
      <div class="bg-white border-[4px] border-black rounded-3xl shadow-[8px_8px_0_rgba(0,0,0,1)] p-8 w-full max-w-sm relative overflow-hidden">
        <div class="absolute inset-0 opacity-[0.04] pointer-events-none" style="background-image: radial-gradient(#000 2px, transparent 2px); background-size: 16px 16px;"></div>
        
        <div class="relative z-10 flex flex-col items-center">
          <div class="w-20 h-20 mx-auto bg-gradient-to-br from-amber-300 to-amber-500 rounded-2xl border-[3px] border-black shadow-[4px_4px_0_rgba(0,0,0,1)] flex items-center justify-center mb-6 rg-float">
            <span class="text-4xl">📺</span>
          </div>
          <h2 class="text-2xl font-black uppercase mb-2 text-black tracking-tight">Round Over</h2>
          <p class="text-black/50 font-bold text-sm leading-relaxed">Check the main screen<br/>for the results!</p>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
/* === Rank Item Animations === */

.rg-rank-item {
  animation: rg-item-enter 0.4s cubic-bezier(0.34, 1.56, 0.64, 1) both;
}

@keyframes rg-item-enter {
  from { opacity: 0; transform: translateX(-16px) scale(0.95); }
  to { opacity: 1; transform: translateX(0) scale(1); }
}

/* Rank number badges */
.rg-rank-badge {
  width: 36px;
  height: 36px;
  border-radius: 10px;
  border: 2.5px solid #000;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 2px 2px 0 rgba(0,0,0,0.8);
  transition: all 0.3s cubic-bezier(0.34, 1.56, 0.64, 1);
}

.rg-rank-1 { background: linear-gradient(135deg, #fbbf24, #f59e0b); }
.rg-rank-2 { background: linear-gradient(135deg, #fb923c, #ea580c); }
.rg-rank-3 { background: linear-gradient(135deg, #fb7185, #e11d48); }
.rg-rank-4 { background: linear-gradient(135deg, #c084fc, #9333ea); }
.rg-rank-5 { background: linear-gradient(135deg, #818cf8, #6366f1); }
.rg-rank-6 { background: linear-gradient(135deg, #22d3ee, #0891b2); }

/* Ghost / drag styles */
.rg-ghost {
  opacity: 0.4 !important;
  background: #e0f2fe !important;
  border-color: #38bdf8 !important;
  border-style: dashed !important;
  box-shadow: none !important;
}

.rg-dragging {
  opacity: 1 !important;
  box-shadow: 0 20px 40px rgba(0,0,0,0.3), 8px 8px 0 rgba(0,0,0,1) !important;
  transform: scale(1.03) rotate(1deg) !important;
  z-index: 100 !important;
  border-color: #000 !important;
}

.rg-chosen {
  cursor: grabbing !important;
}

/* === Entrance Animations === */

.rg-fade-in {
  animation: rg-fade-in 0.5s ease both;
}

@keyframes rg-fade-in {
  from { opacity: 0; transform: translateY(12px); }
  to { opacity: 1; transform: translateY(0); }
}

.rg-fade-in-delayed {
  animation: rg-fade-in 0.4s ease both;
  animation-delay: 0.3s;
}

.rg-slide-down {
  animation: rg-slide-down 0.5s cubic-bezier(0.34, 1.56, 0.64, 1) both;
}

@keyframes rg-slide-down {
  from { opacity: 0; transform: translateY(-20px); }
  to { opacity: 1; transform: translateY(0); }
}

/* === Floating Animation === */

@keyframes rg-float {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-8px); }
}
.rg-float { animation: rg-float 3s ease-in-out infinite; }

/* === Loading Dots === */

@keyframes rg-dot {
  0%, 100% { transform: scale(1); opacity: 0.3; }
  50% { transform: scale(1.4); opacity: 1; }
}
.rg-dot { animation: rg-dot 1.2s ease-in-out infinite; }

/* === Success Animations === */

@keyframes rg-success-ring-pulse {
  0% { transform: scale(1); opacity: 0.3; }
  100% { transform: scale(1.5); opacity: 0; }
}
.rg-success-ring {
  background: rgba(34, 197, 94, 0.3);
  animation: rg-success-ring-pulse 2s ease-out infinite;
}

@keyframes rg-success-bounce {
  0% { transform: scale(0); }
  60% { transform: scale(1.15); }
  100% { transform: scale(1); }
}
.rg-success-bounce { animation: rg-success-bounce 0.6s cubic-bezier(0.34, 1.56, 0.64, 1) both; }

/* === Button Shimmer === */

@keyframes rg-btn-shimmer {
  0% { background-position: 200% 0; }
  100% { background-position: -200% 0; }
}
.rg-btn-shimmer {
  background: linear-gradient(105deg, transparent 40%, rgba(255,255,255,0.35) 50%, transparent 60%);
  background-size: 200% 100%;
  animation: rg-btn-shimmer 3s ease-in-out infinite;
}
</style>
