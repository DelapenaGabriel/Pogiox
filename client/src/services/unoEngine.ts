// ====================================================
// UNO Game Engine — Full Multiplayer Logic
// Runs on host device only. Broadcasts state to players.
// ====================================================

export type UnoColor = 'red' | 'blue' | 'green' | 'yellow'
export type WildColor = UnoColor | null
export type UnoValue =
  | '0' | '1' | '2' | '3' | '4' | '5' | '6' | '7' | '8' | '9'
  | 'skip' | 'reverse' | 'draw2'
  | 'wild' | 'wild4'

export interface UnoCard {
  id: string
  color: UnoColor | 'wild'
  value: UnoValue
  chosenColor?: UnoColor // Set when a wild card is played
}

export type TurnDirection = 1 | -1 // 1 = clockwise, -1 = counter-clockwise

export interface UnoPlayer {
  id: string
  nickname: string
  avatar_url: string | null
  hand: UnoCard[]
  calledUno: boolean
  score: number
}

export interface UnoGameState {
  players: UnoPlayer[]
  drawPile: UnoCard[]
  discardPile: UnoCard[]
  currentPlayerIndex: number
  direction: TurnDirection
  currentColor: UnoColor
  pendingDraw: number // Accumulated draw count (e.g. Draw Two stacking)
  phase: 'dealing' | 'playing' | 'choosing_color' | 'finished'
  winnerId: string | null
  lastAction: string | null
  turnTimer: number | null // seconds, null = no timer
  mustDraw: boolean // If true, current player must draw before playing
}

// Serialized state for broadcasting to a specific player
export interface UnoPlayerView {
  myHand: UnoCard[]
  myId: string
  players: {
    id: string
    nickname: string
    avatar_url: string | null
    cardCount: number
    calledUno: boolean
    score: number
  }[]
  topDiscard: UnoCard | null
  currentColor: UnoColor
  currentPlayerId: string
  direction: TurnDirection
  pendingDraw: number
  phase: UnoGameState['phase']
  winnerId: string | null
  lastAction: string | null
  drawPileCount: number
  canPlay: boolean
  playableCardIds: string[]
  mustDraw: boolean
  turnTimer: number | null
}

// State for the local host display (shows everything)
export interface UnoHostView {
  players: {
    id: string
    nickname: string
    avatar_url: string | null
    cardCount: number
    calledUno: boolean
    score: number
  }[]
  topDiscard: UnoCard | null
  currentColor: UnoColor
  currentPlayerId: string
  direction: TurnDirection
  pendingDraw: number
  phase: UnoGameState['phase']
  winnerId: string | null
  lastAction: string | null
  drawPileCount: number
  turnTimer: number | null
}

let cardIdCounter = 0

function generateId(): string {
  return `uno_${++cardIdCounter}_${Math.random().toString(36).substring(2, 7)}`
}

/** Create the standard 108-card UNO deck */
export function createDeck(): UnoCard[] {
  const cards: UnoCard[] = []
  const colors: UnoColor[] = ['red', 'blue', 'green', 'yellow']
  const numberValues: UnoValue[] = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9']
  const actionValues: UnoValue[] = ['skip', 'reverse', 'draw2']

  for (const color of colors) {
    // One 0 per color
    cards.push({ id: generateId(), color, value: '0' })
    // Two of each 1-9 per color
    for (let i = 0; i < 2; i++) {
      for (const val of numberValues.slice(1)) {
        cards.push({ id: generateId(), color, value: val })
      }
      // Two of each action per color
      for (const val of actionValues) {
        cards.push({ id: generateId(), color, value: val })
      }
    }
  }

  // 4 Wild and 4 Wild Draw Four
  for (let i = 0; i < 4; i++) {
    cards.push({ id: generateId(), color: 'wild', value: 'wild' })
    cards.push({ id: generateId(), color: 'wild', value: 'wild4' })
  }

  return cards
}

/** Fisher-Yates shuffle */
export function shuffle<T>(arr: T[]): T[] {
  const a = [...arr]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]]
  }
  return a
}

