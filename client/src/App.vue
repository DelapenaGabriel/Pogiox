<script setup lang="ts">
import { onMounted } from "vue";
import { RouterView } from "vue-router";
import { soundService } from "./services/sounds";
import GlobalChat from "./components/GlobalChat.vue";
import { useGameStore } from "./stores/game";

const gameStore = useGameStore();

onMounted(() => {
  soundService.playBgm();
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
</style>
