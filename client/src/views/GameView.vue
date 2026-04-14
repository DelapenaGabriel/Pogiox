<script setup lang="ts">
import { ref, computed, watch, onMounted, onUnmounted } from "vue";
import { useRouter } from "vue-router";
import { useGameStore } from "../stores/game";
import { soundService } from "../services/sounds";
import confetti from "canvas-confetti";
import RankingGame from '../components/RankingGame.vue';
import WCSDisplay from '../components/WCSDisplay.vue';
import RoundLeaderboard from '../components/RoundLeaderboard.vue';
import UnoGame from '../components/UnoGame.vue';
import UnoHostDisplay from '../components/UnoHostDisplay.vue';

const props = defineProps<{ code: string }>();
const router = useRouter();
const gameStore = useGameStore();

const displayedScore = ref(0);
let scoreAnimationActive = false;

const answerStartTime = ref(0);
const showCountdown = ref(false);
const countdownNumber = ref(3);
const showCorrectFeedback = ref(false);
const showIncorrectFeedback = ref(false);
const eliminatedAnswers = ref<Set<string>>(new Set());

const showLeaveConfirm = ref(false);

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

const answerColors = [
  "btn-3d-red",
  "btn-3d-blue",
  "btn-3d-yellow",
  "btn-3d-green",
];
const answerIcons = ["change_history", "diamond", "circle", "square"];

const shuffledAnswers = computed(() => {
  const q = gameStore.currentQuestion;
  if (!q) return [];
  let answers = [...q.answers];
  if (gameStore.chaosEffect === "mirror_mode") {
    answers = answers.reverse();
  }
  return answers;
});

const timerColor = computed(() => {
  const pct = gameStore.timerPercentage;
  if (pct > 60) return "bg-green-500";
  if (pct > 30) return "bg-yellow-500";
  return "bg-red-500";
});

const timerUrgent = computed(() => gameStore.timeRemaining <= 5);
const isLocalHost = computed(
  () => gameStore.isHost && gameStore.hostMode === "local",
);

const totalAnswerCount = computed(() => {
  const counts = gameStore.answerCounts;
  return Object.values(counts).reduce((sum, c) => sum + c, 0);
});

function getAnswerCount(answerId: string): number {
  return gameStore.answerCounts[answerId] || 0;
}

function getAnswerPercent(answerId: string): number {
  if (totalAnswerCount.value === 0) return 0;
  return Math.round((getAnswerCount(answerId) / totalAnswerCount.value) * 100);
}

// Watch for phase changes
watch(
  () => gameStore.phase,
  (newPhase) => {
    if (newPhase === "countdown") {
      startCountdownAnimation();
    }
    if (newPhase === "question_active") {
      answerStartTime.value = Date.now();
      eliminatedAnswers.value.clear();
      showCorrectFeedback.value = false;
      showIncorrectFeedback.value = false;
    }
    if (newPhase === "question_results") {
      // Delay score update until correct/incorrect overlay is shown
      setTimeout(() => {
        animateScore(gameStore.myPlayer?.score || 0);
      }, 1200);
    }
    if (newPhase === "results") {
      router.push(`/results/${props.code}`);
    }
  },
);

watch(
  () => gameStore.myPlayer?.score,
  (newScore) => {
    // Only update score automatically if we aren't in active play where spoilers matter
    if (
      gameStore.phase !== "question_active" &&
      gameStore.phase !== "question_results" &&
      !scoreAnimationActive
    ) {
      displayedScore.value = newScore || 0;
    }
  },
  { immediate: true },
);

function animateScore(target: number) {
  const start = displayedScore.value;
  const change = target - start;
  if (change === 0) return;

  scoreAnimationActive = true;
  const duration = 1500;
  const startTime = performance.now();

  const step = (currentTime: number) => {
    const elapsed = currentTime - startTime;
    const progress = Math.min(elapsed / duration, 1);
    const easeOut = progress * (2 - progress);
    displayedScore.value = Math.floor(start + change * easeOut);

    if (progress < 1) {
      requestAnimationFrame(step);
    } else {
      displayedScore.value = target;
      scoreAnimationActive = false;
    }
  };
  requestAnimationFrame(step);
}