/** Check if a card can be played on the current discard */
export function canPlayCard(card: UnoCard, topDiscard: UnoCard, currentColor: UnoColor, pendingDraw: number): boolean {
  // If there's a pending draw, only Draw Two can stack on Draw Two, or Wild Draw Four on Wild Draw Four
  if (pendingDraw > 0) {
    if (topDiscard.value === 'draw2' && card.value === 'draw2') return true
    if (topDiscard.value === 'wild4' && card.value === 'wild4') return true
    return false
  }

  // Wild cards can always be played
  if (card.color === 'wild') return true

  // Match current color
  if (card.color === currentColor) return true

  // Match value/number of top discard
  if (card.value === topDiscard.value) return true

  return false
}

/** Get all playable card IDs from a hand */
export function getPlayableCards(hand: UnoCard[], topDiscard: UnoCard, currentColor: UnoColor, pendingDraw: number): string[] {
  return hand
    .filter(card => canPlayCard(card, topDiscard, currentColor, pendingDraw))
    .map(card => card.id)
}

/** Create a new UNO game */
export function createUnoGame(
  playerInfos: { id: string; nickname: string; avatar_url: string | null }[],
  turnTimer: number | null = null
): UnoGameState {
  cardIdCounter = 0
  let deck = shuffle(createDeck())

  const players: UnoPlayer[] = playerInfos.map(info => ({
    ...info,
    hand: [],
    calledUno: false,
    score: 0,
  }))

  // Deal 7 cards to each player
  for (let i = 0; i < 7; i++) {
    for (const player of players) {
      const card = deck.pop()
      if (card) player.hand.push(card)
    }
  }

  // Flip first card to discard pile — must be a number card
  let firstCard: UnoCard | undefined
  let attempts = 0
  do {
    firstCard = deck.pop()
    if (firstCard && (firstCard.color === 'wild' || ['skip', 'reverse', 'draw2'].includes(firstCard.value))) {
      // Put it back somewhere in the deck and try again
      deck.unshift(firstCard)
      deck = shuffle(deck)
      firstCard = undefined
    }
    attempts++
  } while (!firstCard && attempts < 200)

  // Fallback — just use whatever card
  if (!firstCard) {
    firstCard = deck.pop()!
  }

  const currentColor: UnoColor = firstCard.color === 'wild' ? 'red' : firstCard.color as UnoColor

  return {
    players,
    drawPile: deck,
    discardPile: [firstCard],
    currentPlayerIndex: 0,
    direction: 1,
    currentColor,
    pendingDraw: 0,
    phase: 'playing',
    winnerId: null,
    lastAction: null,
    turnTimer,
    mustDraw: false,
  }
}

/** Advance to the next player */
export function advanceTurn(state: UnoGameState): void {
  state.currentPlayerIndex =
    (state.currentPlayerIndex + state.direction + state.players.length) % state.players.length
  state.mustDraw = false
}

/** Draw cards from the draw pile. Reshuffles discard if needed. */
export function drawCards(state: UnoGameState, count: number): UnoCard[] {
  const drawn: UnoCard[] = []
  for (let i = 0; i < count; i++) {
    // If draw pile is empty, reshuffle discard (keep top card)
    if (state.drawPile.length === 0) {
      if (state.discardPile.length <= 1) break // No cards left anywhere
      const topCard = state.discardPile.pop()!
      state.drawPile = shuffle(state.discardPile.map(c => {
        // Reset wild cards
        if (c.color === 'wild') {
          return { ...c, chosenColor: undefined }
        }
        return c
      }))
      state.discardPile = [topCard]
    }
    const card = state.drawPile.pop()
    if (card) drawn.push(card)
  }
  return drawn
}

/** Player draws a card (voluntary or forced) */
export function playerDrawCard(state: UnoGameState, playerId: string): { drawn: UnoCard[], actionText: string } | null {
  const playerIndex = state.players.findIndex(p => p.id === playerId)
  if (playerIndex === -1 || playerIndex !== state.currentPlayerIndex) return null
  if (state.phase !== 'playing') return null

  // If there's a pending draw, draw that many
  const drawCount = state.pendingDraw > 0 ? state.pendingDraw : 1
  const drawn = drawCards(state, drawCount)
  state.players[playerIndex].hand.push(...drawn)
  state.players[playerIndex].calledUno = false

  const actionText = state.pendingDraw > 0
    ? `${state.players[playerIndex].nickname} drew ${drawCount} cards!`
    : `${state.players[playerIndex].nickname} drew a card`

  state.pendingDraw = 0
  state.lastAction = actionText

  // If drew voluntarily (not forced), check if they can play the drawn card
  if (drawCount === 1) {
    const topDiscard = state.discardPile[state.discardPile.length - 1]
    if (canPlayCard(drawn[0], topDiscard, state.currentColor, 0)) {
      // They can play it — mark mustDraw so they know they drew already
      state.mustDraw = false
      // Don't advance turn yet — let them decide to play or pass
      return { drawn, actionText }
    }
  }

  // Advance to next player
  advanceTurn(state)
  return { drawn, actionText }
}

