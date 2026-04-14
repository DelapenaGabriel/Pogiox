<script setup lang="ts">
import { ref, onMounted, onUnmounted } from "vue";
import { useRouter } from "vue-router";
import { useGameStore } from "../stores/game";
import { useAuthStore } from "../stores/auth";
import { supabase } from "../services/supabase";

const router = useRouter();
const gameStore = useGameStore();
const authStore = useAuthStore();

interface QuizPack {
  id: string;
  title: string;
  description: string;
  category: string;
  image_url: string | null;
  question_count: number;
}

const quizPacks = ref<QuizPack[]>([]);
const selectedPack = ref<QuizPack | null>(null);
const chaosMode = ref(false);
const questionCount = ref<number | "all">(10);
const timerOverride = ref<number | "default">("default");

const selectedGameMode = ref<
  "trivia_blitz" | "worst_case_scenario" | "uno" | null
>(null);
const hostingMode = ref<"local" | "online" | null>(null);
const isLoading = ref(false);
const isCreating = ref(false);
const loadError = ref<string | null>(null);

async function loadQuizPacks() {
  isLoading.value = true;
  loadError.value = null;

  try {
    if (!authStore.isAuthenticated) {
      await authStore.signInAnonymously();
    }

    // Race the query against a timeout so it doesn't hang forever
    const result = await Promise.race([
      supabase
        .from("quiz_packs")
        .select("*")
        .eq("is_public", true)
        .order("created_at", { ascending: false }),
      new Promise<never>((_, reject) =>
        setTimeout(() => reject(new Error("Request timed out")), 15_000),
      ),
    ]);

    const { data, error } = result as any;
    if (error) throw error;

    if (data) {
      quizPacks.value = data as QuizPack[];
      if (quizPacks.value.length > 0) {
        selectedPack.value = quizPacks.value[0];
      }
    }
  } catch (err: any) {
    console.error("Failed to load quiz packs:", err);
    loadError.value =
      err?.message || "Failed to load settings. Please try again.";
  } finally {
    isLoading.value = false;
  }
}

onMounted(async () => {
  await loadQuizPacks();

  // Auto-reload when returning from background
  document.addEventListener("visibilitychange", handleVisibility);
});

let _hiddenAt = 0;
function handleVisibility() {
  if (document.visibilityState === "hidden") {
    _hiddenAt = Date.now();
    return;
  }
  // Only re-load if we were hidden for more than 3 seconds
  if (Date.now() - _hiddenAt < 3_000) return;
  // Re-load quiz packs in case the connection was stale
  if (!isLoading.value && !isCreating.value) {
    console.log("[HostSetup] Resuming from background – reloading data…");
    loadQuizPacks();
  }
}

onUnmounted(() => {
  document.removeEventListener("visibilitychange", handleVisibility);
});

async function retryLoad() {
  // Force a fresh auth session before retrying
  try {
    await supabase.auth.refreshSession();
  } catch {
    /* ignore */
  }
  await loadQuizPacks();
}

async function createRoom() {
  if (!hostingMode.value) return;
  if (selectedGameMode.value === "trivia_blitz" && !selectedPack.value) return;
  if (selectedGameMode.value === "uno") {
    // UNO doesn't need a quiz pack
  }

  isCreating.value = true;

  try {
    const roomCode = await gameStore.createGame({
      quizPackId: selectedPack.value?.id,
      chaosMode: chaosMode.value,
      questionCount: questionCount.value,
      timerOverride: timerOverride.value,
      hostMode: hostingMode.value,
      gameMode: selectedGameMode.value!,
    });
    router.push(`/lobby/${roomCode}`);
  } catch (err: any) {
    console.error("Failed to create room:", err);
  } finally {
    isCreating.value = false;
  }
}

function goBackFromSettings() {
  hostingMode.value = null;
}

function goBackFromHostingMode() {
  selectedGameMode.value = null;
}
</script>

