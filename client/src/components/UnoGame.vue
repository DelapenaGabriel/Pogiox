<script setup lang="ts">
import { ref, computed, onMounted, onUnmounted } from "vue";
import { useRouter } from "vue-router";
import { useGameStore } from "../stores/game";
import { realtimeService } from "../services/realtime";
import { soundService } from "../services/sounds";
import confetti from "canvas-confetti";
import {
  createUnoGame,
  playCard,
  playerDrawCard,
  callUno,
  catchUno,
  forceDrawOnTimeout,
  getPlayerView,
  getHostView,
  type UnoGameState,
  type UnoPlayerView,
  type UnoColor,
  type UnoCard,
} from "../services/unoEngine";

const router = useRouter();
const gameStore = useGameStore();

// === State ===
const playerView = ref<UnoPlayerView | null>(null);
const unoGameState = ref<UnoGameState | null>(null); // Only set on host
const showColorPicker = ref(false);
const pendingWildCardId = ref<string | null>(null);
const unoCallFlash = ref(false);
const unoCallPlayerName = ref("");
const turnTimerRemaining = ref(0);
const turnTimerInterval = ref<ReturnType<typeof setInterval> | null>(null);
const showWinOverlay = ref(false);
const showLeaveConfirm = ref(false);
const penaltyFlash = ref(false);
const penaltyFlashText = ref("");
const penaltyFlashAmount = ref(0);
const warningFlash = ref(false);
const warningFlashText = ref("");
const winnerName = ref("");
const newlyDrawnCards = ref<Set<string>>(new Set());

// Special card animation state
const specialCardFlash = ref<
  "skip" | "reverse" | "draw2" | "wild4" | "wild" | null
>(null);
const specialCardColor = ref<string>("");
const specialCardTarget = ref<string>("");
const lastKnownTopDiscardId = ref<string | null>(null);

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

// === Computed ===
const isMyTurn = computed(() => {
  return playerView.value?.currentPlayerId === playerView.value?.myId;
});



// Determine the correct turn order (clockwise) starting from the player AFTER me
const orderedOpponents = computed(() => {
  if (!playerView.value) return [];
  const players = playerView.value.players;
  const myIndex = players.findIndex((p) => p.id === playerView.value!.myId);
  if (myIndex === -1) return [];

  const ordered = [];
  for (let i = 1; i < players.length; i++) {
    const idx = (myIndex + i) % players.length;
    ordered.push(players[idx]);
  }
  return ordered;
});

// Circular positioning for opponents (Game Pigeon-style)
const opponentPositions = computed(() => {
  const opponents = orderedOpponents.value;
  const count = opponents.length;
  if (count === 0) return [];

  // Arc from left-bottom (250°) to right-bottom (110°), sweeping clockwise across the top
  const arcStart = 250;
  const arcSpan = 220;
  const cx = 50, cy = 46;
  const rx = 42, ry = 38;

  return opponents.map((player, i) => {
    const t = count === 1 ? 0.5 : i / (count - 1);
    const angleDeg = (arcStart + t * arcSpan) % 360;
    const angleRad = (angleDeg * Math.PI) / 180;

    return {
      player,
      left: `${cx + rx * Math.sin(angleRad)}%`,
      top: `${cy - ry * Math.cos(angleRad)}%`,
      angleDeg,
    };
  });
});

// Calculate multiple arrows positioned between players
const directionArrows = computed(() => {
  const count = opponentPositions.value.length;
  if (count === 0 || !playerView.value) return [];

  // Slightly smaller radius so arrows sit slightly inside the ring
  const cx = 50, cy = 46;
  const rx = 36, ry = 32; 
  
  // We make an array of angles representing the players
  const playerAngles = [180, ...opponentPositions.value.map(p => p.angleDeg)]; // User is at 180 (bottom)
  
  const arrows = [];
  for (let i = 0; i < playerAngles.length; i++) {
    const a1 = playerAngles[i];
    const a2 = playerAngles[(i + 1) % playerAngles.length];
    
    // Always find the clockwise angular distance from a1 to a2
    const clockwiseDiff = (a2 - a1 + 360) % 360;
    
    const gapAngle = (a1 + clockwiseDiff / 2) % 360;
    const angleRad = (gapAngle * Math.PI) / 180;

    // 'double_arrow' icon inherently points RIGHT.
    // At gapAngle=0 (Top), moving clockwise points Right -> rotate(0)
    // At gapAngle=90 (Right), moving clockwise points Down -> rotate(90)
    // So rotateDeg is exactly gapAngle for Clockwise, and +180 for Counter-Clockwise.
    const rotateDeg = playerView.value.direction === 1 
      ? gapAngle 
      : gapAngle + 180;

    arrows.push({
      id: `arrow-${i}`,
      left: `${cx + rx * Math.sin(angleRad)}%`,
      top: `${cy - ry * Math.cos(angleRad)}%`,
      rotateDeg
    });
  }
  return arrows;
});

// Angle from center toward active opponent (for spotlight beam)
const activeSpotlightAngle = computed(() => {
  if (!playerView.value) return null;
  if (playerView.value.currentPlayerId === playerView.value.myId) return null;
  const pos = opponentPositions.value.find(
    (p) => p.player.id === playerView.value!.currentPlayerId,
  );
  return pos ? pos.angleDeg : null;
});

// Clean nickname: if it looks like a raw ID, show first 6 chars
function displayName(name: string): string {
  if (!name) return "Player";
  // If name looks like a UUID or starts with player_, clean it up
  if (name.match(/^[0-9a-f]{8}-/) || name.startsWith("player_")) {
    return name.slice(0, 8);
  }
  return name;
}

// === Card Display Helpers ===
function getCardColorClass(card: UnoCard): string {
  if (card.color === "wild")
    return card.chosenColor ? `uno-card-${card.chosenColor}` : "uno-card-wild";
  return `uno-card-${card.color}`;
}

function getCardDisplay(card: UnoCard): { value: string; icon: string } {
  const icons: Record<string, string> = {
    skip: "⊘",
    reverse: "⟲",
    draw2: "+2",
    wild: "★",
    wild4: "+4",
  };
  if (card.value in icons) {
    return { value: icons[card.value], icon: card.value };
  }
  return { value: card.value, icon: "" };
}

