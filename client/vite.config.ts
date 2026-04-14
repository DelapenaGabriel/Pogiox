import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'
import { VitePWA } from 'vite-plugin-pwa'

export default defineConfig({
  plugins: [
    vue(),
    VitePWA({
      registerType: 'autoUpdate',
      includeAssets: ['logo.jpg', 'favicon.svg'],
      manifest: {
        name: 'Pogiox - Party Quiz Game',
        short_name: 'Pogiox',
        description: 'The ultimate party quiz game. Host or join a room and battle your friends in real-time!',
        theme_color: '#ffd83d',
        background_color: '#ffd83d',
        display: 'standalone',
        orientation: 'portrait',
        start_url: '/',
        icons: [
          {
            src: 'logo.jpg',
            sizes: '192x192',
            type: 'image/jpeg',
            purpose: 'any maskable'
          },
          {
            src: 'logo.jpg',
            sizes: '512x512',
            type: 'image/jpeg',
            purpose: 'any maskable'
          },
        ],
      },
      workbox: {
        globPatterns: ['**/*.{js,css,html,ico,png,svg,jpg,jpeg,mp3,wav}'],
      },
      devOptions: {
        enabled: true,
        suppressWarnings: true
      }
    }),
  ],
  server: {
    host: true,
    port: 5173,
  },
})