<template>
  <div
    class="px-6 pt-12 pb-20 flex flex-col items-center w-full min-h-[100dvh]"
  >
    <!-- Back Button -->
    <div
      class="w-full max-w-md mb-6 flex justify-start pl-1"
      v-if="!selectedGameMode"
    >
      <button
        @click="$router.push('/')"
        class="btn-kinetic !py-2.5 !px-5 flex items-center gap-2 group hover:-translate-x-1 transition-all"
      >
        <span
          class="material-symbols-outlined font-bold group-hover:-translate-x-1 transition-transform"
          >arrow_back</span
        >
        <span class="font-extrabold uppercase tracking-widest text-sm"
          >Back</span
        >
      </button>
    </div>

    <!-- Game Selection List -->
    <div
      v-if="!selectedGameMode"
      class="w-full flex flex-col items-center mb-8 animate-slide-up"
    >
      <div class="text-center mb-6 flex flex-col items-center px-6">
        <h1
          class="text-4xl sm:text-5xl font-black text-white mb-4 uppercase tracking-tighter"
          style="
            -webkit-text-stroke: 2px #111827;
            text-shadow:
              4px 4px 0 #111827,
              0 10px 20px rgba(0, 0, 0, 0.2);
          "
        >
          Host a Game
        </h1>
        <div
          class="bg-white border-[3px] border-black rounded-full px-5 py-1.5 shadow-[3px_3px_0_#111827] transform -rotate-1"
        >
          <p
            class="text-gray-900 font-bold text-xs sm:text-sm tracking-widest uppercase"
          >
            Select mode to continue
          </p>
        </div>
      </div>

      <!-- Horizontal Carousel -->
      <div
        class="w-full flex gap-4 overflow-x-auto pb-8 pt-4 px-6 snap-x snap-mandatory"
        style="scrollbar-width: none; -webkit-overflow-scrolling: touch"
      >
        <!-- Trivia Blitz Card -->
        <button
          @click="selectedGameMode = 'trivia_blitz'"
          class="premium-game-card group p-0 shrink-0 w-60 snap-center"
        >
          <!-- Image Background -->
          <img
            src="../assets/trivia_blitz_bg.png"
            alt="Trivia Blitz"
            class="absolute inset-0 w-full h-full object-cover transition-transform duration-500 group-hover:scale-105 z-0"
          />
          <!-- Vignette / Gradient -->
          <div
            class="absolute inset-0 bg-gradient-to-t from-black/80 via-transparent to-transparent pointer-events-none z-[5]"
          ></div>

          <div class="premium-card-character relative z-20 pt-4">
            <span
              class="premium-card-emoji group-hover:scale-110 transition-transform duration-300"
              >⚡</span
            >
          </div>
          <div class="premium-card-content relative z-20 pb-4">
            <h2 class="premium-card-title text-white drop-shadow-xl">
              Trivia<br />Blitz
            </h2>
          </div>
        </button>

        <!-- Worst-Case Scenario Card -->
        <button
          @click="selectedGameMode = 'worst_case_scenario'"
          class="premium-game-card group p-0 shrink-0 w-60 snap-center bg-[#ff6b6b]"
        >
          <!-- Image Background -->
          <img
            src="../assets/worst_case_bg.png"
            alt="Worst-Case Scenario"
            class="absolute inset-0 w-full h-full object-cover transition-transform duration-500 group-hover:scale-105 z-0"
          />
          <!-- Vignette / Gradient -->
          <div
            class="absolute inset-0 bg-gradient-to-t from-black/80 via-transparent to-transparent pointer-events-none z-[5]"
          ></div>

          <div class="premium-card-character relative z-20 pt-4">
            <span
              class="premium-card-emoji group-hover:scale-110 transition-transform duration-300"
              >☢️</span
            >
          </div>
          <div class="premium-card-content relative z-20 pb-4">
            <h2
              class="premium-card-title text-white drop-shadow-xl text-shadow-none"
            >
              Worst Case<br />Scenario
            </h2>
          </div>
        </button>

        <!-- UNO Card Game -->
        <button
          @click="selectedGameMode = 'uno'"
          class="premium-game-card group p-0 shrink-0 w-60 snap-center"
        >
          <!-- Image Background -->
          <img
            src="../assets/uno_bg.png"
            alt="UNO"
            class="absolute inset-0 w-full h-full object-cover transition-transform duration-500 group-hover:scale-105 z-0"
          />
          <!-- Vignette / Gradient -->
          <div
            class="absolute inset-0 bg-gradient-to-t from-black/90 via-black/30 to-transparent pointer-events-none z-[5]"
          ></div>

          <div class="premium-card-character relative z-20 pt-4">
            <span
              class="premium-card-emoji group-hover:scale-110 transition-transform duration-300"
              >🃏</span
            >
          </div>
          <div class="premium-card-content relative z-20 pb-4">
            <h2 class="premium-card-title text-white drop-shadow-xl">
              UNO
            </h2>
          </div>
        </button>

        <!-- Coming Soon Card -->
        <div
          class="premium-game-card shrink-0 w-60 snap-center bg-gray-200/50 border-[3px] border-black border-dashed flex flex-col items-center justify-center cursor-default z-0 hover:translate-y-0 hover:scale-100 hover:shadow-[4px_4px_0px_rgba(0,0,0,1)] active:translate-y-0 active:scale-100 active:shadow-[4px_4px_0px_rgba(0,0,0,1)]"
        >
          <div class="flex flex-col items-center gap-3 opacity-60">
            <span class="material-symbols-outlined text-[3rem] text-gray-500"
              >construction</span
            >
            <h2
              class="text-gray-600 font-black text-xl uppercase tracking-tighter text-center"
            >
              More Games<br />Coming Soon
            </h2>
          </div>
        </div>

        <!-- Padding block to let the last item scroll fully to center/left -->
        <div class="w-4 shrink-0 pointer-events-none"></div>
      </div>
    </div>

    <!-- Hosting Mode Selection -->
    <div
      v-else-if="selectedGameMode && !hostingMode"
      class="w-full max-w-md mb-8 animate-slide-up"
    >
      <div
        class="w-full flex items-center justify-between mb-6 pb-5 border-b-[3px] border-black"
      >
        <button
          @click="goBackFromHostingMode"
          class="btn-kinetic !py-2.5 !px-4 flex items-center gap-2 group hover:-translate-x-1 transition-all"
        >
          <span
            class="material-symbols-outlined text-[18px] font-bold group-hover:-translate-x-1 transition-transform"
            >arrow_back</span
          >
          <span class="font-extrabold uppercase tracking-widest text-xs"
            >Back</span
          >
        </button>
        <div
          class="bg-white border-[3px] border-black rounded-full px-4 py-1.5 shadow-[3px_3px_0_#111827] transform rotate-2"
        >
          <span
            class="font-black text-sm flex items-center gap-1.5 tracking-tight uppercase"
            :class="
              selectedGameMode === 'uno' ? 'text-purple-600' : 'text-primary'
            "
          >
            <template v-if="selectedGameMode === 'trivia_blitz'"
              >⚡ Trivia Blitz</template
            >
            <template v-else-if="selectedGameMode === 'worst_case_scenario'"
              >☢️ Worst Case</template
            >
            <template v-else-if="selectedGameMode === 'uno'">🃏 UNO</template>
          </span>
        </div>
      </div>

      <div class="text-center mb-8 flex flex-col items-center">
        <h2
          class="text-3xl sm:text-4xl font-black text-white mb-4 uppercase tracking-tighter leading-tight max-w-[280px]"
          style="
            -webkit-text-stroke: 2px #111827;
            text-shadow:
              4px 4px 0 #111827,
              0 8px 16px rgba(0, 0, 0, 0.2);
          "
        >
          How do you want to play?
        </h2>
        <div
          class="bg-white border-[3px] border-black rounded-full px-5 py-1.5 shadow-[3px_3px_0_#111827] transform -rotate-1"
        >
          <p
            class="text-gray-900 font-bold text-xs sm:text-sm tracking-widest uppercase"
          >
            Choose your style
          </p>
        </div>
      </div>

      <div class="w-full space-y-4">
        <!-- Local Party Card -->
        <button
          @click="hostingMode = 'local'"
          class="w-full text-left bg-gradient-to-br from-amber-50 to-orange-50 border-[3px] border-black rounded-2xl p-6 relative overflow-hidden transition-all hover:-translate-y-1 hover:shadow-[6px_6px_0_#111827] shadow-[4px_4px_0_#111827] active:translate-y-1 active:translate-x-1 active:shadow-none group"
        >
          <div class="flex items-center gap-4 relative z-10">
            <div
              class="w-14 h-14 bg-amber-400 border-[3px] border-black rounded-xl flex items-center justify-center text-3xl shrink-0 shadow-[2px_2px_0_#111827] group-hover:-rotate-12 group-hover:scale-110 transition-all"
            >
              📺
            </div>
            <div class="flex-1">
              <h3
                class="text-2xl font-black text-gray-900 mb-1 tracking-tighter uppercase leading-none"
              >
                Local Party
              </h3>
              <p class="text-sm text-gray-700 font-bold leading-tight">
                Your screen becomes the main display. Players join on their
                phones.
              </p>
            </div>
            <span
              class="material-symbols-outlined text-gray-900 font-black text-2xl group-hover:translate-x-2 transition-transform"
              >arrow_forward</span
            >
          </div>
          <div class="flex gap-2 mt-4 ml-[4.5rem] relative z-10">
            <span
              class="text-[10px] bg-white border-2 border-black text-gray-900 font-black px-2.5 py-1 rounded-full shadow-[2px_2px_0_#111827] uppercase tracking-widest leading-none"
              >TV / Projector</span
            >
            <span
              class="text-[10px] bg-white border-2 border-black text-gray-900 font-black px-2.5 py-1 rounded-full shadow-[2px_2px_0_#111827] uppercase tracking-widest leading-none"
              >Host controls</span
            >
          </div>
        </button>

        <!-- Online Card -->
        <button
          @click="hostingMode = 'online'"
          class="w-full text-left bg-gradient-to-br from-cyan-50 to-blue-50 border-[3px] border-black rounded-2xl p-6 relative overflow-hidden transition-all hover:-translate-y-1 hover:shadow-[6px_6px_0_#111827] shadow-[4px_4px_0_#111827] active:translate-y-1 active:translate-x-1 active:shadow-none group mt-5"
        >
          <div class="flex items-center gap-4 relative z-10">
            <div
              class="w-14 h-14 bg-cyan-400 border-[3px] border-black rounded-xl flex items-center justify-center text-3xl shrink-0 shadow-[2px_2px_0_#111827] group-hover:rotate-12 group-hover:scale-110 transition-all"
            >
              🌐
            </div>
            <div class="flex-1">
              <h3
                class="text-2xl font-black text-gray-900 mb-1 tracking-tighter uppercase leading-none"
              >
                Online
              </h3>
              <p class="text-sm text-gray-700 font-bold leading-tight">
                Everyone plays on their own device — including you!
              </p>
            </div>
            <span
              class="material-symbols-outlined text-gray-900 font-black text-2xl group-hover:translate-x-2 transition-transform"
              >arrow_forward</span
            >
          </div>
          <div class="flex gap-2 mt-4 ml-[4.5rem] relative z-10">
            <span
              class="text-[10px] bg-white border-2 border-black text-gray-900 font-black px-2.5 py-1 rounded-full shadow-[2px_2px_0_#111827] uppercase tracking-widest leading-none"
              >Play along</span
            >
            <span
              class="text-[10px] bg-white border-2 border-black text-gray-900 font-black px-2.5 py-1 rounded-full shadow-[2px_2px_0_#111827] uppercase tracking-widest leading-none"
              >Remote play</span
            >
          </div>
        </button>
      </div>
    </div>

    <!-- Settings & Setup for Selected Game -->
    <div
      v-else
      class="w-full max-w-md animate-slide-up flex flex-col items-center"
    >
      <!-- Header for Selected Game -->
      <div
        class="w-full flex items-center justify-between mb-8 pb-5 border-b-[3px] border-black"
      >
        <button
          @click="goBackFromSettings"
          class="btn-kinetic !py-2.5 !px-4 flex items-center gap-2 group hover:-translate-x-1 transition-all"
        >
          <span
            class="material-symbols-outlined text-[18px] font-bold group-hover:-translate-x-1 transition-transform"
            >arrow_back</span
          >
          <span class="font-extrabold uppercase tracking-widest text-xs"
            >Mode</span
          >
        </button>
        <div class="flex items-center gap-2">
          <span
            v-if="hostingMode === 'local'"
            class="text-[10px] bg-amber-100 border-2 border-black text-amber-900 font-black px-2.5 py-1 rounded-full shadow-[2px_2px_0_#111827] uppercase tracking-widest"
            >📺 Local</span
          >
          <span
            v-else
            class="text-[10px] bg-cyan-100 border-2 border-black text-cyan-900 font-black px-2.5 py-1 rounded-full shadow-[2px_2px_0_#111827] uppercase tracking-widest"
            >🌐 Online</span
          >
          <span
            v-if="selectedGameMode === 'trivia_blitz'"
            class="font-black text-sm text-primary tracking-tighter uppercase whitespace-nowrap bg-white border-2 border-black rounded-full px-2.5 py-0.5 shadow-[2px_2px_0_#111827]"
            >⚡ Blitz</span
          >
          <span
            v-if="selectedGameMode === 'worst_case_scenario'"
            class="font-black text-sm text-[#ff6b6b] tracking-tighter uppercase whitespace-nowrap bg-white border-2 border-black rounded-full px-2.5 py-0.5 shadow-[2px_2px_0_#111827]"
            >☢️ Scenario</span
          >
          <span
            v-if="selectedGameMode === 'uno'"
            class="font-black text-sm text-purple-600 tracking-tighter uppercase whitespace-nowrap bg-white border-2 border-black rounded-full px-2.5 py-0.5 shadow-[2px_2px_0_#111827]"
            >🃏 UNO</span
          >
        </div>
      </div>

      <!-- Loading -->
      <div
        v-if="isLoading"
        class="w-full text-center py-16 flex flex-col items-center"
      >
        <!-- Floating Element -->
        <div class="mb-8 relative flex items-center justify-center">
          <div
            class="w-20 h-20 bg-[#feca57] border-[4px] border-black rounded-full flex items-center justify-center pointer-events-none shadow-[6px_6px_0_#111827] animate-bounce"
          >
            <span
              class="material-symbols-outlined text-[40px] text-black font-black animate-spin"
              style="animation-duration: 3s"
              >settings</span
            >
          </div>
        </div>

        <!-- Loading Text -->
        <div
          class="bg-white border-[3px] border-black rounded-full px-6 py-2.5 shadow-[4px_4px_0_#111827] transform -rotate-2"
        >
          <p
            class="font-black text-black uppercase tracking-widest text-sm flex items-center gap-2"
          >
            Loading Settings
            <span class="flex gap-1 ml-1 pt-1">
              <span class="w-2 h-2 bg-black rounded-full animate-bounce"></span>
              <span
                class="w-2 h-2 bg-black rounded-full animate-bounce [animation-delay:0.15s]"
              ></span>
              <span
                class="w-2 h-2 bg-black rounded-full animate-bounce [animation-delay:0.3s]"
              ></span>
            </span>
          </p>
        </div>
      </div>

      <!-- Load Error -->
      <div
        v-else-if="loadError"
        class="w-full text-center py-16 flex flex-col items-center"
      >
        <div class="mb-8 relative flex items-center justify-center">
          <div
            class="w-20 h-20 bg-[#ff6b6b] border-[4px] border-black rounded-full flex items-center justify-center pointer-events-none shadow-[6px_6px_0_#111827]"
          >
            <span
              class="material-symbols-outlined text-[40px] text-white font-black"
              >wifi_off</span
            >
          </div>
        </div>
        <div
          class="bg-white border-[3px] border-black rounded-2xl px-6 py-4 shadow-[4px_4px_0_#111827] transform -rotate-1 mb-6 max-w-xs"
        >
          <p
            class="font-black text-black uppercase tracking-widest text-sm mb-2"
          >
            Connection Lost
          </p>
          <p class="text-gray-600 text-xs font-bold leading-relaxed">
            Looks like the connection dropped while you were away. Tap below to
            reconnect!
          </p>
        </div>
        <button @click="retryLoad" class="btn-kinetic flex items-center gap-2">
          <span class="material-symbols-outlined font-bold">refresh</span>
          <span class="font-extrabold uppercase tracking-widest text-sm"
            >Try Again</span
          >
        </button>
      </div>

      <!-- Settings -->
      <div class="w-full space-y-6 mb-8" v-else>
        <!-- Custom Game Settings Header -->
        <div
          class="inline-block bg-[#ff9ff3] border-[3px] border-black px-5 py-2 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] mb-2 transform -rotate-2"
        >
          <h3
            class="text-xl font-black text-black uppercase tracking-widest flex items-center gap-2"
          >
            <span class="material-symbols-outlined text-black font-black"
              >tune</span
            >
            Game Settings
          </h3>
        </div>

        <div
          v-if="selectedGameMode === 'trivia_blitz'"
          class="space-y-6 bg-white border-[3px] border-black rounded-2xl p-6 shadow-[6px_6px_0_rgba(0,0,0,1)]"
        >
          <!-- Category -->
          <div>
            <label
              class="block text-sm font-black text-black uppercase tracking-widest mb-2"
              >Category</label
            >
            <div class="relative">
              <select
                v-model="selectedPack"
                class="w-full bg-[#f0f0f0] border-[3px] border-black py-3 px-4 pr-12 rounded-xl appearance-none text-black font-bold focus:bg-[#feca57] focus:outline-none focus:shadow-[4px_4px_0_rgba(0,0,0,1)] transition-all cursor-pointer"
              >
                <option v-for="pack in quizPacks" :key="pack.id" :value="pack">
                  {{ pack.category }} - {{ pack.title }}
                </option>
              </select>
              <div
                class="absolute right-3 top-1/2 -translate-y-1/2 w-8 h-8 bg-black rounded-lg flex items-center justify-center pointer-events-none"
              >
                <span class="material-symbols-outlined text-white font-black"
                  >expand_more</span
                >
              </div>
            </div>
          </div>

          <!-- Questions count -->
          <div>
            <label
              class="block text-sm font-black text-black uppercase tracking-widest mb-2"
              >Questions Limit</label
            >
            <div class="grid grid-cols-4 gap-3">
              <button
                v-for="count in [5, 10, 15, 'all'] as const"
                :key="count"
                @click="questionCount = count"
                class="py-3 flex items-center justify-center rounded-xl font-black uppercase tracking-widest border-[3px] border-black transition-all hover:-translate-y-[2px] active:translate-y-[2px] active:translate-x-[2px] active:shadow-none"
                :class="
                  questionCount === count
                    ? 'bg-[#1dd1a1] text-black shadow-[4px_4px_0_rgba(0,0,0,1)] -translate-y-[2px]'
                    : 'bg-gray-100 text-gray-500 hover:bg-gray-200 shadow-[2px_2px_0_rgba(0,0,0,1)] hover:shadow-[4px_4px_0_rgba(0,0,0,1)] hover:text-black'
                "
              >
                {{ count === "all" ? "All" : count }}
              </button>
            </div>
          </div>

          <!-- Timer -->
          <div>
            <label
              class="block text-sm font-black text-black uppercase tracking-widest mb-2"
              >Time per Question</label
            >
            <div class="grid grid-cols-3 gap-3">
              <button
                @click="timerOverride = 10"
                class="py-3 px-1 rounded-xl border-[3px] border-black transition-all flex flex-col items-center justify-center hover:-translate-y-[2px] active:translate-y-[2px] active:translate-x-[2px] active:shadow-none"
                :class="
                  timerOverride === 10
                    ? 'bg-[#ff6b6b] text-black shadow-[4px_4px_0_rgba(0,0,0,1)] -translate-y-[2px]'
                    : 'bg-gray-100 text-gray-500 hover:bg-gray-200 shadow-[2px_2px_0_rgba(0,0,0,1)] hover:shadow-[4px_4px_0_rgba(0,0,0,1)] hover:text-black'
                "
              >
                <span class="font-black text-xl">10s</span>
                <span class="text-[10px] font-black uppercase tracking-widest"
                  >Fast</span
                >
              </button>
              <button
                @click="timerOverride = 'default'"
                class="py-3 px-1 flex flex-col items-center justify-center rounded-xl border-[3px] border-black transition-all hover:-translate-y-[2px] active:translate-y-[2px] active:translate-x-[2px] active:shadow-none"
                :class="
                  timerOverride === 'default'
                    ? 'bg-[#feca57] text-black shadow-[4px_4px_0_rgba(0,0,0,1)] -translate-y-[2px]'
                    : 'bg-gray-100 text-gray-500 hover:bg-gray-200 shadow-[2px_2px_0_rgba(0,0,0,1)] hover:shadow-[4px_4px_0_rgba(0,0,0,1)] hover:text-black'
                "
              >
                <span class="font-black text-xl">Mix</span>
                <span class="text-[10px] font-black uppercase tracking-widest"
                  >Normal</span
                >
              </button>
              <button
                @click="timerOverride = 30"
                class="py-3 px-1 flex flex-col items-center justify-center rounded-xl border-[3px] border-black transition-all hover:-translate-y-[2px] active:translate-y-[2px] active:translate-x-[2px] active:shadow-none"
                :class="
                  timerOverride === 30
                    ? 'bg-[#48dbfb] text-black shadow-[4px_4px_0_rgba(0,0,0,1)] -translate-y-[2px]'
                    : 'bg-gray-100 text-gray-500 hover:bg-gray-200 shadow-[2px_2px_0_rgba(0,0,0,1)] hover:shadow-[4px_4px_0_rgba(0,0,0,1)] hover:text-black'
                "
              >
                <span class="font-black text-xl">30s</span>
                <span class="text-[10px] font-black uppercase tracking-widest"
                  >Slow</span
                >
              </button>
            </div>
          </div>

          <!-- Chaos Mode -->
          <div class="pt-6 mt-6 border-t-[3px] border-black">
            <button
              @click="chaosMode = !chaosMode"
              class="w-full flex items-center justify-between group p-2 -mx-2 hover:bg-gray-100 rounded-xl transition-colors"
            >
              <div class="flex items-center gap-4">
                <div
                  class="w-14 h-14 flex flex-col justify-center items-center rounded-xl border-[3px] border-black transition-colors shadow-[2px_2px_0_rgba(0,0,0,1)]"
                  :class="chaosMode ? 'bg-[#feca57]' : 'bg-gray-200'"
                >
                  <span
                    class="text-[28px] leading-none"
                    :class="{ 'animate-spin': chaosMode }"
                    >🌀</span
                  >
                </div>
                <div class="text-left">
                  <p
                    class="font-black text-black uppercase tracking-widest text-lg leading-none mb-1"
                  >
                    Chaos Mode
                  </p>
                  <p class="text-xs font-bold text-gray-600">
                    Random effects every round
                  </p>
                </div>
              </div>
              <div
                class="w-16 h-8 border-[3px] border-black rounded-full relative flex items-center transition-colors duration-300 shadow-[inset_0_2px_4px_rgba(0,0,0,0.1)] shrink-0"
                :class="chaosMode ? 'bg-[#1dd1a1]' : 'bg-gray-300'"
              >
                <div
                  class="absolute left-0.5 w-6 h-6 bg-white border-[3px] border-black rounded-full shadow-[2px_2px_0_rgba(0,0,0,1)] transition-transform duration-300 flex justify-center items-center"
                  :class="chaosMode ? 'translate-x-7' : 'translate-x-0'"
                >
                  <div
                    class="w-1.5 h-1.5 bg-black rounded-full opacity-0 transition-opacity duration-300"
                    :class="{ 'opacity-100': chaosMode }"
                  ></div>
                </div>
              </div>
            </button>
          </div>
        </div>

        <!-- Worst Case Scenario Settings -->
        <!-- UNO Settings -->
        <div
          v-else-if="selectedGameMode === 'uno'"
          class="space-y-6 bg-white border-[3px] border-black rounded-2xl p-6 shadow-[6px_6px_0_rgba(0,0,0,1)]"
        >
          <!-- Turn Timer -->
          <div>
            <label
              class="block text-sm font-black text-black uppercase tracking-widest mb-2"
              >Turn Timer</label
            >
            <div class="grid grid-cols-3 gap-3">
              <button
                @click="timerOverride = 'default'"
                class="py-3 px-1 flex flex-col items-center justify-center rounded-xl border-[3px] border-black transition-all hover:-translate-y-[2px] active:translate-y-[2px] active:translate-x-[2px] active:shadow-none"
                :class="
                  timerOverride === 'default'
                    ? 'bg-purple-500 text-white shadow-[4px_4px_0_rgba(0,0,0,1)] -translate-y-[2px]'
                    : 'bg-gray-100 text-gray-500 hover:bg-gray-200 shadow-[2px_2px_0_rgba(0,0,0,1)] hover:shadow-[4px_4px_0_rgba(0,0,0,1)] hover:text-black'
                "
              >
                <span class="font-black text-xl">∞</span>
                <span class="text-[10px] font-black uppercase tracking-widest"
                  >No Limit</span
                >
              </button>
              <button
                @click="timerOverride = 15"
                class="py-3 px-1 rounded-xl border-[3px] border-black transition-all flex flex-col items-center justify-center hover:-translate-y-[2px] active:translate-y-[2px] active:translate-x-[2px] active:shadow-none"
                :class="
                  timerOverride === 15
                    ? 'bg-[#ff6b6b] text-white shadow-[4px_4px_0_rgba(0,0,0,1)] -translate-y-[2px]'
                    : 'bg-gray-100 text-gray-500 hover:bg-gray-200 shadow-[2px_2px_0_rgba(0,0,0,1)] hover:shadow-[4px_4px_0_rgba(0,0,0,1)] hover:text-black'
                "
              >
                <span class="font-black text-xl">15s</span>
                <span class="text-[10px] font-black uppercase tracking-widest"
                  >Fast</span
                >
              </button>
              <button
                @click="timerOverride = 30"
                class="py-3 px-1 flex flex-col items-center justify-center rounded-xl border-[3px] border-black transition-all hover:-translate-y-[2px] active:translate-y-[2px] active:translate-x-[2px] active:shadow-none"
                :class="
                  timerOverride === 30
                    ? 'bg-[#48dbfb] text-black shadow-[4px_4px_0_rgba(0,0,0,1)] -translate-y-[2px]'
                    : 'bg-gray-100 text-gray-500 hover:bg-gray-200 shadow-[2px_2px_0_rgba(0,0,0,1)] hover:shadow-[4px_4px_0_rgba(0,0,0,1)] hover:text-black'
                "
              >
                <span class="font-black text-xl">30s</span>
                <span class="text-[10px] font-black uppercase tracking-widest"
                  >Relaxed</span
                >
              </button>
            </div>
          </div>

          <div
            class="bg-purple-100 border-2 border-dashed border-purple-400 rounded-xl p-4 mt-4"
          >
            <h4
              class="font-black tracking-widest uppercase text-purple-800 text-sm mb-2 flex items-center gap-1.5"
            >
              <span class="material-symbols-outlined text-base">info</span>
              How it works
            </h4>
            <p class="text-purple-800 text-xs font-bold leading-relaxed">
              Classic UNO! Match cards by color or number, use action cards to
              mess with your opponents, and be the first to empty your hand.
              Don't forget to call UNO when you have one card left!
            </p>
          </div>
        </div>

        <div
          v-else-if="selectedGameMode === 'worst_case_scenario'"
          class="space-y-6 bg-white border-[3px] border-black rounded-2xl p-6 shadow-[6px_6px_0_rgba(0,0,0,1)]"
        >
          <!-- Rounds count -->
          <div>
            <label
              class="block text-sm font-black text-black uppercase tracking-widest mb-2"
              >Number of Scenarios</label
            >
            <div class="grid grid-cols-4 gap-3">
              <button
                v-for="count in [3, 5, 10, 'all'] as const"
                :key="count"
                @click="questionCount = count"
                class="py-3 flex flex-col items-center justify-center rounded-xl font-black uppercase tracking-widest border-[3px] border-black transition-all hover:-translate-y-[2px] active:translate-y-[2px] active:translate-x-[2px] active:shadow-none"
                :class="
                  questionCount === count
                    ? 'bg-[#ff6b6b] text-black shadow-[4px_4px_0_rgba(0,0,0,1)] -translate-y-[2px]'
                    : 'bg-gray-100 text-gray-500 hover:bg-gray-200 shadow-[2px_2px_0_rgba(0,0,0,1)] hover:shadow-[4px_4px_0_rgba(0,0,0,1)] hover:text-black'
                "
              >
                <span class="text-xl leading-none mb-1">{{
                  count === "all" ? "∞" : count
                }}</span>
                <span class="text-[10px]">{{
                  count === "all" ? "All" : "Rounds"
                }}</span>
              </button>
            </div>
          </div>

          <div
            class="bg-amber-100 border-2 border-dashed border-amber-400 rounded-xl p-4 mt-6"
          >
            <h4
              class="font-black tracking-widest uppercase text-amber-800 text-sm mb-2 flex items-center gap-1.5"
            >
              <span class="material-symbols-outlined text-base">info</span>
              How it works
            </h4>
            <p class="text-amber-800 text-xs font-bold leading-relaxed">
              Every round, players must rank 5 items to survive a catastrophic
              worst-case scenario. Score points based on how close your ranking
              is to the scientifically proven correct order!
            </p>
          </div>
        </div>
      </div>

      <!-- Create Room Button -->
      <div class="w-full max-w-md">
        <button
          @click="createRoom"
          :disabled="
            (selectedGameMode === 'trivia_blitz' && !selectedPack) || isCreating
          "
          class="btn-kinetic w-full flex items-center justify-center gap-3 text-lg disabled:opacity-40 disabled:cursor-not-allowed"
          :class="{ 'animate-pulse-glow': selectedPack && !isCreating }"
        >
          <div
            v-if="isCreating"
            class="w-6 h-6 border-3 border-white border-t-transparent rounded-full animate-spin"
          ></div>
          <span v-else class="material-symbols-outlined text-2xl"
            >rocket_launch</span
          >
          {{ isCreating ? "Creating Room..." : "Start Game" }}
        </button>
      </div>
    </div>
  </div>
</template>