watch(
  () => gameStore.lastAnswerCorrect,
  (val) => {
    if (val === true) {
      showCorrectFeedback.value = true;
      triggerCorrectConfetti();
    } else if (val === false) {
      showIncorrectFeedback.value = true;
    }
  },
);

function startCountdownAnimation() {
  showCountdown.value = true;
  countdownNumber.value = 3;
  soundService.play("countdown");
  
  const interval = setInterval(() => {
    countdownNumber.value--;
    if (countdownNumber.value > 0) {
      soundService.play("countdown");
    } else {
      // Show "GO!" for 1 second before hiding
      setTimeout(() => {
        showCountdown.value = false;
      }, 1000);
      clearInterval(interval);
    }
  }, 1000);
}

function selectAnswer(answerId: string) {
  if (gameStore.hasAnswered || eliminatedAnswers.value.has(answerId)) return;
  const timeTaken = Date.now() - answerStartTime.value;
  gameStore.submitAnswer(answerId, timeTaken);
}

function handleRankingLockIn(orderedIds: string[]) {
  if (gameStore.hasAnswered || !gameStore.myPlayer) return;
  
  soundService.play("select"); // Or appropriate sound
  const timeTaken = Date.now() - answerStartTime.value;
  gameStore.submitRanking(orderedIds, timeTaken);
}

function useFiftyFifty() {
  const question = gameStore.currentQuestion;
  if (!question) return;

  if (question.eliminated_fifty_fifty) {
    question.eliminated_fifty_fifty.forEach(id => eliminatedAnswers.value.add(id));
  } else {
    // Fallback if not populated
    const wrongAnswers = question.answers.filter((a) => !a.is_correct);
    const toEliminate = wrongAnswers.slice(0, 2);
    toEliminate.forEach((a) => eliminatedAnswers.value.add(a.id));
  }
  
  gameStore.usePowerUp("fifty_fifty");
}

function useDoublePoints() {
  gameStore.usePowerUp("double_points");
}

function useFreezeTimer() {
  gameStore.usePowerUp("freeze_timer");
}

function triggerCorrectConfetti() {
  confetti({
    particleCount: 80,
    spread: 70,
    origin: { y: 0.6 },
    colors: ["#1dd1a1", "#feca57", "#ff7941", "#48dbfb"],
  });
}

onMounted(() => {
  if (gameStore.phase === "idle") {
    router.push("/");
  } else {
    soundService.playBgm();
    if (gameStore.phase === 'countdown') {
      startCountdownAnimation();
    }
  }
});

onUnmounted(() => {
  soundService.stopBgm();
});
</script>