/** Player plays a card */
export function playCard(
  state: UnoGameState,
  playerId: string,
  cardId: string,
  chosenColor?: UnoColor
): { success: boolean; actionText: string; needsColorChoice: boolean } {
  const playerIndex = state.players.findIndex(p => p.id === playerId)
  if (playerIndex === -1 || playerIndex !== state.currentPlayerIndex) {
    return { success: false, actionText: 'Not your turn', needsColorChoice: false }
  }
  if (state.phase !== 'playing') {
    return { success: false, actionText: 'Game not in playing phase', needsColorChoice: false }
  }

  const player = state.players[playerIndex]
  const cardIndex = player.hand.findIndex(c => c.id === cardId)
  if (cardIndex === -1) {
    return { success: false, actionText: 'Card not in hand', needsColorChoice: false }
  }

  const card = player.hand[cardIndex]
  const topDiscard = state.discardPile[state.discardPile.length - 1]

  if (!canPlayCard(card, topDiscard, state.currentColor, state.pendingDraw)) {
    return { success: false, actionText: 'Cannot play this card', needsColorChoice: false }
  }

  // Wild card needs color choice
  if (card.color === 'wild' && !chosenColor) {
    return { success: false, actionText: 'Choose a color', needsColorChoice: true }
  }

  // Remove card from hand
  player.hand.splice(cardIndex, 1)

  // Set chosen color for wild cards
  if (card.color === 'wild') {
    card.chosenColor = chosenColor
    state.currentColor = chosenColor!
  } else {
    state.currentColor = card.color as UnoColor
  }

  // Add to discard pile
  state.discardPile.push(card)

  // Build action text
  const colorNames: Record<string, string> = { red: 'Red', blue: 'Blue', green: 'Green', yellow: 'Yellow', wild: 'Wild' }
  const valueNames: Record<string, string> = {
    skip: 'Skip', reverse: 'Reverse', draw2: 'Draw Two',
    wild: 'Wild', wild4: 'Wild Draw Four',
    '0': '0', '1': '1', '2': '2', '3': '3', '4': '4',
    '5': '5', '6': '6', '7': '7', '8': '8', '9': '9',
  }

  let actionText = `${player.nickname} played ${colorNames[card.color]} ${valueNames[card.value]}`
  if (card.color === 'wild' && chosenColor) {
    actionText += ` → ${colorNames[chosenColor]}`
  }

  // Apply card effects
  switch (card.value) {
    case 'skip':
      advanceTurn(state) // Skip next player
      actionText += ' — Skip!'
      break
    case 'reverse':
      if (state.players.length === 2) {
        // In 2-player, reverse acts as skip
        advanceTurn(state)
        actionText += ' — Reverse!'
      } else {
        state.direction = (state.direction * -1) as TurnDirection
        actionText += ' — Reverse!'
      }
      break
    case 'draw2':
      state.pendingDraw += 2
      actionText += ' — Draw Two!'
      break
    case 'wild4':
      state.pendingDraw += 4
      actionText += ' — Draw Four!'
      break
  }

  state.lastAction = actionText

  // Check win
  if (player.hand.length === 0) {
    state.phase = 'finished'
    state.winnerId = player.id
    // Calculate score — winner gets sum of all other players' remaining cards
    let winScore = 0
    for (const p of state.players) {
      if (p.id === player.id) continue
      for (const c of p.hand) {
        if (c.value === 'wild' || c.value === 'wild4') winScore += 50
        else if (['skip', 'reverse', 'draw2'].includes(c.value)) winScore += 20
        else winScore += parseInt(c.value) || 0
      }
    }
    player.score += winScore
    state.lastAction = `🎉 ${player.nickname} wins! (+${winScore} pts)`
    return { success: true, actionText: state.lastAction, needsColorChoice: false }
  }

  // UNO check — if player now has 1 card and hasn't called UNO
  // (The calling must happen before or at the time of playing — we'll handle this via a separate action)

  // Advance turn
  advanceTurn(state)

  return { success: true, actionText, needsColorChoice: false }
}

