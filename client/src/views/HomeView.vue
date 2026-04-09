<script setup lang="ts">
import { ref, onMounted } from "vue";
import { useRouter, useRoute } from "vue-router";
import { useAuthStore } from "../stores/auth";
import { soundService } from "../services/sounds";

const router = useRouter();
const route = useRoute();
const authStore = useAuthStore();
const isLoading = ref(false);
const showKickedModal = ref(false);

onMounted(async () => {
  if (!authStore.isAuthenticated) {
    isLoading.value = true;
    try {
      await authStore.signInAnonymously();
    } catch (e) {
      console.error("Auth error:", e);
    }
    isLoading.value = false;
  }

  if (route.query.error === 'host_left') {
    showKickedModal.value = true;
    router.replace('/');
    soundService.play('incorrect');
  }
});

function goHost() {
  soundService.play("click");
  router.push("/host");
}

function goJoin() {
  soundService.play("click");
  router.push("/join");
}

function goProfile() {
  soundService.play("click");
  router.push("/profile");
}
</script>

<template>
  <div
    class="px-6 pb-32 pt-12 flex flex-col items-center relative w-full"
  >
    <!-- Loading overlay -->
    <div
      v-if="isLoading"
      class="fixed inset-0 z-50 bg-background/80 backdrop-blur-sm flex items-center justify-center"
    >
      <div class="flex flex-col items-center gap-4">
        <div
          class="w-12 h-12 border-4 border-primary-container border-t-primary rounded-full animate-spin"
        ></div>
        <p class="text-on-surface font-semibold">Setting up...</p>
      </div>
    </div>

    <!-- Kicked Modal -->
    <Transition name="page">
      <div
        v-if="showKickedModal"
        class="fixed inset-0 z-[200] bg-black/60 backdrop-blur-sm flex items-center justify-center p-5"
      >
        <div class="bg-white border-[4px] border-black rounded-3xl w-full max-w-sm shadow-[12px_12px_0_rgba(0,0,0,1)] overflow-hidden animate-bounce-in relative">
          <!-- Pattern Header -->
          <div class="h-24 bg-[#ff6b6b] border-b-[4px] border-black flex items-center justify-center relative overflow-hidden">
             <!-- Background pattern -->
             <div class="absolute inset-0 opacity-20 pointer-events-none" style="background-image: radial-gradient(#000 2px, transparent 2px); background-size: 16px 16px;"></div>
             <!-- Icon -->
             <span class="material-symbols-outlined text-white text-[64px] font-black relative z-10 drop-shadow-md">sentiment_dissatisfied</span>
          </div>
          
          <div class="p-6 text-center">
            <h2 class="text-3xl font-black uppercase text-black mb-2 leading-tight">Session Ended</h2>
            <p class="text-black/70 font-bold mb-8 mt-2 leading-snug">
              The host has left the game and the session was closed. 
            </p>
            
            <button 
              @click="showKickedModal = false"
              class="w-full bg-[#1dd1a1] border-[3px] border-black text-black font-extrabold py-3.5 px-2 rounded-2xl shadow-[4px_4px_0_rgba(0,0,0,1)] hover:-translate-y-1 hover:shadow-[6px_6px_0_rgba(0,0,0,1)] transition-all active:translate-y-1 active:shadow-none uppercase text-lg"
            >
              Got it
            </button>
          </div>
        </div>
      </div>
    </Transition>

    <!-- Hero Section -->
    <div class="text-center mb-10 animate-slide-up">
      <h1 class="bubbly-title mb-4">
        <span class="l-1">P</span>
        <span class="l-2">O</span>
        <span class="l-3">G</span>
        <span class="l-4">I</span>
        <span class="l-5">O</span>
        <span class="l-6">X</span>
      </h1>
      <p
        class="text-lg text-gray-900 font-bold max-w-sm mx-auto drop-shadow-sm"
      >
        The ultimate party game. Host or join a room and battle your
        friends!
      </p>
    </div>

    <!-- Action Cards -->
    <div class="w-full max-w-md mb-10">
      <!-- Host Game Card -->
      <button
        @click="goHost"
        class="w-full text-left bg-gradient-to-br from-indigo-50 to-purple-50 border-[3px] border-black rounded-2xl p-6 relative overflow-hidden transition-all hover:-translate-y-1 hover:shadow-[6px_6px_0_#111827] shadow-[4px_4px_0_#111827] active:translate-y-1 active:translate-x-1 active:shadow-none group"
      >
        <div class="flex items-center gap-5 relative z-10">
          <div class="w-16 h-16 bg-[#c084fc] border-[3px] border-black rounded-xl flex items-center justify-center shrink-0 shadow-[2px_2px_0_#111827] group-hover:-rotate-12 group-hover:scale-110 transition-all">
            <span class="material-symbols-outlined text-black font-black text-3xl">cast</span>
          </div>
          <div class="flex-1">
            <h2 class="text-2xl font-black text-gray-900 mb-1 tracking-tighter uppercase leading-none">Host a Game</h2>
            <p class="text-sm text-gray-700 font-bold leading-tight">Create a room and share the code</p>
          </div>
          <span class="material-symbols-outlined text-gray-900 font-black text-2xl group-hover:translate-x-2 transition-transform">arrow_forward</span>
        </div>
      </button>

      <!-- Join Game Card -->
      <button
        @click="goJoin"
        class="w-full text-left bg-gradient-to-br from-pink-50 to-rose-50 border-[3px] border-black rounded-2xl p-6 relative overflow-hidden transition-all hover:-translate-y-1 hover:shadow-[6px_6px_0_#111827] shadow-[4px_4px_0_#111827] active:translate-y-1 active:translate-x-1 active:shadow-none group mt-5"
      >
        <div class="flex items-center gap-5 relative z-10">
          <div class="w-16 h-16 bg-[#f472b6] border-[3px] border-black rounded-xl flex items-center justify-center shrink-0 shadow-[2px_2px_0_#111827] group-hover:rotate-12 group-hover:scale-110 transition-all">
            <span class="material-symbols-outlined text-black font-black text-3xl">gamepad</span>
          </div>
          <div class="flex-1">
            <h2 class="text-2xl font-black text-gray-900 mb-1 tracking-tighter uppercase leading-none">Join a Game</h2>
            <p class="text-sm text-gray-700 font-bold leading-tight">Enter a room code to play</p>
          </div>
          <span class="material-symbols-outlined text-gray-900 font-black text-2xl group-hover:translate-x-2 transition-transform">arrow_forward</span>
        </div>
      </button>
    </div>

    <!-- Stats Bento Grid -->
    <div
      class="w-full max-w-md grid grid-cols-2 gap-4 mb-8"
      v-if="authStore.profile"
    >
      <div class="bg-[#fde047] border-[3px] border-black rounded-2xl text-center p-4 shadow-[4px_4px_0_#111827] transform transition-transform hover:-translate-y-1 hover:shadow-[6px_6px_0_#111827]">
        <p class="text-3xl sm:text-4xl font-black text-black mb-1 tracking-tighter">
          {{ authStore.profile.games_played }}
        </p>
        <p class="text-[10px] sm:text-xs text-black/80 font-black tracking-widest uppercase">
          Games Played
        </p>
      </div>
      <div class="bg-[#86efac] border-[3px] border-black rounded-2xl text-center p-4 shadow-[4px_4px_0_#111827] transform transition-transform hover:-translate-y-1 hover:shadow-[6px_6px_0_#111827]">
        <p class="text-3xl sm:text-4xl font-black text-black mb-1 tracking-tighter">
          {{ authStore.profile.games_won }}
        </p>
        <p class="text-[10px] sm:text-xs text-black/80 font-black tracking-widest uppercase">
          Victories
        </p>
      </div>
    </div>

    <!-- Bottom Nav -->
    <nav
      class="fixed bottom-0 left-0 right-0 bg-white border-t-4 border-black z-40 flex justify-center items-center min-h-[7rem]"
      style="border-radius: 2.5rem 2.5rem 0 0; padding-bottom: env(safe-area-inset-bottom);"
    >
      <div class="flex justify-between items-center w-full max-w-sm px-6 pb-2">
        <!-- Home (Active) -->
        <button
          @click="$router.push('/')"
          class="w-14 h-14 bg-gray-100 rounded-3xl flex items-center justify-center border-2 border-black shadow-[4px_4px_0_rgba(0,0,0,1)] transition-all"
        >
          <span class="material-symbols-outlined text-gray-900 filled"
            >home</span
          >
        </button>

        <!-- PLAY/JOIN button in center -->
        <button
          @click="goJoin"
          class="w-[5.5rem] h-[5.5rem] bg-white border-[3px] border-black rounded-[2rem] flex items-center justify-center font-black text-xl tracking-wide -mt-16 shadow-[4px_4px_0_rgba(0,0,0,1)] active:translate-y-1 active:shadow-[0_0_0_#000] transition-all hover:bg-gray-50"
        >
          PLAY
        </button>

        <!-- Profile -->
        <button
          @click="goProfile"
          class="w-14 h-14 bg-gray-100 rounded-3xl flex items-center justify-center border-2 border-transparent hover:border-black hover:shadow-[4px_4px_0_rgba(0,0,0,1)] transition-all"
        >
          <span class="material-symbols-outlined text-gray-900">person</span>
        </button>
      </div>
    </nav>
  </div>
</template>
