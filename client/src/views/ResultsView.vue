<script setup lang="ts">
import { computed, onMounted, watch } from "vue";
import { useRouter } from "vue-router";
import { useGameStore } from "../stores/game";
import { useAuthStore } from "../stores/auth";
import { soundService } from "../services/sounds";
import confetti from "canvas-confetti";

const props = defineProps<{ code: string }>();
const router = useRouter();
const gameStore = useGameStore();
const authStore = useAuthStore();

const podium = computed(() => {
  const lb =
    gameStore.leaderboard.length > 0
      ? gameStore.leaderboard
      : gameStore.sortedPlayers;
  return lb.slice(0, 3);
});

const restOfPlayers = computed(() => {
  const lb =
    gameStore.leaderboard.length > 0
      ? gameStore.leaderboard
      : gameStore.sortedPlayers;
  return lb.slice(3);
});

const myRank = computed(() => {
  const lb =
    gameStore.leaderboard.length > 0
      ? gameStore.leaderboard
      : gameStore.sortedPlayers;
  const idx = lb.findIndex(
    (p) => p.user_id === authStore.user?.id || p.id === gameStore.myPlayer?.id,
  );
  return idx >= 0 ? idx + 1 : null;
});

onMounted(() => {
  // Fire victory confetti
  const duration = 3000;
  const end = Date.now() + duration;

  const frame = () => {
    confetti({
      particleCount: 3,
      angle: 60,
      spread: 50,
      origin: { x: 0, y: 0.7 },
      colors: ["#ff7941", "#ff8cbc", "#fdd400", "#48dbfb", "#1dd1a1"],
    });
    confetti({
      particleCount: 3,
      angle: 120,
      spread: 50,
      origin: { x: 1, y: 0.7 },
      colors: ["#ff7941", "#ff8cbc", "#fdd400", "#48dbfb", "#1dd1a1"],
    });

    if (Date.now() < end) {
      requestAnimationFrame(frame);
    }
  };
  frame();
  soundService.play("victory");
});

watch(
  () => gameStore.phase,
  (newPhase) => {
    if (newPhase === "lobby") {
      router.push(`/lobby/${props.code}`);
    }
  }
);

async function playAgain() {
  await gameStore.restartGame();
}

async function goHome() {
  await gameStore.cleanup();
  router.push("/");
}

const podiumColors = [
  "bg-[#fde047]", // 1st Gold
  "bg-[#e2e8f0]", // 2nd Silver
  "bg-[#fdba74]", // 3rd Bronze
];
</script>

