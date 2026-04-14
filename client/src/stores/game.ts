import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { supabase } from '../services/supabase'
import { realtimeService } from '../services/realtime'
import { soundService } from '../services/sounds'
import { useAuthStore } from './auth'
import { calculateWCSScore, calculateVictimScore, type WheelModifier } from '../services/scoring'

export interface Question {
  id: string
  question_text: string
  question_type: string
  image_url: string | null
  time_limit: number
  points: number
  category: string | null
  sort_order: number
  answers: Answer[]
  eliminated_fifty_fifty?: string[]
}

export interface Answer {
  id: string
  answer_text: string
  is_correct: boolean
  sort_order: number
}

export interface Scenario {
  id: string
  quiz_pack_id?: string
  description: string
  options: ScenarioOption[]
}

export interface ScenarioOption {
  id: string
  scenario_id?: string
  item_name: string
  correct_rank: number
}

export interface Player {
  id: string
  game_session_id: string
  user_id: string
  nickname: string
  avatar_url: string | null
  score: number
  streak: number
  power_ups: {
    fifty_fifty: number
    double_points: number
    freeze_timer: number
  }
  is_connected: boolean
}

export interface GameSession {
  id: string
  room_code: string
  host_id: string
  quiz_pack_id: string
  status: 'lobby' | 'playing' | 'between_rounds' | 'finished'
  current_question_index: number
  max_players: number
  chaos_mode: boolean
}

export type GamePhase =
  | 'idle'
  | 'lobby'
  | 'countdown'
  | 'playing'
  | 'question_active'
  | 'question_results'
  | 'between_rounds'
  | 'game_over'
  | 'results'
  // WCS-specific phases
  | 'victim_selection'
  | 'wheel_spinning'
  | 'chip_reveal'

export type ChaosEffect =
  | 'mirror_mode'
  | 'speed_round'
  | 'mystery_points'
  | 'equal_footing'
  | null

export type HostMode = 'local' | 'online'

export interface GameSettings {
  quizPackId?: string
  chaosMode: boolean
  questionCount: number | 'all'
  timerOverride: number | 'default'
  hostMode: HostMode
  gameMode: 'trivia_blitz' | 'worst_case_scenario' | 'uno'
}