<template>
  <div class="flex flex-col relative flex-1 w-full">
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
              <template v-if="isLocalHost">This will end the game for all players on the big screen.</template>
              <template v-else>Are you sure you want to abandon the match?<br/>Your progress will be lost.</template>
            </p>
            
            <div class="flex gap-4">
              <button 
                @click="showLeaveConfirm = false"
                class="flex-1 bg-surface-container border-[3px] border-black text-on-surface-variant font-extrabold py-3.5 px-2 rounded-2xl shadow-[4px_4px_0_rgba(0,0,0,1)] hover:-translate-y-1 hover:shadow-[6px_6px_0_rgba(0,0,0,1)] transition-all active:translate-y-1 active:shadow-none uppercase text-sm"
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

    <!-- Countdown Overlay (Neo-Brutalist) -->
    <Transition name="page">
      <div
        v-if="showCountdown"
        class="fixed inset-0 z-[100] bg-[#48dbfb] flex flex-col items-center justify-center overflow-hidden"
      >
        <!-- Background Pattern -->
        <div class="absolute inset-0 opacity-20 pointer-events-none" style="background-image: radial-gradient(#000 3px, transparent 3px); background-size: 32px 32px;"></div>
        
        <!-- Decorative Brutalist Shapes -->
        <div class="absolute -top-16 -left-16 w-64 h-64 bg-[#ff9ff3] border-[6px] border-black rounded-full shadow-[8px_8px_0_rgba(0,0,0,1)] animate-pulse"></div>
        <div class="absolute -bottom-16 -right-16 w-80 h-80 bg-[#feca57] border-[6px] border-black transform rotate-12 shadow-[12px_12px_0_rgba(0,0,0,1)]"></div>
        
        <div class="text-center relative z-10 w-full max-w-sm px-6 flex flex-col items-center">
          <div class="bg-white border-[4px] border-black px-6 py-2 rounded-2xl shadow-[6px_6px_0_rgba(0,0,0,1)] mb-10 transform -rotate-2">
             <p class="text-2xl font-black uppercase tracking-[0.2em] text-black">Get Ready!</p>
          </div>
          
          <div 
             class="w-64 h-64 border-[8px] border-black rounded-[2rem] flex items-center justify-center shadow-[16px_16px_0_rgba(0,0,0,1)] transition-transform duration-300"
             :class="countdownNumber > 0 ? 'bg-[#ff6b6b] rotate-3' : 'bg-[#1dd1a1] -rotate-3 scale-110'"
          >
            <p
              class="text-[140px] font-black leading-none text-black animate-bounce-in relative"
              :key="countdownNumber"
            >
              <span class="absolute -top-2 -left-2 text-white/60 blur-sm pointer-events-none">{{ countdownNumber > 0 ? countdownNumber : "GO!" }}</span>
              <span class="relative">{{ countdownNumber > 0 ? countdownNumber : "GO!" }}</span>
            </p>
          </div>
        </div>
      </div>
    </Transition>

    <!-- Round Leaderboard -->
    <Transition name="page">
      <RoundLeaderboard v-if="gameStore.phase === 'between_rounds' && gameStore.gameMode !== 'uno'" />
    </Transition>

    <!-- ====== UNO GAME MODE ====== -->
    <template v-if="gameStore.gameMode === 'uno'">
      <!-- Local host → TV display -->
      <UnoHostDisplay v-if="isLocalHost" />
      <!-- Online / Player → Individual view -->
      <UnoGame v-else />
    </template>

    <!-- ====== TRIVIA / WCS GAME MODES ====== -->
    <!-- ====== LOCAL HOST DISPLAY MODE ====== -->
    <template v-if="isLocalHost && gameStore.gameMode !== 'uno'">
      <!-- Chaos Effect Banner -->
      <Transition name="page">
        <div
          v-if="gameStore.chaosEffect"
          class="bg-tertiary text-white text-center py-3 px-4 font-bold text-base flex items-center justify-center gap-2"
        >
          <span class="text-xl">🌀</span>
          <span v-if="gameStore.chaosEffect === 'mirror_mode'"
            >MIRROR MODE — Answers shuffled!</span
          >
          <span v-if="gameStore.chaosEffect === 'speed_round'"
            >SPEED ROUND — Half time!</span
          >
          <span v-if="gameStore.chaosEffect === 'mystery_points'"
            >MYSTERY POINTS — Scores hidden!</span
          >
          <span v-if="gameStore.chaosEffect === 'equal_footing'"
            >EQUAL FOOTING — Scores equalized!</span
          >
        </div>
      </Transition>

      <!-- Reactions Overlay -->
      <div class="fixed inset-0 pointer-events-none z-30 overflow-hidden">
        <TransitionGroup name="float">
          <div
            v-for="reaction in gameStore.reactions"
            :key="reaction.id"
            class="absolute text-5xl animate-float-up"
            :style="{ left: `${Math.random() * 80 + 10}%`, bottom: '20%' }"
          >
            {{ reaction.emoji }}
          </div>
        </TransitionGroup>
      </div>

      <!-- Power-Up Notifications -->
      <div
        class="fixed top-4 left-1/2 -translate-x-1/2 z-50 flex flex-col gap-2 items-center pointer-events-none"
      >
        <TransitionGroup name="float">
          <div
            v-for="notif in gameStore.powerUpNotifications"
            :key="notif.id"
            class="bg-black/80 backdrop-blur-md text-white px-4 py-2.5 rounded-full flex items-center gap-2 shadow-lg animate-bounce-in whitespace-nowrap"
          >
            <span class="text-xl">{{ notif.emoji }}</span>
            <span class="font-bold text-sm">{{ notif.nickname }}</span>
            <span class="text-white/60 text-sm">used</span>
            <span class="font-extrabold text-sm text-amber-300">{{
              notif.powerUp
            }}</span>
          </div>
        </TransitionGroup>
      </div>

      <!-- Display Header -->
      <div class="px-6 pt-6 pb-4">
        <div class="flex items-center justify-between">
          <div class="flex items-center gap-3">
            <button
              @click="showLeaveConfirm = true"
              class="w-10 h-10 rounded-full bg-[#ff6b6b] border-2 border-black flex items-center justify-center shadow-[2px_2px_0_rgba(0,0,0,1)] hover:bg-red-500 hover:-translate-y-px hover:shadow-[3px_3px_0_rgba(0,0,0,1)] active:translate-y-px active:shadow-[1px_1px_0_rgba(0,0,0,1)] transition-all shrink-0"
              title="Leave Game"
            >
              <span class="material-symbols-outlined text-white text-xl font-bold">close</span>
            </button>
            <span
              class="text-xs bg-amber-100 text-amber-800 font-bold px-3 py-1.5 rounded-full"
              >📺 LOCAL</span
            >
            <div class="question-counter-pill">
              <span class="question-counter-current">{{
                gameStore.currentQuestionIndex + 1
              }}</span>
              <span class="question-counter-sep">/</span>
              <span class="question-counter-total">{{
                gameStore.totalQuestions || gameStore.questions.length
              }}</span>
            </div>
          </div>
          <div
            class="timer-pill"
            :class="{
              'timer-pill--warn':
                gameStore.timerPercentage <= 60 &&
                gameStore.timerPercentage > 30,
              'timer-pill--danger': gameStore.timerPercentage <= 30,
              'timer-pill--shake': timerUrgent,
            }"
          >
            <span class="material-symbols-outlined filled timer-pill-icon"
              >timer</span
            >
            <span class="timer-pill-value">{{ gameStore.timeRemaining }}</span>
            <span class="timer-pill-unit">s</span>
          </div>
          <div class="flex items-center gap-2">
            <span class="material-symbols-outlined text-on-surface-variant"
              >group</span
            >
            <span class="font-bold text-on-surface">{{
              gameStore.players.length
            }}</span>
          </div>
        </div>

        <!-- Timer Bar -->
        <div class="progress-bar mt-4 !h-3 !rounded-full">
          <div
            :class="timerColor"
            class="h-full rounded-full transition-all"
            :style="{
              width: `${gameStore.timerPercentage}%`,
              transitionDuration: '1s',
            }"
          ></div>
        </div>
      </div>

      <WCSDisplay 
         v-if="gameStore.gameMode === 'worst_case_scenario'"
      />
      <!-- Display Question Card for Trivia Blitz -->
      <div v-else-if="gameStore.gameMode === 'trivia_blitz'" class="flex-1 px-6 flex flex-col">
        <div
          class="card-elevated flex-shrink-0 mb-6 !p-8"
          v-if="gameStore.currentQuestion"
        >
          <!-- Category badge -->
          <div
            v-if="gameStore.currentQuestion.category"
            class="inline-flex mb-4"
          >
            <span
              class="label-md bg-surface-container px-4 py-1.5 rounded-full text-on-surface-variant font-bold"
            >
              {{ gameStore.currentQuestion.category }}
            </span>
          </div>

          <!-- Question text (large for display) -->
          <h2
            class="text-2xl sm:text-4xl font-extrabold text-on-surface leading-tight"
          >
            {{ gameStore.currentQuestion.question_text }}
          </h2>

          <!-- Question Image -->
          <img
            v-if="gameStore.currentQuestion.image_url"
            :src="gameStore.currentQuestion.image_url"
            class="mt-6 bg-white border-[4px] border-black rounded-2xl shadow-[6px_6px_0_rgba(0,0,0,1)] w-full max-h-64 object-contain p-4"
          />
        </div>

        <!-- Display Answer Grid (non-interactive, labels only) -->
        <div
          class="grid grid-cols-2 gap-4 mb-6"
          v-if="gameStore.currentQuestion"
        >
          <div
            v-for="(answer, index) in shuffledAnswers"
            :key="answer.id"
            :class="[
              answerColors[index % 4],
              {
                'answer-correct-highlight':
                  gameStore.phase === 'question_results' && answer.is_correct,
                'answer-wrong-dim':
                  gameStore.phase === 'question_results' && !answer.is_correct,
              },
            ]"
            class="btn-3d pointer-events-none relative"
          >
            <!-- Correct badge -->
            <div
              v-if="gameStore.phase === 'question_results' && answer.is_correct"
              class="absolute -top-3 -right-3 w-10 h-10 bg-green-500 rounded-full flex items-center justify-center border-3 border-white shadow-lg z-10 animate-bounce-in"
            >
              <span class="material-symbols-outlined text-white text-xl filled"
                >check</span
              >
            </div>
            <span class="material-symbols-outlined text-white/80 text-3xl">{{
              answerIcons[index % 4]
            }}</span>
            <span
              :class="[
                'text-white font-bold text-base sm:text-lg px-3 text-center leading-tight mt-1',
                gameStore.phase === 'question_results' && totalAnswerCount > 0
                  ? 'mb-10'
                  : 'mb-4',
              ]"
            >
              {{ answer.answer_text }}
            </span>
            <!-- Vote count badge -->
            <div
              v-if="
                gameStore.phase === 'question_results' && totalAnswerCount > 0
              "
              class="absolute bottom-2 right-2 flex items-center gap-1 bg-black/40 backdrop-blur-sm rounded-full px-2.5 py-1"
            >
              <span class="material-symbols-outlined text-white text-sm"
                >person</span
              >
              <span class="text-white font-bold text-xs">{{
                getAnswerCount(answer.id)
              }}</span>
              <span class="text-white/70 text-[10px]"
                >({{ getAnswerPercent(answer.id) }}%)</span
              >
            </div>
          </div>
        </div>
      </div>
    </template>

    <!-- ====== PLAYER / ONLINE HOST VIEW ====== -->
    <template v-else-if="gameStore.gameMode !== 'uno'">
      <!-- Correct Feedback Overlay -->
      <Transition name="page">
        <div
          v-if="showCorrectFeedback && gameStore.phase === 'question_results'"
          class="fixed bottom-6 left-0 right-0 z-[100] pointer-events-none flex justify-center px-5"
        >
          <div
            class="bg-gradient-to-b from-green-400 to-green-600 rounded-3xl p-5 w-full max-w-md border-4 border-white shadow-[0_20px_50px_rgba(34,197,94,0.6)] animate-bounce-in relative overflow-hidden flex items-center gap-5"
          >
            <!-- decorative shine -->
            <div
              class="absolute inset-0 bg-gradient-to-t from-white/30 to-transparent pointer-events-none"
            ></div>

            <div
              class="bg-white text-green-500 w-20 h-20 shrink-0 rounded-full flex items-center justify-center shadow-xl border-4 border-green-100 relative z-10"
            >
              <span class="material-symbols-outlined filled text-5xl"
                >check</span
              >
            </div>

            <div class="relative z-10 flex-1">
              <h2
                class="text-3xl font-extrabold text-white drop-shadow-md leading-tight"
              >
                Correct!
              </h2>
              <div
                class="mt-2 bg-black/20 rounded-full py-1.5 px-4 inline-block backdrop-blur-sm border border-white/30 shadow-inner"
              >
                <span
                  class="text-xl font-extrabold text-yellow-300 drop-shadow-sm"
                  >+{{
                    (gameStore.pointsEarned || 0).toLocaleString()
                  }}
                  pts</span
                >
              </div>
            </div>
          </div>
        </div>
      </Transition>

      <!-- Incorrect Feedback Overlay -->
      <Transition name="page">
        <div
          v-if="showIncorrectFeedback && gameStore.phase === 'question_results'"
          class="fixed bottom-6 left-0 right-0 z-[100] pointer-events-none flex justify-center px-5"
        >
          <div
            class="bg-gradient-to-b from-red-500 to-red-700 rounded-3xl p-5 w-full max-w-md border-4 border-white shadow-[0_20px_50px_rgba(239,68,68,0.6)] animate-shake relative overflow-hidden flex items-center gap-5"
          >
            <!-- decorative shine -->
            <div
              class="absolute inset-0 bg-gradient-to-t from-white/30 to-transparent pointer-events-none"
            ></div>

            <div
              class="bg-white text-red-500 w-20 h-20 shrink-0 rounded-full flex items-center justify-center shadow-xl border-4 border-red-100 relative z-10"
            >
              <span class="material-symbols-outlined filled text-5xl"
                >close</span
              >
            </div>

            <div class="relative z-10 flex-1">
              <h2
                class="text-3xl font-extrabold text-white drop-shadow-md leading-tight"
              >
                Incorrect
              </h2>
            </div>
          </div>
        </div>
      </Transition>

      <!-- Chaos Effect Banner -->
      <Transition name="page">
        <div
          v-if="gameStore.chaosEffect"
          class="bg-tertiary text-white text-center py-2 px-4 font-bold text-sm flex items-center justify-center gap-2"
        >
          <span class="text-lg">🌀</span>
          <span v-if="gameStore.chaosEffect === 'mirror_mode'"
            >MIRROR MODE — Answers shuffled!</span
          >
          <span v-if="gameStore.chaosEffect === 'speed_round'"
            >SPEED ROUND — Half time!</span
          >
          <span v-if="gameStore.chaosEffect === 'mystery_points'"
            >MYSTERY POINTS — Scores hidden!</span
          >
          <span v-if="gameStore.chaosEffect === 'equal_footing'"
            >EQUAL FOOTING — Scores equalized!</span
          >
        </div>
      </Transition>

      <!-- Reactions Overlay -->
      <div class="fixed inset-0 pointer-events-none z-30 overflow-hidden">
        <TransitionGroup name="float">
          <div
            v-for="reaction in gameStore.reactions"
            :key="reaction.id"
            class="absolute text-4xl animate-float-up"
            :style="{ left: `${Math.random() * 80 + 10}%`, bottom: '20%' }"
          >
            {{ reaction.emoji }}
          </div>
        </TransitionGroup>
      </div>

      <!-- Power-Up Notifications -->
      <div
        class="fixed top-4 left-1/2 -translate-x-1/2 z-50 flex flex-col gap-2 items-center pointer-events-none"
      >
        <TransitionGroup name="float">
          <div
            v-for="notif in gameStore.powerUpNotifications"
            :key="notif.id"
            class="bg-black/80 backdrop-blur-md text-white px-4 py-2.5 rounded-full flex items-center gap-2 shadow-lg animate-bounce-in whitespace-nowrap"
          >
            <span class="text-xl">{{ notif.emoji }}</span>
            <span class="font-bold text-sm">{{ notif.nickname }}</span>
            <span class="text-white/60 text-sm">used</span>
            <span class="font-extrabold text-sm text-amber-300">{{
              notif.powerUp
            }}</span>
          </div>
        </TransitionGroup>
      </div>

      <!-- Top Header -->
      <div class="px-5 pt-5 pb-3">
        <div class="flex items-center justify-between">
          <div class="flex items-center gap-2">
            <button
              @click="showLeaveConfirm = true"
              class="w-8 h-8 rounded-full bg-[#ff6b6b] border-2 border-black flex items-center justify-center shadow-[2px_2px_0_rgba(0,0,0,1)] hover:bg-red-500 hover:-translate-y-px hover:shadow-[3px_3px_0_rgba(0,0,0,1)] active:translate-y-px active:shadow-[1px_1px_0_rgba(0,0,0,1)] transition-all shrink-0"
              title="Leave Game"
            >
              <span class="material-symbols-outlined text-white text-sm font-bold">close</span>
            </button>
            <div class="question-counter-pill">
              <span class="question-counter-current">{{
                gameStore.currentQuestionIndex + 1
              }}</span>
            <span class="question-counter-sep">/</span>
            <span class="question-counter-total">{{
              gameStore.totalQuestions || gameStore.questions.length
            }}</span>
            </div>
          </div>
          <div
            class="timer-pill timer-pill--sm"
            :class="{
              'timer-pill--warn':
                gameStore.timerPercentage <= 60 &&
                gameStore.timerPercentage > 30,
              'timer-pill--danger': gameStore.timerPercentage <= 30,
              'timer-pill--shake': timerUrgent,
            }"
          >
            <span class="material-symbols-outlined filled timer-pill-icon"
              >timer</span
            >
            <span class="timer-pill-value">{{ gameStore.timeRemaining }}</span>
            <span class="timer-pill-unit">s</span>
          </div>
          <div
            class="flex items-center gap-1.5 bg-white border-2 border-black rounded-full px-3 py-1 shadow-[2px_2px_0_rgba(0,0,0,1)]"
          >
            <span
              class="material-symbols-outlined text-amber-500 text-base filled"
              >star</span
            >
            <span class="font-extrabold text-on-surface text-sm tabular-nums">{{
              displayedScore.toLocaleString()
            }}</span>
          </div>
        </div>

        <!-- Timer Bar -->
        <div class="progress-bar mt-3">
          <div
            :class="timerColor"
            class="h-full rounded-full transition-all"
            :style="{
              width: `${gameStore.timerPercentage}%`,
              transitionDuration: '1s',
            }"
          ></div>
        </div>
      </div>

      <WCSDisplay 
         v-if="gameStore.gameMode === 'worst_case_scenario' && ['victim_selection', 'wheel_spinning', 'chip_reveal', 'question_results'].includes(gameStore.phase)"
      />
      <RankingGame 
         v-else-if="gameStore.gameMode === 'worst_case_scenario' && gameStore.currentScenario"
         :scenarioDescription="gameStore.currentScenario.description"
         :initialOptions="gameStore.currentScenario.options"
         :currentPhase="gameStore.phase === 'question_active' ? (gameStore.hasAnswered ? 'waiting' : 'ranking') : (gameStore.phase === 'countdown' ? 'waiting' : 'results')"
         :isHost="false"
         :role="gameStore.myPlayer?.id === gameStore.victimId ? 'victim' : 'guesser'"
         :victimName="gameStore.players.find(p => p.id === gameStore.victimId)?.nickname"
         @lock-in="handleRankingLockIn"
      />
      <!-- Question Card for Trivia Blitz -->
      <div v-else-if="gameStore.gameMode === 'trivia_blitz'" class="flex-1 px-5 flex flex-col">
        <div
          class="card-elevated flex-shrink-0 mb-5"
          v-if="gameStore.currentQuestion"
        >
          <!-- Category badge -->
          <div
            v-if="gameStore.currentQuestion.category"
            class="inline-flex mb-3"
          >
            <span
              class="label-sm bg-surface-container px-3 py-1 rounded-full text-on-surface-variant"
            >
              {{ gameStore.currentQuestion.category }}
            </span>
          </div>

          <!-- Question text -->
          <h2
            class="text-xl sm:text-2xl font-extrabold text-on-surface leading-tight"
          >
            {{ gameStore.currentQuestion.question_text }}
          </h2>

          <!-- Question Image -->
          <img
            v-if="gameStore.currentQuestion.image_url"
            :src="gameStore.currentQuestion.image_url"
            class="mt-4 bg-white border-[3px] border-black rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] w-full max-h-48 object-contain p-3"
          />
        </div>

        <!-- Answer Grid (2x2) -->
        <div
          class="grid grid-cols-2 gap-3 mb-5"
          v-if="gameStore.currentQuestion"
        >
          <button
            v-for="(answer, index) in shuffledAnswers"
            :key="answer.id"
            @click="selectAnswer(answer.id)"
            :class="[
              answerColors[index % 4],
              {
                disabled:
                  gameStore.hasAnswered || eliminatedAnswers.has(answer.id),
                'answer-correct-highlight':
                  gameStore.phase === 'question_results' && answer.is_correct,
                'answer-wrong-dim':
                  gameStore.phase === 'question_results' && !answer.is_correct,
                'ring-4 ring-white scale-95':
                  gameStore.selectedAnswer === answer.id &&
                  gameStore.phase !== 'question_results',
                'ring-4 ring-white/60':
                  gameStore.selectedAnswer === answer.id &&
                  gameStore.phase === 'question_results' &&
                  !answer.is_correct,
                'opacity-30': eliminatedAnswers.has(answer.id),
              },
            ]"
            class="btn-3d relative"
          >
            <!-- Correct badge -->
            <div
              v-if="gameStore.phase === 'question_results' && answer.is_correct"
              class="absolute -top-4 -right-4 w-12 h-12 bg-green-500 rounded-full flex items-center justify-center border-4 border-white shadow-xl z-20 animate-bounce-in"
            >
              <span class="material-symbols-outlined text-white text-2xl filled"
                >check</span
              >
            </div>
            <!-- Your pick badge -->
            <div
              v-if="gameStore.selectedAnswer === answer.id"
              class="absolute -top-3 -left-3 bg-amber-400 text-amber-900 rounded-full px-3 py-1 flex items-center gap-1 border-4 border-white shadow-lg z-20 animate-bounce-in"
            >
              <span
                class="text-xs font-extrabold uppercase tracking-widest pl-1"
                >You</span
              >
            </div>
            <span class="material-symbols-outlined text-white/80 text-2xl">{{
              answerIcons[index % 4]
            }}</span>
            <span
              :class="[
                'text-white font-bold text-sm sm:text-base px-3 text-center leading-tight mt-1',
                gameStore.phase === 'question_results' && totalAnswerCount > 0
                  ? 'mb-10'
                  : 'mb-4',
              ]"
            >
              {{ answer.answer_text }}
            </span>
            <!-- Vote count badge -->
            <div
              v-if="
                gameStore.phase === 'question_results' && totalAnswerCount > 0
              "
              class="absolute bottom-2 inset-x-0 mx-auto w-max flex items-center justify-center gap-2 bg-black/70 backdrop-blur-md border border-white/20 shadow-lg rounded-full px-4 py-1.5 z-20"
            >
              <span class="material-symbols-outlined text-white text-lg"
                >person</span
              >
              <span class="text-white font-extrabold text-base">{{
                getAnswerCount(answer.id)
              }}</span>
              <span class="text-white/80 font-bold text-sm"
                >({{ getAnswerPercent(answer.id) }}%)</span
              >
            </div>
          </button>
        </div>

        <!-- Waiting for results overlay on answers -->
        <div
          v-if="gameStore.hasAnswered && gameStore.phase === 'question_active'"
          class="lockin-card"
        >
          <div class="lockin-ring">
            <div class="lockin-ring-inner">
              <span class="material-symbols-outlined filled lockin-icon"
                >lock</span
              >
            </div>
          </div>
          <p class="lockin-title">Locked In!</p>
          <p class="lockin-subtitle">Waiting for other players…</p>
        </div>
      </div>

      <!-- Bottom Power-Up / Reaction Bar (Trivia Blitz only) -->
      <div v-if="gameStore.gameMode !== 'worst_case_scenario'" class="px-5 pb-5">
        <!-- Power-ups -->
        <div
          v-if="gameStore.phase === 'question_active' && !gameStore.hasAnswered"
          class="powerup-bar flex gap-3 mb-4"
        >
          <button
            v-if="
              gameStore.myPlayer && gameStore.myPlayer.power_ups.fifty_fifty > 0
            "
            @click="useFiftyFifty"
            class="powerup-btn powerup-fifty-fifty"
          >
            <span class="powerup-count">{{
              gameStore.myPlayer.power_ups.fifty_fifty
            }}</span>
            <span class="powerup-icon">🎯</span>
            <span class="powerup-label">50:50</span>
          </button>
          <button
            v-if="
              gameStore.myPlayer &&
              gameStore.myPlayer.power_ups.double_points > 0
            "
            @click="useDoublePoints"
            class="powerup-btn powerup-double-points"
            :class="{ active: gameStore.doublePointsActive }"
          >
            <span class="powerup-count">{{
              gameStore.myPlayer.power_ups.double_points
            }}</span>
            <span class="powerup-icon">⚡</span>
            <span class="powerup-label">2× Points</span>
          </button>
          <button
            v-if="
              gameStore.myPlayer &&
              gameStore.myPlayer.power_ups.freeze_timer > 0
            "
            @click="useFreezeTimer"
            class="powerup-btn powerup-freeze"
          >
            <span class="powerup-count">{{
              gameStore.myPlayer.power_ups.freeze_timer
            }}</span>
            <span class="powerup-icon">❄️</span>
            <span class="powerup-label">+5 Sec</span>
          </button>
        </div>
      </div>
    </template>
  </div>
</template>