<template>
  <div class="px-6 pt-12 flex flex-col items-center w-full min-h-screen pb-20 relative overflow-hidden">
    <!-- Header -->
    <div class="text-center mb-16 animate-slide-up relative z-20">
      <h1 class="text-5xl sm:text-6xl font-black text-white mb-6 uppercase tracking-tighter" style="-webkit-text-stroke: 3px #111827; text-shadow: 6px 6px 0 #111827, 0 10px 20px rgba(0,0,0,0.2);">Game Over!</h1>
      <div v-if="!(gameStore.gameMode === 'uno' && myRank && myRank > 1)" class="bg-white border-[3px] border-black rounded-full px-5 py-2 shadow-[4px_4px_0_#111827] inline-block transform -rotate-2 hover:rotate-1 transition-transform">
        <p class="text-sm font-black text-gray-900 tracking-widest uppercase">
          <template v-if="myRank === 1">🏆 You won! Amazing!</template>
          <template v-else-if="myRank">You placed #{{ myRank }}!</template>
          <template v-else>Here are the final standings</template>
        </p>
      </div>
    </div>

    <!-- Podium -->
    <div
      class="w-full max-w-[28rem] flex items-end justify-center px-4 mb-14 border-b-[4px] border-black pb-0 relative z-10"
      v-if="podium.length >= 1"
    >
      <!-- 2nd Place -->
      <div class="flex flex-col items-center w-1/3 z-20" v-if="podium[1] && gameStore.gameMode !== 'uno'">
        <img
          :src="podium[1].avatar_url || `https://api.dicebear.com/7.x/fun-emoji/svg?seed=${podium[1].nickname}`"
          class="w-16 h-16 rounded-full mb-2 border-[3px] border-black shadow-[4px_4px_0_#111827] bg-white object-cover"
        />
        <p class="font-black text-gray-900 truncate w-full text-center tracking-tighter uppercase px-1 text-[15px]" style="text-shadow: 1px 1px 0px rgba(255,255,255,0.8);">
          {{ podium[1].nickname }}
        </p>
        <p class="text-[10px] bg-white border-2 border-black text-gray-900 font-black px-2 py-0.5 rounded-full shadow-[2px_2px_0_#111827] mb-3">
          {{ podium[1].score?.toLocaleString() }} pts
        </p>
        <div
          :class="podiumColors[1]"
          class="w-full h-32 border-[4px] border-black border-b-0 flex items-start justify-center pt-4 relative overflow-hidden shadow-[inset_-4px_0_0_rgba(0,0,0,0.1)]"
        >
          <div class="absolute inset-x-0 top-0 h-2 bg-white/60"></div>
          <div class="bg-white border-[3px] border-black rounded-full w-8 h-8 flex items-center justify-center font-black text-lg shadow-[2px_2px_0_#111827] relative z-10 rotate-[-5deg]">2</div>
        </div>
      </div>

      <!-- 1st Place -->
      <div class="flex flex-col items-center z-30" :class="gameStore.gameMode === 'uno' ? 'w-2/3 max-w-[240px]' : 'w-[40%]'" v-if="podium[0]">
        <div class="text-6xl mb-2 animate-bounce-in drop-shadow-xl z-20 relative top-1" style="filter: drop-shadow(0px 4px 0px black);">👑</div>
        <img
          :src="podium[0].avatar_url || `https://api.dicebear.com/7.x/fun-emoji/svg?seed=${podium[0].nickname}`"
          class="w-20 h-20 rounded-full mb-2 border-[4px] border-black shadow-[6px_6px_0_#111827] bg-white object-cover relative z-10"
        />
        <p class="font-black text-gray-900 truncate w-full text-center tracking-tighter uppercase px-1 text-xl" :class="gameStore.gameMode === 'uno' ? 'mb-3' : ''" style="text-shadow: 1px 1px 0px rgba(255,255,255,0.8);">
          {{ podium[0].nickname }}
        </p>
        <p v-if="gameStore.gameMode !== 'uno'" class="text-xs bg-white border-2 border-black text-gray-900 font-black px-3 py-1 rounded-full shadow-[3px_3px_0_#111827] mb-3">
          {{ podium[0].score?.toLocaleString() }} pts
        </p>
        <div
          :class="podiumColors[0]"
          class="w-full h-44 border-[4px] border-black border-b-0 flex items-start justify-center pt-5 relative overflow-hidden shadow-[inset_-4px_0_0_rgba(0,0,0,0.1)] -mx-1"
        >
          <div class="absolute inset-x-0 top-0 h-2 bg-white/60"></div>
          <div class="bg-white border-[3px] border-black rounded-full w-12 h-12 flex items-center justify-center font-black text-2xl shadow-[4px_4px_0_#111827] relative z-10 rotate-[5deg]">1</div>
        </div>
      </div>

      <!-- 3rd Place -->
      <div class="flex flex-col items-center w-1/3 z-10" v-if="podium[2] && gameStore.gameMode !== 'uno'">
        <img
          :src="podium[2].avatar_url || `https://api.dicebear.com/7.x/fun-emoji/svg?seed=${podium[2].nickname}`"
          class="w-14 h-14 rounded-full mb-2 border-[3px] border-black shadow-[3px_3px_0_#111827] bg-white object-cover"
        />
        <p class="font-black text-gray-900 truncate w-full text-center tracking-tighter uppercase px-1 text-[15px]" style="text-shadow: 1px 1px 0px rgba(255,255,255,0.8);">
          {{ podium[2].nickname }}
        </p>
        <p class="text-[10px] bg-white border-2 border-black text-gray-900 font-black px-2 py-0.5 rounded-full shadow-[2px_2px_0_#111827] mb-3">
          {{ podium[2].score?.toLocaleString() }} pts
        </p>
        <div
          :class="podiumColors[2]"
          class="w-full h-24 border-[4px] border-black border-b-0 flex items-start justify-center pt-3 relative overflow-hidden shadow-[inset_-4px_0_0_rgba(0,0,0,0.1)]"
        >
          <div class="absolute inset-x-0 top-0 h-2 bg-white/60"></div>
          <div class="bg-white border-[3px] border-black rounded-full w-8 h-8 flex items-center justify-center font-black text-lg shadow-[2px_2px_0_#111827] relative z-10 rotate-[10deg]">3</div>
        </div>
      </div>
    </div>

    <!-- Rest of Players -->
    <div
      class="w-full max-w-md space-y-3 mb-12 relative z-10"
      v-if="restOfPlayers.length > 0 && gameStore.gameMode !== 'uno'"
    >
      <div
        v-for="(player, index) in restOfPlayers"
        :key="player.id"
        class="bg-white border-[3px] border-black rounded-2xl flex items-center gap-4 p-4 shadow-[4px_4px_0_#111827] transform transition-transform hover:-translate-y-1 hover:shadow-[6px_6px_0_#111827]"
      >
        <div class="bg-gray-100 border-2 border-black rounded-full w-8 h-8 flex justify-center items-center font-black text-gray-900 shadow-[2px_2px_0_#111827] shrink-0 text-sm">
          {{ index + 4 }}
        </div>
        <img
          :src="player.avatar_url || `https://api.dicebear.com/7.x/fun-emoji/svg?seed=${player.nickname}`"
          class="w-12 h-12 rounded-full border-2 border-black shadow-[2px_2px_0_#111827] object-cover shrink-0"
        />
        <div class="flex-1 min-w-0">
          <p class="font-black text-gray-900 text-lg tracking-tight uppercase leading-none truncate">{{ player.nickname }}</p>
        </div>
        <p class="font-black text-gray-900 bg-gray-100 border-2 border-black rounded-full px-3 py-1 shadow-[2px_2px_0_#111827] text-[10px] tracking-widest uppercase shrink-0">
          {{ player.score?.toLocaleString() }}
        </p>
      </div>
    </div>

    <!-- Action Buttons -->
    <div class="w-full max-w-md space-y-4 relative z-10 flex flex-col items-center">
      <button
        v-if="gameStore.isHost"
        @click="playAgain"
        class="w-full max-w-[16rem] text-center bg-[#a855f7] border-[3px] border-black rounded-full py-4 relative overflow-hidden transition-all hover:-translate-y-1 hover:shadow-[6px_6px_0_#111827] shadow-[4px_4px_0_#111827] active:translate-y-1 active:translate-x-1 active:shadow-none text-white font-black text-xl tracking-widest uppercase flex justify-center items-center gap-3 z-10"
      >
        <span class="material-symbols-outlined font-black text-2xl">replay</span>
        Play Again
      </button>
      <div
        v-else
        class="w-full max-w-[16rem] text-center bg-gray-200 border-[3px] border-black rounded-full py-4 relative text-gray-500 font-black text-sm tracking-widest uppercase flex justify-center items-center gap-3 z-10 shadow-[4px_4px_0_#111827]"
      >
        <span class="material-symbols-outlined font-black text-xl animate-spin">sync</span>
        Waiting for Host...
      </div>
      <button
        @click="goHome"
        class="w-full max-w-[16rem] text-center bg-white border-[3px] border-black rounded-full py-4 relative overflow-hidden transition-all hover:-translate-y-1 hover:shadow-[6px_6px_0_#111827] shadow-[4px_4px_0_#111827] active:translate-y-1 active:translate-x-1 active:shadow-none text-gray-900 font-black text-lg tracking-widest uppercase flex justify-center items-center gap-3 z-10"
      >
        <span class="material-symbols-outlined font-black text-xl">home</span>
        Back to Home
      </button>
    </div>
  </div>
</template>