function getSmallCardValue(card: UnoCard): string {
  const map: Record<string, string> = {
    skip: "⊘",
    reverse: "⟲",
    draw2: "+2",
    wild: "★",
    wild4: "+4",
  };
  return map[card.value] || card.value;
}

// === Game Actions ===
function handleCardTap(card: UnoCard) {
  if (!playerView.value || !isMyTurn.value) return;
  if (!playerView.value.playableCardIds.includes(card.id)) return;

  // Wild card — show color picker
  if (card.color === "wild") {
    pendingWildCardId.value = card.id;
    showColorPicker.value = true;
    soundService.play("click");
    return;
  }

  // Play card
  doPlayCard(card.id);
}

// === Drag and Drop (Pointer Events) ===
const draggedCard = ref<UnoCard | null>(null);
const dragPos = ref({ x: 0, y: 0 });
const startPos = ref({ x: 0, y: 0 });
const isDragOverDiscard = ref(false);



function isPlayable(card: UnoCard) {
  return isMyTurn.value && playerView.value?.playableCardIds.includes(card.id);
}

function onPointerDown(e: PointerEvent, card: UnoCard) {
  if (!isPlayable(card)) return;
  draggedCard.value = card;
  startPos.value = { x: e.clientX, y: e.clientY };
  dragPos.value = { x: 0, y: 0 };
  const el = e.currentTarget as HTMLElement;
  el.setPointerCapture(e.pointerId);
}

function onPointerMove(e: PointerEvent) {
  if (!draggedCard.value) return;

  const dx = e.clientX - startPos.value.x;
  const dy = e.clientY - startPos.value.y;

  dragPos.value = { x: dx, y: dy };

  // Check hover state over discard pile
  const discardEl = document.getElementById("uno-discard-pile");
  if (discardEl) {
    const rect = discardEl.getBoundingClientRect();
    isDragOverDiscard.value =
      e.clientX >= rect.left - 20 &&
      e.clientX <= rect.right + 20 &&
      e.clientY >= rect.top - 20 &&
      e.clientY <= rect.bottom + 20;
  }
}

function onPointerUp(e: PointerEvent) {
  if (!draggedCard.value) return;
  const el = e.currentTarget as HTMLElement;
  el.releasePointerCapture(e.pointerId);

  const card = draggedCard.value;
  const distanceMoved = Math.sqrt(dragPos.value.x ** 2 + dragPos.value.y ** 2);

  draggedCard.value = null;
  dragPos.value = { x: 0, y: 0 };
  isDragOverDiscard.value = false;

  const discardEl = document.getElementById("uno-discard-pile");
  if (discardEl) {
    const rect = discardEl.getBoundingClientRect();
    // Expanded drop zone
    if (
      e.clientX >= rect.left - 20 &&
      e.clientX <= rect.right + 20 &&
      e.clientY >= rect.top - 20 &&
      e.clientY <= rect.bottom + 20
    ) {
      handleCardTap(card);
      return;
    }
  }

  // Treat as tap if little to no movement
  if (distanceMoved < 10) {
    handleCardTap(card);
  }
}

function selectColor(color: UnoColor) {
  if (!pendingWildCardId.value) return;
  doPlayCard(pendingWildCardId.value, color);
  pendingWildCardId.value = null;
  showColorPicker.value = false;
}

function doPlayCard(cardId: string, chosenColor?: UnoColor) {
  soundService.play("click");

  if (gameStore.isHost) {
    // Host processes card play directly
    if (!unoGameState.value) return;
    const result = playCard(
      unoGameState.value,
      gameStore.myPlayer!.id,
      cardId,
      chosenColor,
    );
    if (result.success) {
      soundService.play("correct");
      checkUnoAuto();
      broadcastState();
      checkWin();
    }
  } else {
    // Player sends to host
    realtimeService.broadcast("uno_play_card", {
      playerId: gameStore.myPlayer!.id,
      cardId,
      chosenColor,
    });
  }
}

function handleDraw() {
  if (!playerView.value || !isMyTurn.value) return;
  soundService.play("click");

  if (gameStore.isHost) {
    if (!unoGameState.value) return;
    const result = playerDrawCard(unoGameState.value, gameStore.myPlayer!.id);
    if (result) {
      // Track newly drawn cards for animation
      result.drawn.forEach((c) => newlyDrawnCards.value.add(c.id));
      setTimeout(() => newlyDrawnCards.value.clear(), 600);
      broadcastState();
    }
  } else {
    realtimeService.broadcast("uno_draw_card", {
      playerId: gameStore.myPlayer!.id,
    });
  }
}

// === Flying Cards Animation ===
const flyingCards = ref<
  { id: string; startX: number; startY: number; endX: number; endY: number }[]
>([]);

function animateDrawingCards(targetPlayerId: string, count: number) {
  const drawPile = document.getElementById("uno-draw-pile");
  const targetEl =
    document.getElementById(`uno-player-avatar-${targetPlayerId}`) ||
    document.body;

  if (!drawPile) return;

  const dRect = drawPile.getBoundingClientRect();
  const tRect =
    targetEl !== document.body
      ? targetEl.getBoundingClientRect()
      : {
          left: window.innerWidth / 2,
          top: window.innerHeight,
          width: 0,
          height: 0,
        };

  const startX = dRect.left + dRect.width / 2;
  const startY = dRect.top + dRect.height / 2;
  const endX =
    targetPlayerId === playerView.value?.myId
      ? window.innerWidth / 2
      : tRect.left + tRect.width / 2;
  const endY =
    targetPlayerId === playerView.value?.myId
      ? window.innerHeight - 50
      : tRect.top + tRect.height / 2;

  // Animate stagger
  const capCount = Math.min(count, 10); // don't spawn 30 cards visually and crash browser
  for (let i = 0; i < capCount; i++) {
    setTimeout(() => {
      const id = `${Date.now()}-${Math.random()}`;
      flyingCards.value.push({ id, startX, startY, endX, endY });
      soundService.play("click");

      setTimeout(() => {
        flyingCards.value = flyingCards.value.filter((c) => c.id !== id);
      }, 600);
    }, i * 150);
  }
}

