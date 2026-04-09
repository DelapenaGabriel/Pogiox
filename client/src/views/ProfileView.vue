<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'
import { useAuthStore } from '../stores/auth'
import { soundService } from '../services/sounds'

const authStore = useAuthStore()
const editMode = ref(false)
const newUsername = ref('')
const usernameError = ref('')
const sfxEnabled = ref(soundService.isSfxEnabled)
const bgmEnabled = ref(soundService.isBgmEnabled)
const showAuthForm = ref<'login' | 'signup' | null>(null)
const authEmail = ref('')
const authPassword = ref('')
const authConfirmPassword = ref('')
const showAuthPassword = ref(false)
const authLoading = ref(false)
const authError = ref('')
const authSuccess = ref('')

const avatarInput = ref<HTMLInputElement | null>(null)
const uploadingAvatar = ref(false)

onMounted(async () => {
  if (!authStore.isAuthenticated) {
    await authStore.signInAnonymously()
  }
})

watch(() => authStore.profile?.username, (newVal) => {
  if (!editMode.value) {
    newUsername.value = newVal || ''
  }
}, { immediate: true })

async function saveUsername() {
  if (!newUsername.value.trim()) return
  usernameError.value = ''
  
  const { error } = await authStore.updateProfile({ username: newUsername.value.trim() })
  if (error) {
    if (('code' in error && error.code === '23505') || error.message?.toLowerCase().includes('duplicate') || error.message?.toLowerCase().includes('already exists')) {
      usernameError.value = 'Name has already been taken!'
    } else {
      usernameError.value = 'Failed to save username.'
    }
    return
  }
  editMode.value = false
  usernameError.value = ''
  soundService.play('correct')
}

watch(newUsername, () => {
  usernameError.value = ''
})

function toggleSfx() {
  sfxEnabled.value = soundService.toggleSfx()
  if (sfxEnabled.value) soundService.play('click')
}

function toggleBgm() {
  bgmEnabled.value = soundService.toggleBgm()
  if (sfxEnabled.value) soundService.play('click')
}

function triggerFileInput() {
  if (uploadingAvatar.value) return
  avatarInput.value?.click()
}

async function randomizeAvatar() {
  if (uploadingAvatar.value) return
  const seed = Math.random().toString(36).substring(2, 10)
  const newUrl = `https://api.dicebear.com/7.x/fun-emoji/svg?seed=${seed}`
  await authStore.updateProfile({ avatar_url: newUrl })
  soundService.play('click')
}

async function handleAvatarUpload(event: Event) {
  const target = event.target as HTMLInputElement
  const file = target.files?.[0]
  if (!file) return

  uploadingAvatar.value = true
  try {
    const formData = new FormData()
    formData.append('file', file)
    formData.append('upload_preset', 'pogiox')

    const response = await fetch('https://api.cloudinary.com/v1_1/dilpitidj/image/upload', {
      method: 'POST',
      body: formData
    })
    
    if (!response.ok) throw new Error('Upload failed')
    
    const data = await response.json()
    
    if (data.secure_url) {
      await authStore.updateProfile({ avatar_url: data.secure_url })
      soundService.play('correct')
    }
  } catch (err) {
    console.error('Avatar upload error:', err)
  } finally {
    uploadingAvatar.value = false
    if (avatarInput.value) {
      avatarInput.value.value = ''
    }
  }
}

async function submitAuth() {
  if (!authEmail.value || !authPassword.value) {
    authError.value = 'Please enter email and password'
    return
  }
  if (showAuthForm.value === 'signup' && authPassword.value !== authConfirmPassword.value) {
    authError.value = 'Passwords do not match! Try again.'
    soundService.play('incorrect')
    return
  }
  authLoading.value = true
  authError.value = ''
  authSuccess.value = ''
  try {
    if (showAuthForm.value === 'signup') {
      await authStore.signUp(authEmail.value, authPassword.value)
      
      // User requested to explicitly log in instead of automatic login
      authSuccess.value = 'Account created gorgeously! Please log in with your new credentials.'
      showAuthForm.value = 'login'
      soundService.play('correct')
      
      authPassword.value = ''
      authConfirmPassword.value = ''
      // Keep form open so they can log in
    } else {
      await authStore.signIn(authEmail.value, authPassword.value)
      soundService.play('correct')
      showAuthForm.value = null
      authEmail.value = ''
      authPassword.value = ''
      authConfirmPassword.value = ''
    }
  } catch (e: any) {
    authError.value = e.message || 'Authentication failed'
  } finally {
    authLoading.value = false
  }
}