export const useGameStore = defineStore('game', () => {
  // Core state
  const session = ref<GameSession | null>(null)
  const players = ref<Player[]>([])
  const questions = ref<Question[]>([])
  const scenarios = ref<Scenario[]>([])
  const currentQuestionIndex = ref(0)
  const totalQuestions = ref(0)
  const phase = ref<GamePhase>('idle')
  const isHost = ref(false)
  const hostMode = ref<HostMode>('online')
  const gameMode = ref<'trivia_blitz' | 'worst_case_scenario' | 'uno' | null>(null)
  const lastSettings = ref<GameSettings | null>(null)

  // Timer
  const timeRemaining = ref(0)
  const totalTime = ref(20)
  const timerInterval = ref<ReturnType<typeof setInterval> | null>(null)

  // Player state
  const myPlayer = ref<Player | null>(null)
  const selectedAnswer = ref<string | null>(null)
  const hasAnswered = ref(false)
  const lastAnswerCorrect = ref<boolean | null>(null)
  const pointsEarned = ref(0)
  const doublePointsActive = ref(false)
  const freezeTimerUsed = ref(false)

  // Chaos mode
  const chaosEffect = ref<ChaosEffect>(null)

  // Reactions
  const reactions = ref<{ id: string; emoji: string; playerId: string }[]>([])

  // Leaderboard
  const leaderboard = ref<Player[]>([])

  // Power-up notifications (shown to all players)
  const powerUpNotifications = ref<{ id: string; nickname: string; powerUp: string; emoji: string }[]>([])

  // Answer selection counts (answerId -> count)
  const answerCounts = ref<Record<string, number>>({})

  // === Worst-Case Scenario State ===
  const victimId = ref<string | null>(null)
  const wheelModifier = ref<WheelModifier>('standard')
  const victimRanking = ref<string[]>([])
  const roundIndex = ref(0)
  const lockedInPlayers = ref<Set<string>>(new Set())
  const chipRevealIndex = ref(-1)
  const guesserSubmissions = ref<Map<string, string[]>>(new Map())

  // Computed
  const currentQuestion = computed(() => {
    if (currentQuestionIndex.value < questions.value.length) {
      return questions.value[currentQuestionIndex.value]
    }
    return null
  })

  const currentScenario = computed(() => {
    if (currentQuestionIndex.value < scenarios.value.length) {
      return scenarios.value[currentQuestionIndex.value]
    }
    return null
  })

  const questionProgress = computed(() => {
    if (questions.value.length === 0) return 0
    return (currentQuestionIndex.value + 1) / questions.value.length
  })

  const timerPercentage = computed(() => {
    if (totalTime.value === 0) return 100
    return (timeRemaining.value / totalTime.value) * 100
  })

  const sortedPlayers = computed(() => {
    return [...players.value].sort((a, b) => b.score - a.score)
  })

  // === HOST ACTIONS ===

  async function createGame(settings: GameSettings) {
    const { quizPackId, chaosMode, questionCount, timerOverride, hostMode: mode } = settings
    const authStore = useAuthStore()
    if (!authStore.user) throw new Error('Not authenticated')

    hostMode.value = mode
    gameMode.value = settings.gameMode
    lastSettings.value = settings

    // Generate room code
    const { data: codeData } = await supabase.rpc('generate_room_code')
    const roomCode = codeData || generateLocalCode()

    // Create session (we might need to add game_mode to DB later, mapping it to quiz_pack_id for now if no DB column exists)
    const { data: sessionData, error } = await supabase
      .from('game_sessions')
      .insert({
        room_code: roomCode,
        host_id: authStore.user.id,
        quiz_pack_id: quizPackId || null, // We use this for scenario lists too if needed
        chaos_mode: chaosMode,
        status: 'lobby',
        // game_mode: settings.gameMode // Ideally we add this to the DB, but since the schema might not have it, we store it in local state.
      })
      .select()
      .single()

    if (error) throw error

    session.value = sessionData as GameSession
    isHost.value = true
    phase.value = 'lobby'

    // Load data based on game mode
    if (settings.gameMode === 'uno') {
      // UNO manages its own game state inside UnoGame/UnoHostDisplay components
      // No quiz or scenario data to load
    } else if (settings.gameMode === 'worst_case_scenario') {
      await loadScenarios(quizPackId || '', questionCount)
    } else {
      await loadQuestions(quizPackId || '', questionCount, timerOverride)
    }

    // In online mode, the host also joins as a player
    if (mode === 'online') {
      const nickname = authStore.profile?.username || 'Host'
      const { data: playerData, error: playerError } = await supabase
        .from('players')
        .insert({
          game_session_id: sessionData.id,
          user_id: authStore.user.id,
          nickname,
          avatar_url: authStore.profile?.avatar_url,
        })
        .select()
        .single()

      if (!playerError && playerData) {
        myPlayer.value = playerData as Player
      }
    }

    // Join realtime channel
    await realtimeService.joinRoom(roomCode, authStore.user.id, {
      nickname: authStore.profile?.username || 'Host',
      avatar_url: authStore.profile?.avatar_url,
      isHost: true,
      playerId: myPlayer.value?.id,
    })

    setupRealtimeListeners()
    soundService.play('gamestart')

    return roomCode
  }

  async function startGame() {
    if (!isHost.value || !session.value) return

    // Update session status
    await supabase
      .from('game_sessions')
      .update({ status: 'playing', started_at: new Date().toISOString() })
      .eq('id', session.value.id)

    session.value!.status = 'playing'
    phase.value = 'countdown'

    const totalCount = gameMode.value === 'worst_case_scenario'
      ? scenarios.value.length
      : questions.value.length

    // Broadcast game start
    await realtimeService.broadcast('game_start', {
      questionCount: totalCount,
      gameMode: gameMode.value,
    })

    soundService.play('gamestart')

    // Wait for countdown then start
    setTimeout(() => {
        if (gameMode.value === 'uno') {
          phase.value = 'playing'
        } else if (gameMode.value === 'worst_case_scenario') {
          roundIndex.value = 0
          startWCSRound(0)
        } else {
          sendQuestion(0)
        }
    }, 4000)
  }

  async function restartGame() {
    if (!isHost.value || !session.value) return

    // reset player scores in DB
    const defaultPowerUps = { fifty_fifty: 1, double_points: 1, freeze_timer: 1 }
    await supabase
      .from('players')
      .update({ score: 0, streak: 0, power_ups: defaultPowerUps })
      .eq('game_session_id', session.value.id)

    // Reset session back to lobby
    await supabase
      .from('game_sessions')
      .update({ status: 'lobby', current_question_index: 0 })
      .eq('id', session.value.id)

    session.value.status = 'lobby'
    session.value.current_question_index = 0
    phase.value = 'lobby'
    currentQuestionIndex.value = 0
    leaderboard.value = []
    hasAnswered.value = false
    selectedAnswer.value = null
    lastAnswerCorrect.value = null
    // Reset WCS-specific state
    victimId.value = null
    wheelModifier.value = 'standard'
    victimRanking.value = []
    roundIndex.value = 0
    lockedInPlayers.value.clear()
    chipRevealIndex.value = -1
    guesserSubmissions.value.clear()

    // Load fresh data
    const qCount = lastSettings.value ? lastSettings.value.questionCount : (totalQuestions.value === questions.value.length ? 'all' : questions.value.length)
    const tOverride = lastSettings.value ? lastSettings.value.timerOverride : 'default'
    if (gameMode.value === 'uno') {
      // Uno has no questions or scenarios to load
    } else if (gameMode.value === 'worst_case_scenario') {
      await loadScenarios(session.value.quiz_pack_id, qCount)
    } else {
      await loadQuestions(session.value.quiz_pack_id, qCount, tOverride)
    }

    // Broadcast restart so players go back to lobby
    await realtimeService.broadcast('game_restart', {})

    // Load players to refresh local stat
    await loadPlayers()
  }

  async function sendQuestion(index: number) {
    if (!isHost.value || !session.value) return

    currentQuestionIndex.value = index
    
    if (gameMode.value === 'worst_case_scenario') {
      const scenario = scenarios.value[index]
      if (!scenario) {
        endGame()
        return
      }

      const timeLimit = lastSettings.value?.timerOverride && lastSettings.value.timerOverride !== 'default' 
        ? lastSettings.value.timerOverride 
        : 60 // Give 60 seconds by default for rankings

      // Broadcast scenario start
      await realtimeService.broadcast('question_start', {
        questionIndex: index,
        scenario: {
          id: scenario.id,
          description: scenario.description,
          options: scenario.options.map((opt) => ({
             id: opt.id,
             item_name: opt.item_name,
             // Exclude correct_rank to prevent cheating
             correct_rank: 0 
          }))
        },
        timeLimit,
        totalQuestions: scenarios.value.length
      })

      // Reset local flags
      hasAnswered.value = false
      selectedAnswer.value = null
      lastAnswerCorrect.value = null
      pointsEarned.value = 0
      doublePointsActive.value = false
      freezeTimerUsed.value = false
      answerCounts.value = {}

      phase.value = 'question_active'
      timeRemaining.value = timeLimit
      totalTime.value = timeLimit
      startTimer()
      return
    }

    // Trivia Blitz fallback
    const question = questions.value[index]
    if (!question) {
      endGame()
      return
    }

    // Determine chaos effect
    let effect: ChaosEffect = null
    if (session.value.chaos_mode && Math.random() > 0.5) {
      const effects: ChaosEffect[] = ['mirror_mode', 'speed_round', 'mystery_points', 'equal_footing']
      effect = effects[Math.floor(Math.random() * effects.length)]
    }

    const timeLimit = effect === 'speed_round' ? Math.floor(question.time_limit / 2) : question.time_limit

    // Broadcast question (without sending is_correct to prevent cheating)
    await realtimeService.broadcast('question_start', {
      questionIndex: index,
      question: {
        id: question.id,
        question_text: question.question_text,
        question_type: question.question_type,
        image_url: question.image_url,
        time_limit: timeLimit,
        points: question.points,
        category: question.category,
        eliminated_fifty_fifty: question.eliminated_fifty_fifty,
        answers: question.answers.map(a => ({
          id: a.id,
          answer_text: a.answer_text,
          sort_order: a.sort_order,
        })),
      },
      chaosEffect: effect,
      totalQuestions: questions.value.length,
    })

    if (effect) {
      await realtimeService.broadcast('chaos_effect', { effect })
    }

    phase.value = 'question_active'
    totalTime.value = timeLimit
    timeRemaining.value = timeLimit
    chaosEffect.value = effect

    // Reset answer counts for the new question
    answerCounts.value = {}

    // Reset player state for online host (broadcasts don't echo back to sender)
    if (hostMode.value === 'online') {
      hasAnswered.value = false
      selectedAnswer.value = null
      lastAnswerCorrect.value = null
      doublePointsActive.value = false
      freezeTimerUsed.value = false
    }

    startTimer()
  }

  async function endQuestion() {
    stopTimer()
    
    if (gameMode.value === 'worst_case_scenario') {
      endWCSRound()
      return
    }

    const question = currentQuestion.value
    if (!question) return
    const correctAnswer = question.answers.find(a => a.is_correct)

    // Broadcast correct answer, scores, and answer counts
    await realtimeService.broadcast('question_end', {
      correctAnswerId: correctAnswer?.id,
      answerCounts: { ...answerCounts.value },
      leaderboard: sortedPlayers.value.map(p => ({
        id: p.id,
        nickname: p.nickname,
        avatar_url: p.avatar_url,
        score: p.score,
        streak: p.streak,
      })),
    })

    phase.value = 'question_results'

    // For online host: evaluate own answer (broadcasts don't echo back to sender,
    // so the question_end listener never fires for the host)
    if (hostMode.value === 'online' && selectedAnswer.value) {
      const wasCorrect = selectedAnswer.value === correctAnswer?.id
      lastAnswerCorrect.value = wasCorrect
      if (wasCorrect) {
        soundService.play('correct')
      } else {
        soundService.play('incorrect')
      }
    }

    // Update leaderboard for local display
    leaderboard.value = sortedPlayers.value.map(p => ({
      id: p.id,
      nickname: p.nickname,
      avatar_url: p.avatar_url,
      score: p.score,
      streak: p.streak,
      power_ups: p.power_ups,
      user_id: p.user_id,
      game_session_id: p.game_session_id,
      is_connected: p.is_connected,
    })) as Player[]

    // Move to leaderboard after initial delay (shortened from 4s to 2.5s)
    setTimeout(async () => {
      await realtimeService.broadcast('show_leaderboard', {
        leaderboard: sortedPlayers.value.map(p => ({
          id: p.id,
          nickname: p.nickname,
          avatar_url: p.avatar_url,
          score: p.score,
          streak: p.streak,
        }))
      })
      phase.value = 'between_rounds'
      
      // Then move to next question (shortened from 6s to 4s)
      setTimeout(() => {
        const nextIndex = currentQuestionIndex.value + 1
        if (nextIndex < questions.value.length) {
          sendQuestion(nextIndex)
        } else {
          endGame()
        }
      }, 4000)
    }, 2500)
  }

  async function endGame() {
    if (!session.value) return

    phase.value = 'game_over'

    try {
      // Update session
      await supabase
        .from('game_sessions')
        .update({ status: 'finished', ended_at: new Date().toISOString() })
        .eq('id', session.value.id)
    } catch (err) {
      console.error('Failed to update session:', err)
    }

    const winner = sortedPlayers.value[0]

    try {
      await realtimeService.broadcast('game_over', {
        finalLeaderboard: sortedPlayers.value.map(p => ({
          id: p.id,
          nickname: p.nickname,
          avatar_url: p.avatar_url,
          score: p.score,
          streak: p.streak,
          user_id: p.user_id,
        })),
        winnerId: winner?.id,
      })
    } catch (err) {
      console.error('Failed to broadcast game_over:', err)
    }

    soundService.play('victory')
    phase.value = 'results'
  }

  // === PLAYER ACTIONS ===

  async function joinGame(roomCode: string) {
    const authStore = useAuthStore()
    if (!authStore.user) throw new Error('Not authenticated')

    // Find session
    const { data: sessionData, error: sessionError } = await supabase
      .from('game_sessions')
      .select('*')
      .eq('room_code', roomCode.toUpperCase())
      .eq('status', 'lobby')
      .single()

    if (sessionError || !sessionData) throw new Error('Game not found or already started')

    session.value = sessionData as GameSession
    isHost.value = false

    const nickname = authStore.profile?.username || `Player${Math.floor(Math.random() * 999)}`

    // Check if this user already has a player record in this session (rejoin scenario)
    const { data: existingPlayer } = await supabase
      .from('players')
      .select('*')
      .eq('game_session_id', sessionData.id)
      .eq('user_id', authStore.user.id)
      .maybeSingle()

    let playerData: any

    if (existingPlayer) {
      // Rejoin: reactivate existing player record
      const { data: updated, error: updateError } = await supabase
        .from('players')
        .update({
          is_connected: true,
          nickname,
          avatar_url: authStore.profile?.avatar_url,
        })
        .eq('id', existingPlayer.id)
        .select()
        .single()

      if (updateError) throw updateError
      playerData = updated
    } else {
      // New join: create player record
      const { data: inserted, error: insertError } = await supabase
        .from('players')
        .insert({
          game_session_id: sessionData.id,
          user_id: authStore.user.id,
          nickname,
          avatar_url: authStore.profile?.avatar_url,
          is_connected: true,
        })
        .select()
        .single()

      if (insertError) throw insertError
      playerData = inserted
    }

    myPlayer.value = playerData as Player

    // Join realtime
    await realtimeService.joinRoom(roomCode, authStore.user.id, {
      nickname,
      avatar_url: authStore.profile?.avatar_url,
      playerId: playerData.id,
    })

    setupRealtimeListeners()
    phase.value = 'lobby'
    soundService.play('join')
  }

  async function submitAnswer(answerId: string, timeTakenMs: number) {
    if (hasAnswered.value || !myPlayer.value || !currentQuestion.value) return

    hasAnswered.value = true
    selectedAnswer.value = answerId
    soundService.play('click')

    // Send to host via broadcast
    await realtimeService.broadcast('answer_submit', {
      playerId: myPlayer.value.id,
      answerId,
      timeTakenMs,
      doublePoints: doublePointsActive.value,
    })

    // If online host, process own answer directly (broadcasts don't echo back)
    if (isHost.value && hostMode.value === 'online') {
      handleAnswerSubmission({
        playerId: myPlayer.value.id,
        answerId,
        timeTakenMs,
        doublePoints: doublePointsActive.value,
      })
    }
  }

  async function usePowerUp(powerUp: 'fifty_fifty' | 'double_points' | 'freeze_timer') {
    if (!myPlayer.value) return
    const powerUps = myPlayer.value.power_ups
    if (powerUps[powerUp] <= 0) return

    // Decrement locally
    powerUps[powerUp]--

    soundService.play('powerup')

    if (powerUp === 'double_points') {
      doublePointsActive.value = true
    }

    if (powerUp === 'freeze_timer') {
      freezeTimerUsed.value = true
      timeRemaining.value = Math.min(timeRemaining.value + 5, totalTime.value)
    }

    // Broadcast power-up use
    await realtimeService.broadcast('power_up_use', {
      playerId: myPlayer.value.id,
      powerUp,
    })

    // Also add local notification (broadcasts don't echo back to sender)
    const emojiMap: Record<string, string> = {
      fifty_fifty: '🎯',
      double_points: '⚡',
      freeze_timer: '❄️',
    }
    const labelMap: Record<string, string> = {
      fifty_fifty: '50:50',
      double_points: '2× Points',
      freeze_timer: '+5 Sec',
    }
    const notification = {
      id: `${Date.now()}-${Math.random()}`,
      nickname: myPlayer.value.nickname,
      powerUp: labelMap[powerUp] || powerUp,
      emoji: emojiMap[powerUp] || '✨',
    }
    powerUpNotifications.value.push(notification)
    setTimeout(() => {
      powerUpNotifications.value = powerUpNotifications.value.filter(n => n.id !== notification.id)
    }, 3000)

    // Update in database
    await supabase
      .from('players')
      .update({ power_ups: powerUps })
      .eq('id', myPlayer.value.id)
  }

  async function sendReaction(emoji: string) {
    if (!myPlayer.value) return
    await realtimeService.broadcast('reaction', {
      playerId: myPlayer.value.id,
      emoji,
      nickname: myPlayer.value.nickname,
    })
  }

  // === INTERNAL ===

  async function loadQuestions(quizPackId: string, questionCount: number | 'all' = 'all', timerOverride: number | 'default' = 'default') {
    // First get total count available for this pack
    const { count: totalAvailable } = await supabase
      .from('questions')
      .select('id', { count: 'exact', head: true })
      .eq('quiz_pack_id', quizPackId)


    // Use a large random offset + limit approach to get truly random questions
    // We fetch more than needed and then shuffle + slice for better randomness
    const fetchLimit = questionCount === 'all' ? (totalAvailable || 1000) : Math.min((questionCount as number) * 3, totalAvailable || 1000)

    // Generate a random seed offset to vary which questions we get from the DB
    const randomOffset = totalAvailable && totalAvailable > fetchLimit
      ? Math.floor(Math.random() * (totalAvailable - fetchLimit))
      : 0

    const { data, error } = await supabase
      .from('questions')
      .select('*, answers(*)')
      .eq('quiz_pack_id', quizPackId)
      .range(randomOffset, randomOffset + fetchLimit - 1)

    if (!error && data) {
      let loadedQuestions = data.map(q => {
        const shuffledAnswers = [...q.answers];
        for (let i = shuffledAnswers.length - 1; i > 0; i--) {
          const j = Math.floor(Math.random() * (i + 1));
          [shuffledAnswers[i], shuffledAnswers[j]] = [shuffledAnswers[j], shuffledAnswers[i]];
        }

        const qt: Partial<Question> = {
          ...q,
          answers: shuffledAnswers,
        }
        if (timerOverride !== 'default') {
          qt.time_limit = timerOverride as number
        }

        // Precompute fifty-fifty eliminations to prevent cheating clients or missing is_correct data mapping
        const wrongAnswers = shuffledAnswers.filter((a: any) => !a.is_correct)
        const shuffledWrong = [...wrongAnswers]
        for (let i = shuffledWrong.length - 1; i > 0; i--) {
          const j = Math.floor(Math.random() * (i + 1));
          [shuffledWrong[i], shuffledWrong[j]] = [shuffledWrong[j], shuffledWrong[i]];
        }
        qt.eliminated_fifty_fifty = shuffledWrong.slice(0, 2).map((a: any) => a.id)

        return qt as Question
      }) as Question[]

      // Fisher-Yates shuffle with crypto-quality randomness for better distribution
      for (let i = loadedQuestions.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        [loadedQuestions[i], loadedQuestions[j]] = [loadedQuestions[j], loadedQuestions[i]];
      }

      // Slice to requested count
      if (questionCount !== 'all') {
        loadedQuestions = loadedQuestions.slice(0, questionCount as number)
      }

      questions.value = loadedQuestions
      totalQuestions.value = loadedQuestions.length
    }
  }

  async function loadScenarios(_quizPackId: string, scenarioCount: number | 'all' = 'all') {
    // Generate a list of scenarios just like we do for questions
    const { count: totalAvailable } = await supabase
      .from('scenarios')
      .select('id', { count: 'exact', head: true })
      // Notice: we could filter by quizPackId if scenarios are pack-specific, or we can fetch all. The schema has quiz_pack_id. We'll filter if provided later, for now we can just fetch all scenarios.
      // .eq('quiz_pack_id', quizPackId)
    
    const fetchLimit = scenarioCount === 'all' ? (totalAvailable || 1000) : Math.min((scenarioCount as number) * 3, totalAvailable || 1000)
    
    const randomOffset = totalAvailable && totalAvailable > fetchLimit
      ? Math.floor(Math.random() * (totalAvailable - fetchLimit))
      : 0
    
    const { data, error } = await supabase
      .from('scenarios')
      .select('*, scenario_options(*)')
      // .eq('quiz_pack_id', quizPackId) // Un-comment if you use pack matching for scenarios
      .range(randomOffset, randomOffset + fetchLimit - 1)
      
    if (!error && data) {
      let loadedScenarios = data.map(s => {
        // Shuffle the initial options order so it's a game
        const shuffledOptions = [...s.scenario_options];
        for (let i = shuffledOptions.length - 1; i > 0; i--) {
          const j = Math.floor(Math.random() * (i + 1));
          [shuffledOptions[i], shuffledOptions[j]] = [shuffledOptions[j], shuffledOptions[i]];
        }
        return {
          ...s,
          options: shuffledOptions
        }
      }) as Scenario[]
      
      // Shuffle the scenarios themselves
      for (let i = loadedScenarios.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        [loadedScenarios[i], loadedScenarios[j]] = [loadedScenarios[j], loadedScenarios[i]];
      }
      
      if (scenarioCount !== 'all') {
        loadedScenarios = loadedScenarios.slice(0, scenarioCount as number)
      }
      
      scenarios.value = loadedScenarios
      totalQuestions.value = loadedScenarios.length
    }
  }

  function setupRealtimeListeners() {
    // Subscribe to DB changes on players table for real-time insert/update/delete
    if (session.value) {
      const sessionId = session.value.id
      supabase
        .channel(`players-changes:${sessionId}`)
        .on(
          'postgres_changes',
          {
            event: '*',
            schema: 'public',
            table: 'players',
            filter: `game_session_id=eq.${sessionId}`,
          },
          (_payload) => {
            // Reload players on any DB change (insert, update, delete)
            loadPlayers()
          }
        )
        .subscribe()
    }

    // Presence sync - update player list
    realtimeService.onPresenceSync((_state) => {
      // Update connected status from presence state
      loadPlayers()
    })

    // Presence leave - mark player as disconnected
    realtimeService.onPresenceLeave((_key, leftPresences) => {
      // Mark players who left as disconnected in the local list
      for (const presence of leftPresences) {
        const pid = (presence as any).playerId
        if (pid) {
          const player = players.value.find(p => p.id === pid)
          if (player) {
            player.is_connected = false
          }
        }
      }
    })

    // Receive answers (host only)
    realtimeService.on('answer_submit', (payload) => {
      if (!isHost.value) return
      handleAnswerSubmission(payload)
    })

    // Receive question (player only, or online-mode host)
    realtimeService.on('question_start', (payload) => {
      // In local mode the host drives questions locally, skip broadcast
      if (isHost.value && hostMode.value === 'local') return
      // In online mode the host also acts as a player so they need the broadcast
      if (isHost.value && hostMode.value === 'online') {
        // Online host already has full questions loaded; just reset player state
        hasAnswered.value = false
        selectedAnswer.value = null
        lastAnswerCorrect.value = null
        doublePointsActive.value = false
        freezeTimerUsed.value = false
        return
      }
      currentQuestionIndex.value = payload.questionIndex
      phase.value = 'question_active'
      
      if (gameMode.value === 'worst_case_scenario') {
        const scenarioData = payload.scenario
        scenarios.value[payload.questionIndex] = scenarioData
        totalTime.value = payload.timeLimit
        timeRemaining.value = payload.timeLimit
        if (payload.victimId) victimId.value = payload.victimId
        if (payload.wheelModifier) wheelModifier.value = payload.wheelModifier
      } else {
        const q = payload.question
        questions.value[payload.questionIndex] = {
          ...q,
          answers: q.answers,
        }
        totalTime.value = q.time_limit
        timeRemaining.value = q.time_limit
        chaosEffect.value = payload.chaosEffect
      }
      
      if (payload.totalQuestions) {
        totalQuestions.value = payload.totalQuestions
      }
      
      hasAnswered.value = false
      selectedAnswer.value = null
      lastAnswerCorrect.value = null
      doublePointsActive.value = false
      freezeTimerUsed.value = false
      startTimer()
      soundService.play('countdown')
    })

    // Receive question end
    realtimeService.on('question_end', (payload) => {
      stopTimer()
      phase.value = 'question_results'

      // Update answer counts
      if (payload.answerCounts) {
        answerCounts.value = payload.answerCounts
      }

      // Update leaderboard
      leaderboard.value = payload.leaderboard || []

      if (gameMode.value === 'worst_case_scenario') {
        const scenario = scenarios.value[currentQuestionIndex.value]
        if (scenario && payload.correctOrder) {
          payload.correctOrder.forEach((co: any) => {
            const opt = scenario.options.find(o => o.id === co.id)
            if (opt) {
              opt.correct_rank = co.correct_rank
            }
          })
        }
        return
      }

      // TRIVIA BLITZ: Check if player's answer was correct
      if (selectedAnswer.value) {
        lastAnswerCorrect.value = selectedAnswer.value === payload.correctAnswerId
        if (lastAnswerCorrect.value) {
          soundService.play('correct')
        } else {
          soundService.play('incorrect')
        }
      }

      // Mark which answer is correct on the question (for player view)
      if (payload.correctAnswerId && currentQuestion.value) {
        currentQuestion.value.answers.forEach(a => {
          a.is_correct = a.id === payload.correctAnswerId
        })
      }

      // Update myPlayer score from leaderboard
      if (myPlayer.value) {
        const myEntry = payload.leaderboard.find((p: any) => p.id === myPlayer.value?.id)
        if (myEntry) {
          if (!isHost.value) {
            pointsEarned.value = Math.max(0, myEntry.score - myPlayer.value.score)
          }
          myPlayer.value.score = myEntry.score
          myPlayer.value.streak = myEntry.streak

          // Let the client update their own score in DB since they have RLS rights to their row
          supabase
            .from('players')
            .update({ score: myEntry.score, streak: myEntry.streak })
            .eq('id', myPlayer.value.id)
        }
      }
    })

    // Show leaderboard phase
    realtimeService.on('show_leaderboard', (payload) => {
      phase.value = 'between_rounds'
      if (payload.leaderboard) {
        leaderboard.value = payload.leaderboard
      }
    })

    // Receive game start
    realtimeService.on('game_start', (payload) => {
      phase.value = 'countdown'
      if (payload.questionCount) {
        totalQuestions.value = payload.questionCount
      }
      if (payload.gameMode) {
        gameMode.value = payload.gameMode
      }
      soundService.play('gamestart')
    })

    // Receive game over
    realtimeService.on('game_over', async (payload) => {
      phase.value = 'results'
      leaderboard.value = payload.finalLeaderboard
      soundService.play('victory')

      const authStore = useAuthStore()
      // Update stats for players and online-mode hosts
      const isOnlineHost = isHost.value && hostMode.value === 'online'
      if (myPlayer.value && authStore.profile && (!isHost.value || isOnlineHost)) {
        const myRankIndex = payload.finalLeaderboard.findIndex((p: any) => p.id === myPlayer.value?.id)
        if (myRankIndex !== -1) {
          const isWinner = myRankIndex === 0
          const myFinalScore = payload.finalLeaderboard[myRankIndex]?.score || 0
          
          await authStore.updateProfile({
            games_played: (authStore.profile.games_played || 0) + 1,
            games_won: (authStore.profile.games_won || 0) + (isWinner ? 1 : 0),
            total_score: (authStore.profile.total_score || 0) + myFinalScore
          })
        }
      }
    })

    // Game restart
    realtimeService.on('game_restart', () => {
      phase.value = 'lobby'
      currentQuestionIndex.value = 0
      leaderboard.value = []
      hasAnswered.value = false
      selectedAnswer.value = null
      lastAnswerCorrect.value = null
    })

    // Chaos effects
    realtimeService.on('chaos_effect', (payload) => {
      chaosEffect.value = payload.effect
    })

    // Reactions
    realtimeService.on('reaction', (payload) => {
      const reaction = {
        id: `${Date.now()}-${Math.random()}`,
        emoji: payload.emoji,
        playerId: payload.playerId,
      }
      reactions.value.push(reaction)
      // Remove after animation
      setTimeout(() => {
        reactions.value = reactions.value.filter(r => r.id !== reaction.id)
      }, 3000)
    })

    // Power-up notifications
    realtimeService.on('power_up_use', (payload) => {
      const player = players.value.find(p => p.id === payload.playerId)
      const nickname = player?.nickname || 'A player'
      const emojiMap: Record<string, string> = {
        fifty_fifty: '🎯',
        double_points: '⚡',
        freeze_timer: '❄️',
      }
      const labelMap: Record<string, string> = {
        fifty_fifty: '50:50',
        double_points: '2× Points',
        freeze_timer: '+5 Sec',
      }
      const notification = {
        id: `${Date.now()}-${Math.random()}`,
        nickname,
        powerUp: labelMap[payload.powerUp] || payload.powerUp,
        emoji: emojiMap[payload.powerUp] || '✨',
      }
      powerUpNotifications.value.push(notification)
      soundService.play('powerup')
      setTimeout(() => {
        powerUpNotifications.value = powerUpNotifications.value.filter(n => n.id !== notification.id)
      }, 3000)
    })

    // Host left event
    realtimeService.on('host_left', () => {
      if (isHost.value) return
      cleanup()
      window.location.href = '/?error=host_left'
    })

    // === WCS Listeners (all clients) ===

    realtimeService.on('victim_selected', (payload) => {
      if (isHost.value && hostMode.value === 'local') return
      victimId.value = payload.victimId
      roundIndex.value = payload.roundIndex
      phase.value = 'victim_selection'
      soundService.play('countdown')
    })

    realtimeService.on('wheel_result', (payload) => {
      if (isHost.value && hostMode.value === 'local') return
      wheelModifier.value = payload.modifier
      phase.value = 'wheel_spinning'
      soundService.play('powerup')
    })

    realtimeService.on('victim_rank_locked', (payload) => {
      victimRanking.value = payload.victimRanking
      if (payload.guesserSubmissions) {
        guesserSubmissions.value.clear()
        Object.entries(payload.guesserSubmissions).forEach(([playerId, ranking]) => {
          guesserSubmissions.value.set(playerId, ranking as string[])
        })
      }
    })

    realtimeService.on('chip_reveal', (payload) => {
      chipRevealIndex.value = payload.position
      phase.value = 'chip_reveal'
    })

    realtimeService.on('round_scores', (payload) => {
      leaderboard.value = payload.leaderboard || []
      phase.value = 'question_results'
      if (myPlayer.value) {
        const myGuesserScore = payload.guesserScores?.find(
          (g: any) => g.playerId === myPlayer.value?.id
        )
        if (myGuesserScore) {
          pointsEarned.value = myGuesserScore.score
          myPlayer.value.score += myGuesserScore.score
        } else if (myPlayer.value.id === payload.victimId) {
          pointsEarned.value = payload.victimScore
          myPlayer.value.score += payload.victimScore
        }
        supabase.from('players').update({ score: myPlayer.value.score }).eq('id', myPlayer.value.id)
      }
    })

    // WCS host: handle player submissions
    realtimeService.on('player_answered', (payload) => {
      if (!isHost.value) return
      if (gameMode.value === 'worst_case_scenario') {
        handleWCSSubmission(payload)
      }
    })

    // Load existing players from DB
    loadPlayers()
  }

  async function loadPlayers() {
    if (!session.value) return
    const { data } = await supabase
      .from('players')
      .select('*')
      .eq('game_session_id', session.value.id)
      .eq('is_connected', true)

    if (data) {
      if (phase.value === 'lobby' || phase.value === 'results' || phase.value === 'game_over') {
        players.value = data as Player[]
      } else {
        const fetchedPlayers = data as Player[]
        fetchedPlayers.forEach(fp => {
          const existing = players.value.find(p => p.id === fp.id)
          if (existing) {
            existing.is_connected = fp.is_connected
            existing.nickname = fp.nickname
            existing.avatar_url = fp.avatar_url
            // Do not copy score, streak, or powerups because local memory is ahead
          } else {
            players.value.push(fp)
          }
        })
        players.value = players.value.filter(p => fetchedPlayers.some(fp => fp.id === p.id))
      }
    }
  }

  function handleAnswerSubmission(payload: {
    playerId: string
    answerId: string
    timeTakenMs: number
    doublePoints: boolean
  }) {
    const question = currentQuestion.value
    if (!question) return

    // Increment answer count
    answerCounts.value[payload.answerId] = (answerCounts.value[payload.answerId] || 0) + 1

    const answer = question.answers.find(a => a.id === payload.answerId)
    const isCorrect = answer?.is_correct ?? false
    const player = players.value.find(p => p.id === payload.playerId)
    if (!player) return

    // Calculate score
    let points = 0
    if (isCorrect) {
      const basePoints = question.points
      const timeBonus = Math.floor((timeRemaining.value / totalTime.value) * 500)
      const streakBonus = Math.min(player.streak * 100, 500)
      points = basePoints + timeBonus + streakBonus
      if (payload.doublePoints) points *= 2
      player.streak++
    } else {
      player.streak = 0
    }

    player.score += points

    // If this is our own player, update pointsEarned and score for the UI
    if (myPlayer.value && payload.playerId === myPlayer.value.id) {
      pointsEarned.value = points
      myPlayer.value.score = player.score
      myPlayer.value.streak = player.streak
    }

    // Save score record
    supabase.from('scores').insert({
      player_id: payload.playerId,
      game_session_id: session.value!.id,
      question_id: question.id,
      answer_id: payload.answerId,
      is_correct: isCorrect,
      time_taken_ms: payload.timeTakenMs,
      points_earned: points,
    })

    // Update player in DB
    supabase
      .from('players')
      .update({ score: player.score, streak: player.streak })
      .eq('id', player.id)
  }

  async function submitRanking(orderedIds: string[], timeTakenMs: number) {
    if (hasAnswered.value || !session.value || !myPlayer.value) return
    hasAnswered.value = true
    soundService.play('click')

    const isVictim = myPlayer.value.id === victimId.value

    // Broadcast ranking to host
    await realtimeService.broadcast('player_answered', {
      playerId: myPlayer.value.id,
      ranking: orderedIds,
      isVictim,
      timeTakenMs,
    })

    // If we ARE the host in online mode, process directly (broadcasts don't echo)
    if (isHost.value && hostMode.value === 'online') {
      handleWCSSubmission({
        playerId: myPlayer.value.id,
        ranking: orderedIds,
        isVictim,
        timeTakenMs,
      })
    }
  }

  // === WCS Host Functions ===

  async function startWCSRound(index: number) {
    if (!isHost.value) return
    roundIndex.value = index
    currentQuestionIndex.value = index

    // Reset round state
    victimRanking.value = []
    guesserSubmissions.value.clear()
    lockedInPlayers.value.clear()
    chipRevealIndex.value = -1
    hasAnswered.value = false
    selectedAnswer.value = null
    pointsEarned.value = 0
    answerCounts.value = {}

    // Select victim (round-robin through connected players)
    const activePlayers = players.value.filter(p => p.is_connected)
    if (activePlayers.length === 0) {
      endGame()
      return
    }
    const victimPlayer = activePlayers[index % activePlayers.length]
    victimId.value = victimPlayer.id

    phase.value = 'victim_selection'

    await realtimeService.broadcast('victim_selected', {
      victimId: victimPlayer.id,
      victimNickname: victimPlayer.nickname,
      victimAvatar: victimPlayer.avatar_url,
      roundIndex: index,
    })

    soundService.play('countdown')

    // After victim announcement animation -> spin the wheel
    setTimeout(() => {
      spinVictimWheel()
    }, 3500)
  }

  async function spinVictimWheel() {
    const modifiers: WheelModifier[] = ['standard', 'bad_is_good', 'score_your_chips']
    const randomModifier = modifiers[Math.floor(Math.random() * modifiers.length)]
    wheelModifier.value = randomModifier
    phase.value = 'wheel_spinning'

    await realtimeService.broadcast('wheel_result', {
      modifier: randomModifier,
    })

    soundService.play('powerup')

    // After wheel animation -> deal the scenario cards
    setTimeout(() => {
      dealWCSScenario(roundIndex.value)
    }, 4000)
  }

  async function dealWCSScenario(index: number) {
    const scenario = scenarios.value[index]
    if (!scenario) {
      endGame()
      return
    }

    const timeLimit =
      lastSettings.value?.timerOverride && lastSettings.value.timerOverride !== 'default'
        ? lastSettings.value.timerOverride as number
        : 90

    await realtimeService.broadcast('question_start', {
      questionIndex: index,
      scenario: {
        id: scenario.id,
        description: scenario.description,
        options: scenario.options.map(opt => ({
          id: opt.id,
          item_name: opt.item_name,
          correct_rank: 0,
        })),
      },
      timeLimit,
      totalQuestions: scenarios.value.length,
      victimId: victimId.value,
      wheelModifier: wheelModifier.value,
    })

    phase.value = 'question_active'
    timeRemaining.value = timeLimit
    totalTime.value = timeLimit
    hasAnswered.value = false
    startTimer()
  }

  function handleWCSSubmission(payload: {
    playerId: string
    ranking: string[]
    isVictim: boolean
    timeTakenMs: number
  }) {
    if (payload.isVictim) {
      victimRanking.value = payload.ranking
    } else {
      guesserSubmissions.value.set(payload.playerId, payload.ranking)
    }
    lockedInPlayers.value.add(payload.playerId)

    // Check if all connected players have locked in
    const activePlayers = players.value.filter(p => p.is_connected)
    if (lockedInPlayers.value.size >= activePlayers.length) {
      endWCSRound()
    }
  }

  async function endWCSRound() {
    stopTimer()

    // If victim never submitted, generate a random ranking
    if (victimRanking.value.length === 0) {
      const scenario = currentScenario.value
      if (scenario) {
        victimRanking.value = [...scenario.options.map(o => o.id)]
        for (let i = victimRanking.value.length - 1; i > 0; i--) {
          const j = Math.floor(Math.random() * (i + 1));
          [victimRanking.value[i], victimRanking.value[j]] = [victimRanking.value[j], victimRanking.value[i]]
        }
      }
    }

    const serializedSubmissions: Record<string, string[]> = {}
    guesserSubmissions.value.forEach((ranking, playerId) => {
      serializedSubmissions[playerId] = ranking
    })

    // Broadcast victim's ranking for reveal
    await realtimeService.broadcast('victim_rank_locked', {
      victimRanking: victimRanking.value,
      victimId: victimId.value,
      guesserSubmissions: serializedSubmissions,
    })

    phase.value = 'chip_reveal'

    // Calculate all guesser scores
    const guesserScoreResults: { playerId: string; score: number; ranking: string[] }[] = []
    guesserSubmissions.value.forEach((ranking, playerId) => {
      const score = calculateWCSScore(ranking, victimRanking.value, wheelModifier.value)
      guesserScoreResults.push({ playerId, score, ranking })
      const player = players.value.find(p => p.id === playerId)
      if (player) {
        player.score += score
        supabase.from('players').update({ score: player.score }).eq('id', player.id)
      }
    })

    // Victim scores = highest guesser score
    const victimScoreValue = calculateVictimScore(guesserScoreResults.map(g => g.score))
    const victimPlayer = players.value.find(p => p.id === victimId.value)
    if (victimPlayer) {
      victimPlayer.score += victimScoreValue
      supabase.from('players').update({ score: victimPlayer.score }).eq('id', victimPlayer.id)
    }

    // Dramatic chip reveal - one position at a time
    for (let i = 0; i < victimRanking.value.length; i++) {
      chipRevealIndex.value = i
      await realtimeService.broadcast('chip_reveal', {
        position: i,
        optionId: victimRanking.value[i],
        matchers: guesserScoreResults
          .filter(g => g.ranking[i] === victimRanking.value[i])
          .map(g => g.playerId),
      })
      await new Promise(resolve => setTimeout(resolve, 2500))
    }

    // Broadcast final round scores
    await realtimeService.broadcast('round_scores', {
      guesserScores: guesserScoreResults.map(g => ({ playerId: g.playerId, score: g.score })),
      victimScore: victimScoreValue,
      victimId: victimId.value,
      wheelModifier: wheelModifier.value,
      leaderboard: sortedPlayers.value.map(p => ({
        id: p.id,
        nickname: p.nickname,
        avatar_url: p.avatar_url,
        score: p.score,
      })),
    })

    // Update host's own myPlayer.score (since broadcast doesn't echo back)
    if (myPlayer.value) {
      if (myPlayer.value.id === victimId.value) {
        pointsEarned.value = victimScoreValue
        myPlayer.value.score += victimScoreValue
      } else {
        const myGuesserScore = guesserScoreResults.find(g => g.playerId === myPlayer.value?.id)
        if (myGuesserScore) {
          pointsEarned.value = myGuesserScore.score
          myPlayer.value.score += myGuesserScore.score
        }
      }
    }

    leaderboard.value = sortedPlayers.value.map(p => ({ ...p }))
    phase.value = 'question_results'
    soundService.play('correct')

    // Move to leaderboard phase after delay (shortened from 4s to 2.5s)
    setTimeout(async () => {
      await realtimeService.broadcast('show_leaderboard', {
        leaderboard: sortedPlayers.value.map(p => ({
          id: p.id,
          nickname: p.nickname,
          avatar_url: p.avatar_url,
          score: p.score,
          streak: p.streak,
        }))
      })
      phase.value = 'between_rounds'
      
      // Then move to next round (shortened from 6s to 4s)
      setTimeout(() => {
        const nextRound = roundIndex.value + 1
        if (nextRound < scenarios.value.length) {
          startWCSRound(nextRound)
        } else {
          endGame()
        }
      }, 4000)
    }, 2500)
  }

  function startTimer() {
    stopTimer()
    timerInterval.value = setInterval(() => {
      timeRemaining.value = Math.max(0, timeRemaining.value - 1)

      if (timeRemaining.value <= 5 && timeRemaining.value > 0) {
        soundService.play('tick')
      }

      if (timeRemaining.value <= 0) {
        stopTimer()
        if (isHost.value) {
          endQuestion()
        }
      }
    }, 1000)
  }

  function stopTimer() {
    if (timerInterval.value) {
      clearInterval(timerInterval.value)
      timerInterval.value = null
    }
  }

  function generateLocalCode(): string {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'
    let result = ''
    for (let i = 0; i < 4; i++) {
      result += chars[Math.floor(Math.random() * chars.length)]
    }
    return result
  }

  async function cleanup() {
    stopTimer()

    // Mark player as disconnected in DB (so lobby updates for everyone)
    if (myPlayer.value) {
      await supabase
        .from('players')
        .update({ is_connected: false })
        .eq('id', myPlayer.value.id)
    }

    // Unsubscribe from players DB changes channel
    if (session.value) {
      await supabase.removeChannel(
        supabase.channel(`players-changes:${session.value.id}`)
      )
    }

    await realtimeService.leaveRoom()
    session.value = null
    players.value = []
    questions.value = []
    currentQuestionIndex.value = 0
    totalQuestions.value = 0
    phase.value = 'idle'
    isHost.value = false
    hostMode.value = 'online'
    myPlayer.value = null
    selectedAnswer.value = null
    hasAnswered.value = false
    reactions.value = []
    leaderboard.value = []
    chaosEffect.value = null
    // WCS state
    victimId.value = null
    wheelModifier.value = 'standard'
    victimRanking.value = []
    roundIndex.value = 0
    lockedInPlayers.value.clear()
    chipRevealIndex.value = -1
    guesserSubmissions.value.clear()
  }

  async function leaveSession() {
    if (isHost.value && session.value) {
      await realtimeService.broadcast('host_left', {})
      await supabase.from('game_sessions').update({ status: 'finished' }).eq('id', session.value.id)
    }
    await cleanup()
  }

  return {
    // State
    session,
    players,
    questions,
    currentQuestionIndex,
    totalQuestions,
    phase,
    isHost,
    hostMode,
    gameMode,
    timeRemaining,
    totalTime,
    myPlayer,
    selectedAnswer,
    hasAnswered,
    lastAnswerCorrect,
    pointsEarned,
    doublePointsActive,
    chaosEffect,
    reactions,
    leaderboard,
    answerCounts,
    powerUpNotifications,
    scenarios,
    lastSettings,
    // WCS State
    victimId,
    wheelModifier,
    victimRanking,
    roundIndex,
    lockedInPlayers,
    chipRevealIndex,
    guesserSubmissions,
    // Computed
    currentQuestion,
    currentScenario,
    questionProgress,
    timerPercentage,
    sortedPlayers,
    // Host actions
    createGame,
    startGame,
    restartGame,
    sendQuestion,
    submitRanking,
    endQuestion,
    endGame,
    startWCSRound,
    // Player actions
    joinGame,
    submitAnswer,
    usePowerUp,
    sendReaction,
    // Util
    loadPlayers,
    cleanup,
    leaveSession,
  }
})
