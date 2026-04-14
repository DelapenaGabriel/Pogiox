<script setup lang="ts">
import { ref, onMounted, onUnmounted } from "vue";
import { RouterView } from "vue-router";
import { soundService } from "./services/sounds";
import GlobalChat from "./components/GlobalChat.vue";
import { useGameStore } from "./stores/game";

const gameStore = useGameStore();
const isReconnecting = ref(false);

function onReconnecting() {
  // Only show overlay if we're in an active game session
  if (gameStore.session && gameStore.phase !== "idle") {
    isReconnecting.value = true;
  }
}

function onReconnected() {
  // Small delay so the user sees the "reconnected" state briefly
  setTimeout(() => {
    isReconnecting.value = false;
  }, 800);
}

onMounted(() => {
  soundService.playBgm();
  window.addEventListener("app-reconnecting", onReconnecting);
  window.addEventListener("app-reconnected", onReconnected);
});

onUnmounted(() => {
  window.removeEventListener("app-reconnecting", onReconnecting);
  window.removeEventListener("app-reconnected", onReconnected);
});
</script>

<template>
  <div
    class="flex flex-col flex-1 w-full fun-bg relative overflow-hidden"
  >
    <!-- Main content -->
    <RouterView v-slot="{ Component, route }">
      <Transition name="page" mode="out-in">
        <component :is="Component" :key="route.path" />
      </Transition>
    </RouterView>

    <!-- Global Chat Overlay -->
    <GlobalChat v-if="gameStore.session !== null" />

    <!-- Reconnecting Overlay -->
    <Transition name="reconnect-fade">
      <div
        v-if="isReconnecting"
        class="fixed inset-0 z-[9999] bg-black/70 backdrop-blur-md flex flex-col items-center justify-center gap-6 pointer-events-none"
      >
        <!-- Spinner -->
        <div class="reconnect-spinner"></div>
        <!-- Label -->
        <div
          class="bg-white border-[4px] border-black rounded-2xl px-8 py-4 shadow-[8px_8px_0_rgba(0,0,0,1)] animate-bounce-in"
        >
          <p class="text-xl font-black uppercase tracking-wider text-black text-center">
            Reconnecting…
          </p>
          <p class="text-sm font-bold text-black/60 text-center mt-1">
            Hold tight, getting you back in!
          </p>
        </div>
      </div>
    </Transition>
  </div>
</template>

<style>
.page-enter-active,
.page-leave-active {
  transition: all 0.3s ease;
}

.page-enter-from {
  opacity: 0;
  transform: translateX(20px);
}

.page-leave-to {
  opacity: 0;
  transform: translateX(-20px);
}

/* Reconnect overlay fade */
.reconnect-fade-enter-active,
.reconnect-fade-leave-active {
  transition: opacity 0.35s ease;
}
.reconnect-fade-enter-from,
.reconnect-fade-leave-to {
  opacity: 0;
}

/* Reconnect spinner */
.reconnect-spinner {
  width: 56px;
  height: 56px;
  border: 6px solid rgba(255, 255, 255, 0.25);
  border-top-color: #ffd83d;
  border-radius: 50%;
  animation: reconnect-spin 0.8s linear infinite;
}
@keyframes reconnect-spin {
  to {
    transform: rotate(360deg);
  }
}
</style>