async function handleSignOut() {
  await authStore.signOut()
  soundService.play('click')
}

const winRate = computed(() => {
  if (!authStore.profile) return '0'
  const { games_played, games_won } = authStore.profile
  if (games_played === 0) return '0'
  return Math.round((games_won / games_played) * 100).toString()
})
</script>

<template>
  <div class="px-6 pt-12 pb-32 flex flex-col items-center w-full">
    <!-- Back -->
    <div class="w-full max-w-md mb-8">
      <button @click="$router.push('/')" class="w-max flex items-center gap-2 bg-white border-2 border-black px-4 py-2 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] hover:translate-y-[2px] hover:translate-x-[2px] hover:shadow-[2px_2px_0_rgba(0,0,0,1)] active:translate-y-[4px] active:translate-x-[4px] active:shadow-none transition-all">
        <span class="material-symbols-outlined font-black">arrow_back</span>
        <span class="font-black uppercase tracking-widest">Back</span>
      </button>
    </div>

    <!-- Avatar & Username -->
    <div class="text-center mb-10 animate-slide-up" v-if="authStore.profile">
      <!-- Avatar with Animated Border and Actions -->
      <div class="relative w-28 h-28 mx-auto mb-8 group">
        <!-- Animated border background -->
        <div class="avatar-ring shadow-[4px_4px_0_rgba(0,0,0,1)]"></div>
        <div class="absolute inset-0 bg-white rounded-full"></div>
        
        <img
          :src="authStore.profile.avatar_url || `https://api.dicebear.com/7.x/fun-emoji/svg?seed=${authStore.profile.username}`"
          class="absolute inset-0 w-full h-full rounded-full object-cover border-[3px] border-black"
        />

        <div v-if="uploadingAvatar" class="absolute inset-0 bg-black/60 rounded-full flex items-center justify-center z-10">
          <span class="material-symbols-outlined text-white animate-spin">progress_activity</span>
        </div>

        <!-- Action Buttons -->
        <div class="absolute -right-2 -bottom-2 flex gap-2 z-20">
          <!-- Randomize Avatar -->
          <button @click.stop="randomizeAvatar" class="w-10 h-10 rounded-full bg-[#feca57] border-2 border-black flex items-center justify-center shadow-[2px_2px_0_rgba(0,0,0,1)] hover:translate-y-[1px] hover:translate-x-[1px] hover:shadow-[1px_1px_0_rgba(0,0,0,1)] active:translate-y-[2px] active:translate-x-[2px] active:shadow-[0_0_0_rgba(0,0,0,1)] transition-all" title="Randomize Avatar">
            <span class="material-symbols-outlined text-black font-black text-[20px] hover:rotate-180 transition-transform duration-300">casino</span>
          </button>
          
          <!-- Upload Photo -->
          <button @click.stop="triggerFileInput" class="w-10 h-10 rounded-full bg-[#1dd1a1] border-2 border-black flex items-center justify-center shadow-[2px_2px_0_rgba(0,0,0,1)] hover:translate-y-[1px] hover:translate-x-[1px] hover:shadow-[1px_1px_0_rgba(0,0,0,1)] active:translate-y-[2px] active:translate-x-[2px] active:shadow-[0_0_0_rgba(0,0,0,1)] transition-all" title="Upload Photo">
            <span class="material-symbols-outlined text-black font-black text-[20px]">photo_camera</span>
          </button>
        </div>
      </div>
      <input type="file" ref="avatarInput" accept="image/*" class="hidden" @change="handleAvatarUpload" />

      <div v-if="!editMode" @click="editMode = true" class="cursor-pointer group flex justify-center mt-2 mb-2">
        <h1 class="text-3xl sm:text-4xl font-black uppercase text-white [-webkit-text-stroke:2px_black] [text-shadow:4px_4px_0_#000] flex items-center justify-center gap-3 transition-all duration-300 group-hover:scale-110 group-hover:-rotate-3 group-active:scale-95 group-active:rotate-0">
          {{ authStore.profile.username }}
          <div class="relative w-10 h-10 flex items-center justify-center bg-[#feca57] border-[3px] border-black rounded-xl shadow-[2px_2px_0_#000] opacity-100 sm:opacity-0 sm:group-hover:opacity-100 transition-all duration-300 group-hover:rotate-12 [-webkit-text-stroke:0px] [text-shadow:none]">
            <span class="material-symbols-outlined text-black font-black">edit</span>
          </div>
        </h1>
      </div>
      <div v-else class="flex flex-col items-center gap-3 justify-center w-full">
        <div class="flex items-center gap-2 justify-center">
          <input
            v-model="newUsername"
            @keyup.enter="saveUsername"
            class="text-xl font-bold text-center text-on-surface px-4 py-2 rounded-xl focus:outline-none transition-all"
            :class="usernameError ? 'bg-[#ff6b6b]/10 border-2 border-[#ff6b6b] focus:ring-4 focus:ring-[#ff6b6b]/30' : 'bg-surface-container border-2 border-transparent focus:border-black focus:shadow-[4px_4px_0_rgba(0,0,0,1)]'"
            maxlength="20"
          />
          <button @click="saveUsername" class="w-12 h-12 rounded-xl bg-[#1dd1a1] border-2 border-black flex items-center justify-center text-black shadow-[4px_4px_0_rgba(0,0,0,1)] hover:bg-[#10ac84] active:translate-y-1 active:translate-x-1 active:shadow-[0_0_0_rgba(0,0,0,1)] transition-all shrink-0">
            <span class="material-symbols-outlined font-black">check</span>
          </button>
        </div>
        <div v-if="usernameError" class="bg-[#ff6b6b] text-white border-2 border-black px-4 py-2 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] text-sm font-bold flex items-center gap-2 animate-slide-up">
          <span class="material-symbols-outlined text-lg">error</span>
          {{ usernameError }}
        </div>
      </div>

      <div class="mt-4 flex items-center justify-center gap-1">
        <span v-if="authStore.isAnonymous" class="bg-[#ff9ff3] border-2 border-black px-3 py-1 rounded-full text-xs font-black uppercase tracking-widest text-black shadow-[2px_2px_0_rgba(0,0,0,1)]">Guest</span>
      </div>
    </div>

    <!-- Stats Grid -->
    <div class="w-full max-w-md grid grid-cols-2 gap-4 mb-8" v-if="authStore.profile">
      <div class="bg-[#fde047] border-[3px] border-black rounded-2xl text-center p-4 shadow-[4px_4px_0_#111827] transform transition-transform hover:-translate-y-1 hover:shadow-[6px_6px_0_#111827]">
        <p class="text-3xl sm:text-4xl font-black text-black mb-1 tracking-tighter">{{ authStore.profile.games_played }}</p>
        <p class="text-[10px] sm:text-xs text-black/80 font-black tracking-widest uppercase">Games Played</p>
      </div>
      <div class="bg-[#86efac] border-[3px] border-black rounded-2xl text-center p-4 shadow-[4px_4px_0_#111827] transform transition-transform hover:-translate-y-1 hover:shadow-[6px_6px_0_#111827]">
        <p class="text-3xl sm:text-4xl font-black text-black mb-1 tracking-tighter">{{ authStore.profile.games_won }}</p>
        <p class="text-[10px] sm:text-xs text-black/80 font-black tracking-widest uppercase">Victories</p>
      </div>
      <div class="bg-[#93c5fd] border-[3px] border-black rounded-2xl text-center p-4 shadow-[4px_4px_0_#111827] transform transition-transform hover:-translate-y-1 hover:shadow-[6px_6px_0_#111827]">
        <p class="text-3xl sm:text-4xl font-black text-black mb-1 tracking-tighter">{{ winRate }}%</p>
        <p class="text-[10px] sm:text-xs text-black/80 font-black tracking-widest uppercase">Win Rate</p>
      </div>
      <div class="bg-[#f9a8d4] border-[3px] border-black rounded-2xl text-center p-4 shadow-[4px_4px_0_#111827] transform transition-transform hover:-translate-y-1 hover:shadow-[6px_6px_0_#111827]">
        <p class="text-3xl sm:text-4xl font-black text-black mb-1 tracking-tighter truncate" :title="authStore.profile.total_score.toLocaleString()">{{ authStore.profile.total_score.toLocaleString() }}</p>
        <p class="text-[10px] sm:text-xs text-black/80 font-black tracking-widest uppercase">Total Score</p>
      </div>
    </div>

    <!-- Account Status -->
    <div class="w-full max-w-md mb-8">
      <div class="inline-block bg-[#1dd1a1] border-2 border-black px-4 py-1.5 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] mb-6 transform -rotate-2">
        <h3 class="text-lg font-black text-black uppercase tracking-widest">Account</h3>
      </div>
      
      <div v-if="!authStore.isAuthenticated || authStore.isAnonymous" class="bg-white border-[3px] border-black rounded-2xl shadow-[4px_4px_0_rgba(0,0,0,1)] p-5 flex flex-col gap-4">
        <div v-if="authStore.isAnonymous" class="p-4 bg-[#ff9ff3] border-[3px] border-black rounded-xl flex items-start gap-3 shadow-[4px_4px_0_rgba(0,0,0,1)]">
          <span class="material-symbols-outlined text-black font-black mt-0.5">info</span>
          <p class="text-sm text-black font-bold leading-tight">
            You are playing as a <strong class="text-black font-black uppercase text-base">Guest</strong>. If you clear your browser data, your stats will be lost!
          </p>
        </div>
        
        <div v-if="!showAuthForm" class="flex gap-3">
          <button @click="showAuthForm = 'signup'" class="flex-1 bg-[#feca57] border-2 border-black py-3 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] text-black font-black uppercase tracking-widest flex items-center justify-center gap-2 hover:translate-y-[2px] hover:translate-x-[2px] hover:shadow-[2px_2px_0_rgba(0,0,0,1)] active:translate-y-[4px] active:translate-x-[4px] active:shadow-none transition-all">Sign Up</button>
          <button @click="showAuthForm = 'login'" class="flex-1 bg-white border-2 border-black py-3 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] text-black font-black uppercase tracking-widest flex items-center justify-center gap-2 hover:translate-y-[2px] hover:translate-x-[2px] hover:shadow-[2px_2px_0_rgba(0,0,0,1)] active:translate-y-[4px] active:translate-x-[4px] active:shadow-none transition-all">Log In</button>
        </div>

        <div v-else class="flex flex-col gap-4">
          <h4 class="font-black text-black uppercase tracking-widest text-lg">{{ showAuthForm === 'signup' ? 'Create Account' : 'Log In' }}</h4>
          <div class="flex flex-col gap-3">
            <input
              v-model="authEmail"
              type="email"
              placeholder="Email Address"
              class="w-full bg-white border-2 border-black text-black font-bold px-4 py-3 rounded-xl focus:outline-none focus:shadow-[4px_4px_0_rgba(0,0,0,1)] placeholder:text-gray-400 transition-shadow"
            />
            <div class="relative group">
              <input
                v-model="authPassword"
                :type="showAuthPassword ? 'text' : 'password'"
                placeholder="Password"
                @keyup.enter="submitAuth"
                class="w-full bg-white border-2 border-black text-black font-bold px-4 py-3 pr-12 rounded-xl focus:outline-none focus:shadow-[4px_4px_0_rgba(0,0,0,1)] placeholder:text-gray-400 transition-shadow"
              />
              <button @click="showAuthPassword = !showAuthPassword" type="button" class="absolute right-2 top-1/2 -translate-y-1/2 text-black hover:text-[#54a0ff] transition-colors focus:outline-none w-10 h-10 flex items-center justify-center rounded-xl hover:bg-gray-100 hover:border-2 hover:border-black hover:shadow-[2px_2px_0_rgba(0,0,0,1)]" title="Toggle visibility">
                <span class="material-symbols-outlined font-black select-none text-[22px]">{{ showAuthPassword ? 'visibility_off' : 'visibility' }}</span>
              </button>
            </div>
            <div v-if="showAuthForm === 'signup'" class="relative animate-slide-up group">
              <input
                v-model="authConfirmPassword"
                :type="showAuthPassword ? 'text' : 'password'"
                placeholder="Confirm Password"
                @keyup.enter="submitAuth"
                class="w-full bg-white border-2 border-black text-black font-bold px-4 py-3 pr-12 rounded-xl focus:outline-none focus:shadow-[4px_4px_0_rgba(0,0,0,1)] placeholder:text-gray-400 transition-shadow"
              />
            </div>
          </div>
          <p v-if="authError" class="bg-[#ff6b6b] text-white border-2 border-black p-3 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] font-bold flex items-start gap-3 animate-slide-up transform hover:-translate-y-1 hover:shadow-[6px_6px_0_rgba(0,0,0,1)] transition-all">
            <span class="material-symbols-outlined font-black text-2xl mt-0.5">error</span>
            <span class="leading-tight pt-1">{{ authError }}</span>
          </p>
          <p v-if="authSuccess" class="bg-[#1dd1a1] text-black border-2 border-black p-3 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] font-bold flex items-start gap-3 animate-slide-up transform hover:-translate-y-1 hover:shadow-[6px_6px_0_rgba(0,0,0,1)] transition-all">
            <span class="material-symbols-outlined font-black text-2xl mt-0.5">check_circle</span>
            <span class="leading-tight pt-1">{{ authSuccess }}</span>
          </p>
          <div class="flex gap-3 mt-2">
            <button @click="submitAuth" :disabled="authLoading" class="flex-1 bg-[#1dd1a1] border-2 border-black py-3 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] text-black font-black uppercase tracking-widest flex justify-center items-center gap-2 hover:translate-y-[2px] hover:translate-x-[2px] hover:shadow-[2px_2px_0_rgba(0,0,0,1)] active:translate-y-[4px] active:translate-x-[4px] active:shadow-none disabled:opacity-50 transition-all">
              <span v-if="authLoading" class="material-symbols-outlined animate-spin text-xl">progress_activity</span>
              <span v-else>{{ showAuthForm === 'signup' ? 'Save Progress' : 'Log In' }}</span>
            </button>
            <button @click="showAuthForm = null" class="w-20 bg-white border-2 border-black py-3 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] text-black font-black uppercase tracking-widest flex items-center justify-center hover:translate-y-[2px] hover:translate-x-[2px] hover:shadow-[2px_2px_0_rgba(0,0,0,1)] active:translate-y-[4px] active:translate-x-[4px] active:shadow-none transition-all">
              <span class="material-symbols-outlined font-black">close</span>
            </button>
          </div>
          <button v-if="showAuthForm === 'login'" @click="showAuthForm = 'signup'" class="text-sm text-black font-black uppercase underline decoration-2 underline-offset-4 hover:text-[#54a0ff] transition-colors mt-2">
            Don't have an account? Sign up
          </button>
          <button v-if="showAuthForm === 'signup'" @click="showAuthForm = 'login'" class="text-sm text-black font-black uppercase underline decoration-2 underline-offset-4 hover:text-[#54a0ff] transition-colors mt-2">
            Already have an account? Log in
          </button>
        </div>
      </div>

      <div v-else class="bg-white border-[3px] border-black rounded-2xl shadow-[4px_4px_0_rgba(0,0,0,1)] p-5 flex flex-col gap-5">
        <div class="flex items-center justify-between">
          <div>
            <p class="font-black text-black uppercase tracking-widest text-lg">Registered Account</p>
            <p class="text-sm text-black/70 font-bold border-2 border-black bg-gray-100 rounded-lg px-2 py-1 mt-1 inline-block">{{ authStore.user?.email }}</p>
          </div>
          <div class="w-12 h-12 bg-[#1dd1a1] border-2 border-black rounded-xl shadow-[2px_2px_0_rgba(0,0,0,1)] flex items-center justify-center rotate-3 transform transition-transform hover:scale-110 hover:rotate-12 cursor-default">
            <span class="material-symbols-outlined text-black font-black text-2xl">verified_user</span>
          </div>
        </div>
        <button @click="handleSignOut" class="w-full bg-[#ff6b6b] border-2 border-black py-3 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] text-white font-black uppercase tracking-widest flex items-center justify-center gap-2 hover:translate-y-[2px] hover:translate-x-[2px] hover:shadow-[2px_2px_0_rgba(0,0,0,1)] active:translate-y-[4px] active:translate-x-[4px] active:shadow-none transition-all group">
          <span class="material-symbols-outlined font-black group-hover:-translate-x-1 transition-transform">logout</span>
          Sign Out
        </button>
      </div>
    </div>

    <!-- Settings -->
    <div class="w-full max-w-md mb-8">
      <div class="inline-block bg-[#48dbfb] border-2 border-black px-4 py-1.5 rounded-xl shadow-[4px_4px_0_rgba(0,0,0,1)] mb-6 transform rotate-1">
        <h3 class="text-lg font-black text-black uppercase tracking-widest">Settings</h3>
      </div>
      <div class="space-y-4">
        <!-- Game Volume Toggle -->
        <button @click="toggleBgm" class="w-full flex items-center justify-between p-4 bg-white border-[3px] border-black rounded-2xl shadow-[4px_4px_0_rgba(0,0,0,1)] hover:-translate-y-1 hover:shadow-[6px_6px_0_rgba(0,0,0,1)] active:translate-y-1 active:translate-x-1 active:shadow-[0_0_0_rgba(0,0,0,1)] transition-all group">
          <div class="flex items-center gap-4">
            <div class="w-12 h-12 flex items-center justify-center rounded-xl border-2 border-black transition-colors"
                 :class="bgmEnabled ? 'bg-[#ff9ff3]' : 'bg-gray-200'">
              <span class="material-symbols-outlined font-black text-2xl text-black">
                {{ bgmEnabled ? 'music_note' : 'music_off' }}
              </span>
            </div>
            <span class="font-black text-lg uppercase tracking-wider text-black">Music Volume</span>
          </div>
          
          <div class="w-16 h-8 border-[3px] border-black rounded-full relative flex items-center transition-colors duration-300 shadow-[inset_0_2px_4px_rgba(0,0,0,0.1)]"
               :class="bgmEnabled ? 'bg-[#1dd1a1]' : 'bg-gray-300'">
            <div class="absolute left-0.5 w-6 h-6 bg-white border-[3px] border-black rounded-full shadow-[2px_2px_0_rgba(0,0,0,1)] transition-transform duration-300 flex justify-center items-center"
                 :class="bgmEnabled ? 'translate-x-7' : 'translate-x-0'">
              <div class="w-1.5 h-1.5 bg-black rounded-full opacity-0 transition-opacity duration-300" :class="{'opacity-100': bgmEnabled}"></div>
            </div>
          </div>
        </button>

        <!-- Sound FX Toggle -->
        <button @click="toggleSfx" class="w-full flex items-center justify-between p-4 bg-white border-[3px] border-black rounded-2xl shadow-[4px_4px_0_rgba(0,0,0,1)] hover:-translate-y-1 hover:shadow-[6px_6px_0_rgba(0,0,0,1)] active:translate-y-1 active:translate-x-1 active:shadow-[0_0_0_rgba(0,0,0,1)] transition-all group">
          <div class="flex items-center gap-4">
            <div class="w-12 h-12 flex items-center justify-center rounded-xl border-2 border-black transition-colors"
                 :class="sfxEnabled ? 'bg-[#feca57]' : 'bg-gray-200'">
              <span class="material-symbols-outlined font-black text-2xl text-black">
                {{ sfxEnabled ? 'volume_up' : 'volume_off' }}
              </span>
            </div>
            <span class="font-black text-lg uppercase tracking-wider text-black">Sound FX</span>
          </div>
          
          <div class="w-16 h-8 border-[3px] border-black rounded-full relative flex items-center transition-colors duration-300 shadow-[inset_0_2px_4px_rgba(0,0,0,0.1)]"
               :class="sfxEnabled ? 'bg-[#1dd1a1]' : 'bg-gray-300'">
            <div class="absolute left-0.5 w-6 h-6 bg-white border-[3px] border-black rounded-full shadow-[2px_2px_0_rgba(0,0,0,1)] transition-transform duration-300 flex justify-center items-center"
                 :class="sfxEnabled ? 'translate-x-7' : 'translate-x-0'">
              <div class="w-1.5 h-1.5 bg-black rounded-full opacity-0 transition-opacity duration-300" :class="{'opacity-100': sfxEnabled}"></div>
            </div>
          </div>
        </button>
      </div>
    </div>

    <!-- Bottom Nav -->
    <nav class="fixed bottom-0 left-0 right-0 bg-white border-t-4 border-black z-40 flex justify-center items-center min-h-[7rem]"
         style="border-radius: 2.5rem 2.5rem 0 0; padding-bottom: env(safe-area-inset-bottom);">
      <div class="flex justify-between items-center w-full max-w-sm px-6 pb-2">
        <!-- Home -->
        <button @click="$router.push('/')" class="w-14 h-14 bg-gray-100 rounded-3xl flex items-center justify-center border-2 border-transparent hover:border-black hover:shadow-[4px_4px_0_rgba(0,0,0,1)] transition-all">
          <span class="material-symbols-outlined text-gray-900">home</span>
        </button>

        <!-- PLAY/JOIN button in center -->
        <button @click="$router.push('/join')" class="w-[5.5rem] h-[5.5rem] bg-white border-[3px] border-black rounded-[2rem] flex items-center justify-center font-black text-xl tracking-wide -mt-16 shadow-[4px_4px_0_rgba(0,0,0,1)] active:translate-y-1 active:shadow-[0_0_0_#000] transition-all hover:bg-gray-50">
          PLAY
        </button>

        <!-- Profile (Active) -->
        <button class="w-14 h-14 bg-gray-100 rounded-3xl flex items-center justify-center border-2 border-black shadow-[4px_4px_0_rgba(0,0,0,1)] transition-all">
          <span class="material-symbols-outlined text-gray-900 filled">person</span>
        </button>
      </div>
    </nav>
  </div>
</template>