function triggerPenaltyFlash(nickname: string | null, amount: number) {
  penaltyFlashAmount.value = amount;
  if (!nickname) {
    penaltyFlashText.value = `YOU GOT HIT! (+${amount})`;
  } else {
    penaltyFlashText.value = `${nickname} GOT HIT! (+${amount})`;
  }
  penaltyFlash.value = true;
  soundService.play("error");
  setTimeout(() => {
    penaltyFlash.value = false;
  }, 3000);
}

function triggerWarningFlash(amount: number) {
  warningFlashText.value = `STACK OR TAKE +${amount}!`;
  warningFlash.value = true;
  soundService.play("error");
  setTimeout(() => {
    warningFlash.value = false;
  }, 2000);
}

function triggerSpecialCardAnimation(
  cardValue: string,
  cardColor: string,
  targetName: string,
) {
  const typeMap: Record<string, typeof specialCardFlash.value> = {
    skip: "skip",
    reverse: "reverse",
    draw2: "draw2",
    wild4: "wild4",
    wild: "wild",
  };
  const animType = typeMap[cardValue];
  if (!animType) return;

  specialCardFlash.value = animType;
  specialCardColor.value = cardColor;
  specialCardTarget.value = targetName;

  const duration =
    animType === "wild4" ? 2500 : animType === "wild" ? 2200 : 2000;
  setTimeout(() => {
    specialCardFlash.value = null;
  }, duration);
}

// Auto-call UNO when any player drops to 1 card
function checkUnoAuto() {
  if (!unoGameState.value) return;
  for (const player of unoGameState.value.players) {
    if (player.hand.length === 1 && !player.calledUno) {
      callUno(unoGameState.value, player.id);
      triggerUnoFlash(player.nickname);
      broadcastState();
    }
  }
}

function triggerUnoFlash(name: string) {
  unoCallPlayerName.value = displayName(name);
  unoCallFlash.value = true;
  soundService.play("powerup");
  setTimeout(() => {
    unoCallFlash.value = false;
  }, 2000);
}

// === State Broadcast/Receive ===
function updatePlayerView(newView: UnoPlayerView) {
  const oldView = playerView.value;
  playerView.value = newView;

  // Check if any player just dropped to 1 card or drew cards
  if (oldView && newView.phase === "playing") {
    for (const p of newView.players) {
      const oldP = oldView.players.find((op: any) => op.id === p.id);
      if (oldP) {
        // UNO flash
        if (oldP.cardCount > 1 && p.cardCount === 1) {
          triggerUnoFlash(p.nickname || p.id);
        }
        // Draw Animation
        if (p.cardCount > oldP.cardCount) {
          const diff = p.cardCount - oldP.cardCount;
          animateDrawingCards(p.id, diff);
        }
      }
    }

      // Detect special card played — compare top discard
      if (
        newView.topDiscard &&
        newView.topDiscard.id !== lastKnownTopDiscardId.value
      ) {
        const card = newView.topDiscard;
        const specialValues = ["skip", "reverse", "draw2", "wild4", "wild"];
        if (specialValues.includes(card.value)) {
          let targetPlayer;
          if (card.value === "skip" || (card.value === "reverse" && newView.players.length === 2)) {
            // Find the player who was skipped
            const currentIndex = newView.players.findIndex(
              (p: any) => p.id === newView.currentPlayerId,
            );
            // We stepped forward by direction, so to step back we subtract direction
            const skippedIndex =
              (currentIndex - newView.direction + newView.players.length) %
              newView.players.length;
            targetPlayer = newView.players[skippedIndex];
          } else {
            // normal target is current player (for draws) or undefined for reverse
            targetPlayer = newView.players.find(
              (p: any) => p.id === newView.currentPlayerId,
            );
          }

          const targetName = targetPlayer
            ? displayName(targetPlayer.nickname)
            : "";
          const cardColor = card.chosenColor || card.color;
          
          // Don't show redundant sublabel for draws; penaltyFlash handles it beautifully
          const sublabelStr = (card.value === "draw2" || card.value === "wild4" || card.value === "reverse" && newView.players.length > 2) ? "" : targetName;
          
          triggerSpecialCardAnimation(card.value, cardColor, sublabelStr);
        }
        lastKnownTopDiscardId.value = newView.topDiscard.id;
      }

    // The old color changed animation flash overlay was entirely removed here in favor of using
    // the specialCardFlash animation which gracefully announces the color directly inside the 
    // wild card animation starburst!

    // Attack Warning & Penalty Flash: If pendingDraw increased
    if (
      newView.pendingDraw > 0 &&
      (oldView.pendingDraw || 0) < newView.pendingDraw
    ) {
      const targetPlayerId = newView.currentPlayerId;
      const targetPlayerInfo = newView.players.find(
        (p: any) => p.id === targetPlayerId,
      );
      const isMe = targetPlayerId === gameStore.myPlayer!.id;

      if (isMe && newView.playableCardIds.length > 0) {
        triggerWarningFlash(newView.pendingDraw);
      } else {
        triggerPenaltyFlash(
          isMe ? null : displayName(targetPlayerInfo?.nickname || "Someone"),
          newView.pendingDraw,
        );
      }
    }
  }

  if (newView.phase === "finished" && !showWinOverlay.value) {
    const winner = newView.players.find((p: any) => p.id === newView.winnerId);
    winnerName.value = winner?.nickname || "Someone";
    showWinOverlay.value = true;
    soundService.play("victory");
    confetti({
      particleCount: 150,
      spread: 90,
      origin: { y: 0.6 },
      colors: ["#8b5cf6", "#ec4899", "#f59e0b", "#10b981"],
    });
    // Sync UNO scores to gameStore for results screen
    for (const unoP of newView.players) {
      const storePlayer = gameStore.players.find((p) => p.id === unoP.id);
      if (storePlayer) {
        storePlayer.score = unoP.score;
      }
    }
  }
  // Update timer
  if (newView.turnTimer) {
    turnTimerRemaining.value = newView.turnTimer;
  }
}

