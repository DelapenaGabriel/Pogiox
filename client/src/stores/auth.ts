import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { supabase } from '../services/supabase'
import type { User } from '@supabase/supabase-js'

export interface Profile {
  id: string
  username: string
  avatar_url: string | null
  games_played: number
  games_won: number
  total_score: number
  accuracy: number
}

export const useAuthStore = defineStore('auth', () => {
  const user = ref<User | null>(null)
  const profile = ref<Profile | null>(null)
  const loading = ref(true)

  const isAuthenticated = computed(() => !!user.value)
  const isAnonymous = computed(() => user.value?.is_anonymous ?? false)

  let ignoreAuthEvents = false

  async function initialize() {
    loading.value = true
    try {
      const { data: { session } } = await supabase.auth.getSession()
      if (session) {
        user.value = session.user
        await fetchProfile()
      }

      // Listen for auth changes
      supabase.auth.onAuthStateChange(async (_event, session) => {
        if (ignoreAuthEvents) return
        
        user.value = session?.user ?? null
        if (session?.user) {
          await fetchProfile()
        } else {
          profile.value = null
        }
      })
    } finally {
      loading.value = false
    }
  }

  async function signInAnonymously() {
    const { data, error } = await supabase.auth.signInAnonymously()
    if (error) throw error
    user.value = data.user
    await fetchProfile()
    return data
  }

  async function fetchProfile() {
    if (!user.value) return
    const { data, error } = await supabase
      .from('profiles')
      .select('*')
      .eq('id', user.value.id)
      .single()

    if (!error && data) {
      profile.value = data as Profile
    }
  }

  async function updateProfile(updates: Partial<Profile>) {
    if (!user.value) return { error: new Error('User not logged in') }
    const { error } = await supabase
      .from('profiles')
      .update(updates)
      .eq('id', user.value.id)

    if (!error) {
      await fetchProfile()
    }
    return { error }
  }

  async function signUp(email: string, password: string) {
    ignoreAuthEvents = true
    try {
      if (user.value?.is_anonymous) {
        const { error } = await supabase.auth.updateUser({
          email,
          password
        })
        if (error) throw error
        // We explicitly clear the local ghost session so Supabase doesn't short-circuit.
        // The user will be redirected to the login form explicitly.
        // We use the store's signOut() to properly reset local state and prevent race conditions.
        await signOut()
        
        return null
      } else {
        const { data, error } = await supabase.auth.signUp({
          email,
          password
        })
        if (error) throw error
        
        // Always clear the session to force explicit login
        await signOut()
        
        return data
      }
    } finally {
      // Clear microtask queue before unblocking events to let stale auth events dissipate
      setTimeout(() => {
        ignoreAuthEvents = false
      }, 100)
    }
  }

  async function signIn(email: string, password: string) {
    const { data, error } = await supabase.auth.signInWithPassword({
      email,
      password
    })
    if (error) throw error
    user.value = data.user
    await fetchProfile()
    return data
  }

  async function signOut() {
    await supabase.auth.signOut()
    user.value = null
    profile.value = null
    try {
      await signInAnonymously()
    } catch (e) {
      console.error('Failed to create new guest session after signout:', e)
    }
  }

  return {
    user,
    profile,
    loading,
    isAuthenticated,
    isAnonymous,
    initialize,
    signInAnonymously,
    signUp,
    signIn,
    fetchProfile,
    updateProfile,
    signOut,
  }
})