/** Player calls UNO */
export function callUno(state: UnoGameState, playerId: string): string {
  const player = state.players.find(p => p.id === playerId)
  if (!player) return ''
  player.calledUno = true
  const actionText = `🔴 ${player.nickname} called UNO!`
  state.lastAction = actionText
  return actionText
}

/** Catch a player who forgot to call UNO — they draw 2 penalty cards */
export function catchUno(state: UnoGameState, catcherId: string, targetId: string): string | null {
  const target = state.players.find(p => p.id === targetId)
  const catcher = state.players.find(p => p.id === catcherId)
  if (!target || !catcher) return null
  if (target.hand.length !== 1 || target.calledUno) return null

  // Penalty: draw 2
  const drawn = drawCards(state, 2)
  target.hand.push(...drawn)
  target.calledUno = false

  const actionText = `⚠️ ${catcher.nickname} caught ${target.nickname}! +2 penalty cards`
  state.lastAction = actionText
  return actionText
}

/** Force draw for current player when turn times out */
export function forceDrawOnTimeout(state: UnoGameState): string {
  const player = state.players[state.currentPlayerIndex]
  const drawCount = state.pendingDraw > 0 ? state.pendingDraw : 1
  const drawn = drawCards(state, drawCount)
  player.hand.push(...drawn)
  player.calledUno = false
  state.pendingDraw = 0
  const actionText = `⏰ ${player.nickname} timed out — drew ${drawCount} card${drawCount > 1 ? 's' : ''}`
  state.lastAction = actionText
  advanceTurn(state)
  return actionText
}

/** Generate the sanitized view for a specific player */
export function getPlayerView(state: UnoGameState, playerId: string): UnoPlayerView {
  const player = state.players.find(p => p.id === playerId)
  const topDiscard = state.discardPile[state.discardPile.length - 1] || null
  const currentPlayer = state.players[state.currentPlayerIndex]
  const isMyTurn = currentPlayer?.id === playerId

  let playableCardIds: string[] = []
  if (isMyTurn && player && topDiscard && state.phase === 'playing') {
    playableCardIds = getPlayableCards(player.hand, topDiscard, state.currentColor, state.pendingDraw)
  }

  return {
    myHand: player ? [...player.hand] : [],
    myId: playerId,
    players: state.players.map(p => ({
      id: p.id,
      nickname: p.nickname,
      avatar_url: p.avatar_url,
      cardCount: p.hand.length,
      calledUno: p.calledUno,
      score: p.score,
    })),
    topDiscard: topDiscard ? { ...topDiscard } : null,
    currentColor: state.currentColor,
    currentPlayerId: currentPlayer?.id || '',
    direction: state.direction,
    pendingDraw: state.pendingDraw,
    phase: state.phase,
    winnerId: state.winnerId,
    lastAction: state.lastAction,
    drawPileCount: state.drawPile.length,
    canPlay: isMyTurn && playableCardIds.length > 0,
    playableCardIds,
    mustDraw: isMyTurn && playableCardIds.length === 0 && state.pendingDraw === 0,
    turnTimer: state.turnTimer,
  }
}

/** Generate the host display view (no hands, just counts) */
export function getHostView(state: UnoGameState): UnoHostView {
  const topDiscard = state.discardPile[state.discardPile.length - 1] || null
  const currentPlayer = state.players[state.currentPlayerIndex]

  return {
    players: state.players.map(p => ({
      id: p.id,
      nickname: p.nickname,
      avatar_url: p.avatar_url,
      cardCount: p.hand.length,
      calledUno: p.calledUno,
      score: p.score,
    })),
    topDiscard: topDiscard ? { ...topDiscard } : null,
    currentColor: state.currentColor,
    currentPlayerId: currentPlayer?.id || '',
    direction: state.direction,
    pendingDraw: state.pendingDraw,
    phase: state.phase,
    winnerId: state.winnerId,
    lastAction: state.lastAction,
    drawPileCount: state.drawPile.length,
    turnTimer: state.turnTimer,
  }
}