function broadcastState() {
  if (!unoGameState.value || !gameStore.isHost) return;

  // Send per-player views to each player
  for (const player of unoGameState.value.players) {
    const pv = getPlayerView(unoGameState.value, player.id);
    realtimeService.broadcast("uno_game_state", {
      targetPlayerId: player.id,
      playerView: pv,
      hostView: getHostView(unoGameState.value),
    });
  }

  // Update host's own view locally
  if (gameStore.myPlayer) {
    const pv = getPlayerView(unoGameState.value, gameStore.myPlayer.id);
    updatePlayerView(pv);
  }

  // Reset turn timer
  resetTurnTimer();
}

function resetTurnTimer() {
  if (turnTimerInterval.value) {
    clearInterval(turnTimerInterval.value);
    turnTimerInterval.value = null;
  }

  if (!unoGameState.value?.turnTimer) return;

  turnTimerRemaining.value = unoGameState.value.turnTimer;
  turnTimerInterval.value = setInterval(() => {
    turnTimerRemaining.value -= 1;
    if (turnTimerRemaining.value <= 3 && turnTimerRemaining.value > 0) {
      soundService.play("tick");
    }
    if (turnTimerRemaining.value <= 0) {
      clearInterval(turnTimerInterval.value!);
      turnTimerInterval.value = null;
      // Host forces draw on timeout
      if (gameStore.isHost && unoGameState.value) {
        forceDrawOnTimeout(unoGameState.value);
        broadcastState();
        checkWin();
      }
    }
  }, 1000);
}

function checkWin() {
  if (!unoGameState.value) return;
  if (unoGameState.value.phase === "finished" && unoGameState.value.winnerId) {
    const winner = unoGameState.value.players.find(
      (p) => p.id === unoGameState.value!.winnerId,
    );
    winnerName.value = winner?.nickname || "Someone";
    showWinOverlay.value = true;
    soundService.play("victory");
    confetti({
      particleCount: 150,
      spread: 90,
      origin: { y: 0.6 },
      colors: [
        "#8b5cf6",
        "#ec4899",
        "#f59e0b",
        "#10b981",
        "#ff4444",
        "#4488ff",
      ],
    });

    // Sync UNO scores into gameStore so results screen shows the right winner
    syncUnoScoresToGameStore();

    // End the game
    setTimeout(() => {
      gameStore.endGame();
    }, 6000);
  }
}

// Sync UNO engine scores into gameStore.players so the results leaderboard is correct
function syncUnoScoresToGameStore() {
  const source = unoGameState.value?.players || playerView.value?.players;
  if (!source) return;
  for (const unoP of source) {
    const storePlayer = gameStore.players.find((p) => p.id === unoP.id);
    if (storePlayer) {
      storePlayer.score = unoP.score;
    }
  }
}
// === Lifecycle ===

// Handler for app resume — request fresh state from host
function onAppReconnected() {
  if (gameStore.isHost) {
    // Host re-broadcasts full state to all players after reconnect
    if (unoGameState.value) {
      console.log("[UNO] Host reconnected, re-broadcasting state");
      broadcastState();
    }
  } else {
    // Player requests fresh state from host
    console.log("[UNO] Player reconnected, requesting fresh state");
    if (gameStore.myPlayer) {
      realtimeService.broadcast("uno_request_state", {
        playerId: gameStore.myPlayer.id,
      });
    }
  }
}

onMounted(() => {
  // Listen for app resume/reconnection events
  window.addEventListener("app-reconnected", onAppReconnected);

  if (gameStore.isHost) {
    // Host initializes the game
    const playerInfos = gameStore.players
      .filter((p) => p.is_connected)
      .map((p) => ({
        id: p.id,
        nickname: p.nickname,
        avatar_url: p.avatar_url,
      }));

    const timerSetting = gameStore.lastSettings?.timerOverride;
    const turnTimer =
      timerSetting && timerSetting !== "default"
        ? (timerSetting as number)
        : null;

    unoGameState.value = createUnoGame(playerInfos, turnTimer);

    // Broadcast initial state after a short delay for countdown
    setTimeout(() => {
      broadcastState();
    }, 500);

    // Listen for player actions
    realtimeService.on("uno_play_card", (payload) => {
      if (!unoGameState.value) return;
      const result = playCard(
        unoGameState.value,
        payload.playerId,
        payload.cardId,
        payload.chosenColor,
      );
      if (result.success) {
        checkUnoAuto();
        broadcastState();
        checkWin();
      }
    });

    realtimeService.on("uno_draw_card", (payload) => {
      if (!unoGameState.value) return;
      const result = playerDrawCard(unoGameState.value, payload.playerId);
      if (result) {
        broadcastState();
      }
    });

    realtimeService.on("uno_call_uno", (payload) => {
      if (!unoGameState.value) return;
      callUno(unoGameState.value, payload.playerId);
      broadcastState();
    });

    realtimeService.on("uno_catch_uno", (payload) => {
      if (!unoGameState.value) return;
      catchUno(unoGameState.value, payload.catcherId, payload.targetId);
      broadcastState();
    });

    // Host: respond to state requests from reconnecting players
    realtimeService.on("uno_request_state", (payload) => {
      if (!unoGameState.value) return;
      console.log("[UNO] State requested by player:", payload.playerId);
      // Re-broadcast to all so the requesting player gets their view
      broadcastState();
    });
  }

  // All clients listen for state updates
  realtimeService.on("uno_game_state", (payload) => {
    if (!gameStore.myPlayer) return;
    // Only process if this message is for us
    if (payload.targetPlayerId === gameStore.myPlayer.id) {
      if (gameStore.isHost) return; // Host already processed this locally
      updatePlayerView(payload.playerView);
    }
  });
});

onUnmounted(() => {
  if (turnTimerInterval.value) {
    clearInterval(turnTimerInterval.value);
  }
  window.removeEventListener("app-reconnected", onAppReconnected);
});
</script>

