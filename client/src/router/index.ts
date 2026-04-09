import { createRouter, createWebHistory } from 'vue-router'

const routes = [
  {
    path: '/',
    name: 'home',
    component: () => import('../views/HomeView.vue'),
  },
  {
    path: '/join',
    name: 'join',
    component: () => import('../views/JoinView.vue'),
  },
  {
    path: '/join/:code',
    name: 'join-with-code',
    component: () => import('../views/JoinView.vue'),
  },
  {
    path: '/lobby/:code',
    name: 'lobby',
    component: () => import('../views/LobbyView.vue'),
    props: true,
  },
  {
    path: '/game/:code',
    name: 'game',
    component: () => import('../views/GameView.vue'),
    props: true,
  },
  {
    path: '/results/:code',
    name: 'results',
    component: () => import('../views/ResultsView.vue'),
    props: true,
  },
  {
    path: '/profile',
    name: 'profile',
    component: () => import('../views/ProfileView.vue'),
  },
  {
    path: '/host',
    name: 'host',
    component: () => import('../views/HostSetupView.vue'),
  },
]

const router = createRouter({
  history: createWebHistory(),
  routes,
})

export default router