<template>
  <div
    class="flex flex-col flex-1 relative overflow-hidden"
    style="z-index: 1; touch-action: none"
  >
    <!-- Flying Cards Animation Overlay -->
    <div
      v-for="fc in flyingCards"
      :key="fc.id"
      class="fixed z-[500] pointer-events-none w-12 h-16 bg-white border-[3px] border-black rounded-lg shadow-xl"
      :style="{
        left: '0px',
        top: '0px',
        '--startX': `${fc.startX - 24}px`,
        '--startY': `${fc.startY - 32}px`,
        '--endX': `${fc.endX - 24}px`,
        '--endY': `${fc.endY - 32}px`,
        animation: `flyCard 0.6s cubic-bezier(0.2, 0.8, 0.2, 1) forwards`,
      }"
    >
      <div
        class="w-full h-full bg-red-500 rounded flex items-center justify-center p-1"
      >
        <div
          class="w-full h-full border border-yellow-400 rounded-sm flex items-center justify-center"
        >
          <div
            class="text-yellow-400 font-black text-sm italic drop-shadow-md"
            style="transform: rotate(-20deg)"
          >
            UNO
          </div>
        </div>
      </div>
    </div>

    <!-- UNO Call Flash Overlay -->
    <Transition name="page">
      <div
        v-if="unoCallFlash"
        class="fixed inset-0 z-[300] flex flex-col items-center justify-center pointer-events-none gap-2"
      >
        <div
          class="text-[5rem] font-black text-red-500 drop-shadow-2xl"
          style="
            text-shadow:
              0 0 40px rgba(255, 0, 0, 0.8),
              0 0 80px rgba(255, 0, 0, 0.4);
            animation: unoCallFlash 1.8s ease-out forwards;
          "
        >
          UNO!
        </div>
        <div
          class="bg-white border-[3px] border-black rounded-full px-6 py-2 shadow-[4px_4px_0_#111827] animate-bounce-in"
        >
          <span
            class="text-black font-black text-lg uppercase tracking-wider"
            >{{ unoCallPlayerName }}</span
          >
        </div>
      </div>
    </Transition>

    <!-- ===== SPECIAL CARD ANIMATIONS ===== -->

    <!-- SKIP Animation -->
    <Transition name="page">
      <div
        v-if="specialCardFlash === 'skip'"
        class="fixed inset-0 z-[380] flex flex-col items-center justify-center pointer-events-none"
      >
        <div class="uno-special-skip-slash uno-special-skip-slash-1"></div>
        <div class="uno-special-skip-slash uno-special-skip-slash-2"></div>
        <div
          class="uno-special-skip-icon"
          :class="`uno-special-bg-${specialCardColor}`"
        >
          <span>⊘</span>
        </div>
        <div
          class="uno-special-label animate-bounce-in"
          style="animation-delay: 0.15s"
        >
          <span
            class="text-white font-black text-3xl uppercase tracking-widest drop-shadow-lg"
            style="text-shadow: 3px 3px 0 #000"
            >SKIP!</span
          >
        </div>
        <div
          v-if="specialCardTarget"
          class="uno-special-sublabel animate-bounce-in"
          style="animation-delay: 0.3s"
        >
          {{ specialCardTarget }}'s turn skipped
        </div>
      </div>
    </Transition>

    <!-- REVERSE Animation -->
    <Transition name="page">
      <div
        v-if="specialCardFlash === 'reverse'"
        class="fixed inset-0 z-[380] flex flex-col items-center justify-center pointer-events-none"
      >
        <!-- Frosted backdrop -->
        <div class="absolute inset-0 bg-black/40 backdrop-blur-sm" style="animation: fadeInFast 0.3s ease-out forwards;"></div>
        <div class="uno-special-reverse-arrows" style="position: relative;">
          <div class="uno-special-reverse-arrow" style="--i: 0"><span class="material-symbols-outlined filled" style="font-size: inherit;">sync</span></div>
          <div class="uno-special-reverse-arrow" style="--i: 1"><span class="material-symbols-outlined filled" style="font-size: inherit;">sync</span></div>
          <div class="uno-special-reverse-arrow" style="--i: 2"><span class="material-symbols-outlined filled" style="font-size: inherit;">sync</span></div>
          <div class="uno-special-reverse-arrow" style="--i: 3"><span class="material-symbols-outlined filled" style="font-size: inherit;">sync</span></div>
        </div>
        <div
          class="uno-special-reverse-icon"
          :class="`uno-special-bg-${specialCardColor}`"
        >
          <span>⟲</span>
        </div>
        <div
          class="uno-special-label animate-bounce-in"
          style="animation-delay: 0.15s; background: rgba(0,0,0,0.8); backdrop-filter: blur(12px); border: 2px solid rgba(255,255,255,0.2); padding: 10px 32px;"
        >
          <span
            class="text-white font-black text-3xl uppercase tracking-widest drop-shadow-lg"
            style="text-shadow: 0 0 20px rgba(255,255,255,0.3), 3px 3px 0 #000"
            >REVERSE!</span
          >
        </div>
      </div>
    </Transition>

    <!-- DRAW TWO Animation -->
    <Transition name="page">
      <div
        v-if="specialCardFlash === 'draw2'"
        class="fixed inset-0 z-[380] flex flex-col items-center justify-center pointer-events-none"
      >
        <div class="uno-special-edge-glow uno-special-edge-glow-red"></div>
        <div
          class="uno-special-falling-card"
          style="--delay: 0s; --x: -30px; --rot: -15deg"
        ></div>
        <div
          class="uno-special-falling-card"
          style="--delay: 0.15s; --x: 30px; --rot: 12deg"
        ></div>
        <div
          v-if="specialCardTarget"
          class="uno-special-sublabel animate-bounce-in"
          style="animation-delay: 0.25s"
        >
          {{ specialCardTarget }} must draw!
        </div>
      </div>
    </Transition>

    <!-- WILD DRAW FOUR Animation -->
    <Transition name="page">
      <div
        v-if="specialCardFlash === 'wild4'"
        class="fixed inset-0 z-[380] flex flex-col items-center justify-center pointer-events-none"
      >
        <div class="uno-special-edge-glow uno-special-edge-glow-rainbow"></div>
        <div
          class="uno-special-falling-card uno-special-falling-card-red"
          style="--delay: 0s; --x: -50px; --rot: -20deg"
        ></div>
        <div
          class="uno-special-falling-card uno-special-falling-card-blue"
          style="--delay: 0.1s; --x: -15px; --rot: 8deg"
        ></div>
        <div
          class="uno-special-falling-card uno-special-falling-card-green"
          style="--delay: 0.2s; --x: 15px; --rot: -10deg"
        ></div>
        <div
          class="uno-special-falling-card uno-special-falling-card-yellow"
          style="--delay: 0.3s; --x: 50px; --rot: 18deg"
        ></div>
        <div
          v-if="specialCardTarget"
          class="uno-special-sublabel animate-bounce-in"
          style="animation-delay: 0.3s"
        >
          {{ specialCardTarget }} must draw!
        </div>
        <div
          v-if="specialCardColor"
          class="animate-bounce-in flex flex-col items-center gap-1"
          style="animation-delay: 0.4s; margin-top: 20px;"
        >
          <span
            class="text-white font-black text-2xl uppercase tracking-widest drop-shadow-md"
            style="text-shadow: 0 4px 10px rgba(0,0,0,0.8), 2px 2px 0 #000"
          >
            Color changed to
          </span>
          <span
            class="font-black text-5xl uppercase tracking-widest drop-shadow-2xl"
            :class="[
              specialCardColor === 'red' ? 'text-red-500' :
              specialCardColor === 'blue' ? 'text-blue-500' :
              specialCardColor === 'green' ? 'text-green-500' :
              specialCardColor === 'yellow' ? 'text-yellow-400' : 'text-white'
            ]"
            style="
              -webkit-text-stroke: 1.5px black;
              text-shadow: 0 8px 25px rgba(0,0,0,0.8), 3px 3px 0 #000;
            "
          >
            {{ specialCardColor }}!
          </span>
        </div>
      </div>
    </Transition>

    <!-- WILD Animation -->
    <Transition name="page">
      <div
        v-if="specialCardFlash === 'wild'"
        class="fixed inset-0 z-[380] flex flex-col items-center justify-center pointer-events-none"
      >
        <div class="uno-special-wild-burst">
          <div class="uno-special-wild-ray" style="--i: 0"></div>
          <div class="uno-special-wild-ray" style="--i: 1"></div>
          <div class="uno-special-wild-ray" style="--i: 2"></div>
          <div class="uno-special-wild-ray" style="--i: 3"></div>
          <div class="uno-special-wild-ray" style="--i: 4"></div>
          <div class="uno-special-wild-ray" style="--i: 5"></div>
          <div class="uno-special-wild-ray" style="--i: 6"></div>
          <div class="uno-special-wild-ray" style="--i: 7"></div>
        </div>
        <div class="uno-special-wild-icon animate-bounce-in">
          <span>★</span>
        </div>
        <div
          v-if="specialCardColor"
          class="animate-bounce-in flex flex-col items-center gap-1"
          style="animation-delay: 0.15s; margin-top: 20px;"
        >
          <span
            class="text-white font-black text-2xl uppercase tracking-widest drop-shadow-md"
            style="text-shadow: 0 4px 10px rgba(0,0,0,0.8), 2px 2px 0 #000"
          >
            Color changed to
          </span>
          <span
            class="font-black text-5xl uppercase tracking-widest drop-shadow-2xl"
            :class="[
              specialCardColor === 'red' ? 'text-red-500' :
              specialCardColor === 'blue' ? 'text-blue-500' :
              specialCardColor === 'green' ? 'text-green-500' :
              specialCardColor === 'yellow' ? 'text-yellow-400' : 'text-white'
            ]"
            style="
              -webkit-text-stroke: 1.5px black;
              text-shadow: 0 8px 25px rgba(0,0,0,0.8), 3px 3px 0 #000;
            "
          >
            {{ specialCardColor }}!
          </span>
        </div>
      </div>
    </Transition>

    <!-- Penalty Flash Overlay -->
    <Transition name="page">
      <div
        v-if="penaltyFlash"
        class="fixed inset-0 z-[400] flex flex-col items-center justify-end pointer-events-none gap-2 pb-[30vh]"
      >

        <div
          class="bg-black border-[3px] border-red-500 rounded-2xl px-6 py-3 shadow-[6px_6px_0_#7f1d1d] animate-bounce-in transform -rotate-2"
          style="animation-delay: 0.1s"
        >
          <span
            class="text-white font-black text-2xl uppercase tracking-widest"
            >{{ penaltyFlashText }}</span
          >
        </div>
      </div>
    </Transition>



    <!-- Warning Flash Overlay -->
    <Transition name="page">
      <div
        v-if="warningFlash"
        class="fixed inset-0 z-[400] flex flex-col items-center justify-end pointer-events-none gap-2 pb-[30vh]"
      >
        <div
          class="bg-yellow-400 border-[4px] border-black rounded-3xl px-8 py-3 shadow-[8px_8px_0_#000] animate-bounce-in transform rotate-2"
        >
          <span
            class="text-black font-black text-2xl uppercase tracking-widest"
            >{{ warningFlashText }}</span
          >
        </div>
      </div>
    </Transition>

    <!-- Leave Confirm Overlay -->
    <Transition name="page">
      <div
        v-if="showLeaveConfirm"
        class="fixed inset-0 z-[600] bg-black/70 backdrop-blur-sm flex items-center justify-center"
        @click.self="showLeaveConfirm = false"
      >
        <div
          class="bg-white border-[4px] border-black rounded-3xl p-6 shadow-[6px_6px_0_#111827] max-w-sm w-[90%] text-center animate-bounce-in relative overflow-hidden"
        >
          <div class="absolute -top-4 -right-4 text-7xl opacity-10 rotate-12">
            🚪
          </div>
          <h3
            class="text-3xl font-black text-black mb-2 uppercase tracking-tighter relative z-10"
          >
            Hold Up!
          </h3>
          <p class="text-black/60 font-bold mb-6 text-sm relative z-10">
            Are you sure you want to completely leave the match?
          </p>
          <div class="flex gap-4 relative z-20">
            <button
              @click="showLeaveConfirm = false"
              class="flex-1 bg-gray-200 border-2 border-black rounded-xl py-3 font-black text-black shadow-[3px_3px_0_#111827] active:translate-y-1 active:shadow-none transition-all"
            >
              STAY
            </button>
            <button
              @click="confirmLeave"
              class="flex-1 bg-red-500 border-2 border-black rounded-xl py-3 font-black text-white shadow-[3px_3px_0_#111827] active:translate-y-1 active:shadow-none transition-all"
            >
              LEAVE
            </button>
          </div>
        </div>
      </div>
    </Transition>

    <!-- Win Overlay -->
    <Transition name="page">
      <div
        v-if="showWinOverlay"
        class="fixed inset-0 z-[250] bg-black/70 backdrop-blur-md flex items-center justify-center"
      >
        <div class="text-center animate-bounce-in">
          <div class="text-6xl mb-4" style="filter: drop-shadow(0 4px 0 black)">
            🏆
          </div>
          <div
            class="bg-white border-[4px] border-black rounded-3xl px-8 py-5 shadow-[6px_6px_0_#111827] transform -rotate-1"
          >
            <h2
              class="text-3xl font-black text-black mb-1 uppercase tracking-tighter"
            >
              {{ winnerName }} Wins!
            </h2>
            <p
              class="text-black/50 font-black text-sm uppercase tracking-widest"
            >
              Game Over
            </p>
          </div>
        </div>
      </div>
    </Transition>

    <!-- Color Picker Modal -->
    <Transition name="page">
      <div
        v-if="showColorPicker"
        class="fixed inset-0 z-[200] bg-black/40 flex items-center justify-center"
        @click.self="showColorPicker = false"
      >
        <div class="flex flex-col items-center gap-4 animate-bounce-in">
          <div
            class="bg-white border-[3px] border-black rounded-2xl px-6 py-2 shadow-[4px_4px_0_#111827]"
          >
            <h3 class="text-black font-black text-lg uppercase tracking-widest">
              Choose Color
            </h3>
          </div>
          <div class="uno-color-picker">
            <button
              class="uno-color-picker-btn red"
              @click="selectColor('red')"
            >
              <span class="text-white text-2xl font-black">🔴</span>
            </button>
            <button
              class="uno-color-picker-btn blue"
              @click="selectColor('blue')"
            >
              <span class="text-white text-2xl font-black">🔵</span>
            </button>
            <button
              class="uno-color-picker-btn green"
              @click="selectColor('green')"
            >
              <span class="text-white text-2xl font-black">🟢</span>
            </button>
            <button
              class="uno-color-picker-btn yellow"
              @click="selectColor('yellow')"
            >
              <span class="text-2xl font-black">🟡</span>
            </button>
          </div>
        </div>
      </div>
    </Transition>

    <!-- Main Game Area -->
    <div
      v-if="playerView"
      class="flex flex-col flex-1 relative"
      style="z-index: 1"
    >
      <!-- Top Bar -->
      <div
        class="px-4 pt-4 pb-2 flex items-center justify-between relative z-10 w-full"
      >
        <!-- Left: Leave & Direction -->
        <div class="flex items-center gap-2">
          <button
            @click="showLeaveConfirm = true"
            class="bg-white border-2 border-black rounded-full h-8 w-8 flex items-center justify-center shadow-[2px_2px_0_#111827] active:translate-y-0.5 active:shadow-[0px_0px_0_#111827] transition-all"
            aria-label="Leave Game"
          >
            <span
              class="material-symbols-outlined font-black text-sm"
              style="margin-left: -2px"
              >arrow_back_ios</span
            >
          </button>
          <span
            v-if="playerView.pendingDraw > 0"
            class="bg-red-500 border-2 border-black shadow-[2px_2px_0_#111827] text-white text-xs font-black px-3 py-1 rounded-full animate-pulse"
          >
            +{{ playerView.pendingDraw }}
          </span>
        </div>

        <!-- Turn Timer -->
        <div
          v-if="playerView.turnTimer && turnTimerRemaining > 0"
          class="bg-white border-[3px] border-black shadow-[4px_4px_0_#111827] rounded-full px-3 py-1 flex items-center gap-1.5"
        >
          <span class="material-symbols-outlined text-black text-sm filled"
            >timer</span
          >
          <span class="text-black font-black text-sm tabular-nums"
            >{{ turnTimerRemaining }}s</span
          >
        </div>
      </div>

      <!-- ===== GAME TABLE (Circular Layout) ===== -->
      <div class="uno-game-table">
        <!-- Spotlight beam from center toward active player -->
        <div
          v-if="activeSpotlightAngle != null"
          class="uno-table-spotlight"
          :style="{ transform: `rotate(${activeSpotlightAngle}deg)` }"
        >
          <div class="uno-table-spotlight-beam"></div>
        </div>

        <!-- Direction Indicating Arrows (Between Players) -->
        <div
          v-for="arrow in directionArrows"
          :key="arrow.id"
          class="uno-table-direction-arrow absolute z-[25]"
          :style="{
            left: arrow.left,
            top: arrow.top,
            transform: `translate(-50%, -50%) rotate(${arrow.rotateDeg}deg)`
          }"
        >
          <span class="material-symbols-outlined font-black" style="font-size: 1.8rem;">
            double_arrow
          </span>
        </div>

        <!-- Positioned opponent slots -->
        <div
          v-for="pos in opponentPositions"
          :key="pos.player.id"
          :id="`uno-player-avatar-${pos.player.id}`"
          class="uno-game-table-player"
          :class="{ active: pos.player.id === playerView.currentPlayerId }"
          :style="{ left: pos.left, top: pos.top }"
        >
          <!-- Arrow indicator for active player -->
          <div
            v-if="pos.player.id === playerView.currentPlayerId"
            class="uno-inline-arrow"
          >
            <span class="material-symbols-outlined filled">arrow_downward</span>
          </div>

          <div
            class="uno-player-avatar-ring"
            :class="
              pos.player.id === playerView.currentPlayerId ? 'active' : 'inactive'
            "
          >
            <!-- Spotlight glow behind active player -->
            <div
              v-if="pos.player.id === playerView.currentPlayerId"
              class="uno-inline-spotlight"
            ></div>
            <div class="uno-player-avatar">
              <img
                v-if="pos.player.avatar_url"
                :src="pos.player.avatar_url"
                :alt="pos.player.nickname"
              />
              <span v-else>{{
                pos.player.nickname.charAt(0).toUpperCase()
              }}</span>
            </div>
          </div>
          <span
            class="uno-player-name-tag"
            :class="{ active: pos.player.id === playerView.currentPlayerId }"
            style="max-width: 100px; font-size: 0.65rem;"
          >
            {{ pos.player.nickname }}
          </span>
          <span
            class="text-black bg-white border border-black rounded-full px-2 text-[10px] font-black shadow-[1px_1px_0_#111827]"
            >{{ pos.player.cardCount }}</span
          >
        </div>

        <!-- Center: Draw + Discard Piles -->
        <div class="uno-game-table-center">
          <!-- Draw Pile -->
          <div
            id="uno-draw-pile"
            class="uno-draw-pile flex flex-col items-center gap-2"
            @click="handleDraw"
            :class="{ 'opacity-50 pointer-events-none': !isMyTurn }"
          >
            <div
              class="uno-card uno-card-back"
              style="cursor: pointer"
              :class="{
                'animate-pulse border-red-500 shadow-[0_0_20px_red]':
                  playerView.pendingDraw > 0,
              }"
            >
              <span class="uno-card-back-label">UNO</span>
            </div>
            <span
              v-if="playerView.pendingDraw > 0"
              class="text-white bg-red-600 border-2 border-black rounded-full px-4 py-1 shadow-[4px_4px_0_#450a0a] font-black uppercase tracking-widest mt-1 animate-bounce-in"
            >
              TAKE +{{ playerView.pendingDraw }}
            </span>
            <span
              v-else
              class="text-black bg-white border-2 border-black rounded-full px-2 py-0.5 shadow-[2px_2px_0_#111827] text-[10px] font-black uppercase tracking-wider mt-2"
            >
              Draw ({{ playerView.drawPileCount }})
            </span>
          </div>

          <!-- Discard Pile -->
          <div
            id="uno-discard-pile"
            class="relative flex flex-col items-center gap-2 transition-all duration-200"
            :class="{
              'scale-110 drop-shadow-[0_0_30px_rgba(255,255,255,0.6)]':
                isDragOverDiscard,
            }"
          >
            <div
              class="uno-discard-glow transition-all"
              :class="[
                `uno-discard-glow-${playerView.currentColor}`,
                isDragOverDiscard ? 'opacity-100 scale-125' : '',
              ]"
            ></div>
            <div
              v-if="playerView.topDiscard"
              class="uno-card relative z-10 pointer-events-none"
              :class="getCardColorClass(playerView.topDiscard)"
              style="transform: none; width: 80px; height: 120px"
            >
              <span class="uno-card-value-sm">{{
                getSmallCardValue(playerView.topDiscard)
              }}</span>
              <span class="uno-card-value" style="font-size: 2.2rem">
                {{ getCardDisplay(playerView.topDiscard).value }}
              </span>
              <span class="uno-card-value-sm-br">{{
                getSmallCardValue(playerView.topDiscard)
              }}</span>
            </div>
          </div>
        </div>
      </div>

      <!-- Turn Indicator -->
      <div class="text-center py-2 relative z-10">
        <span
          v-if="isMyTurn"
          class="inline-flex items-center gap-2 bg-white text-black text-xs font-black px-5 py-2 border-[3px] border-black rounded-full uppercase tracking-widest shadow-[4px_4px_0_#111827] transform -rotate-2 uno-your-turn-glow"
          style="text-shadow: none"
        >
          <span class="material-symbols-outlined filled text-amber-500 text-base uno-turn-arrow-bounce">arrow_upward</span>
          Your Turn!
        </span>
        <span
          v-else
          class="inline-flex items-center gap-2 bg-white/70 text-black border-2 border-black text-xs font-black px-4 py-1 rounded-full shadow-[2px_2px_0_#111827]"
        >
          <span class="material-symbols-outlined text-amber-500 text-sm filled">person</span>
          {{
            playerView.players.find((p) => p.id === playerView!.currentPlayerId)
              ?.nickname
          }}'s turn
        </span>
      </div>

      <!-- Player's Hand (Responsive Center Stack) -->
      <div
        class="px-2 pb-12 pt-2 relative z-10 w-full max-w-[100vw]"
        @touchmove.prevent
      >
        <div class="flex flex-wrap justify-center items-end min-h-[115px] max-w-[600px] mx-auto" style="padding-left: 25px; padding-bottom: 45px;">
          <div
            v-for="(card, index) in playerView?.myHand || []"
            :key="card.id"
            class="uno-card transition-all"
            :class="[
              getCardColorClass(card),
              {
                playable: isPlayable(card) && !showColorPicker,
                'opacity-60 cursor-not-allowed':
                  isMyTurn && !playerView!.playableCardIds.includes(card.id) && !showColorPicker,
                'is-dragging': draggedCard?.id === card.id,
              },
              newlyDrawnCards.has(card.id) ? 'animate-bounce-in' : '',
            ]"
            :style="{
              zIndex: draggedCard?.id === card.id ? 9999 : index,
              marginLeft: '-25px',
              marginBottom: '-45px',
              transform:
                draggedCard?.id === card.id
                  ? `translate(${dragPos.x}px, ${dragPos.y}px) rotate(0deg) scale(1.15)`
                  : 'none',
              touchAction: 'none',
            }"
            @pointerdown="onPointerDown($event, card)"
            @pointermove="onPointerMove"
            @pointerup="onPointerUp"
            @pointercancel="onPointerUp"
            @click="handleCardTap(card)"
          >
            <span class="uno-card-value-sm">{{ getSmallCardValue(card) }}</span>
            <span class="uno-card-value">{{ getCardDisplay(card).value }}</span>
            <span class="uno-card-value-sm-br">{{
              getSmallCardValue(card)
            }}</span>
          </div>
        </div>
      </div>
    </div>

    <!-- Loading State -->
    <div v-else class="flex-1 flex items-center justify-center relative z-10">
      <div class="text-center">
        <div
          class="w-16 h-16 border-[6px] border-black border-t-white rounded-full shadow-[4px_4px_0_#111827] animate-spin mx-auto mb-6"
        ></div>
        <div
          class="bg-white border-[3px] border-black rounded-full px-5 py-2 shadow-[4px_4px_0_#111827] inline-block transform -rotate-2"
        >
          <p class="text-black font-black text-lg uppercase tracking-widest">
            Dealing cards...
          </p>
        </div>
      </div>
    </div>
  </div>
</template>
