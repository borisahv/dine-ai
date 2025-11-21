// https://nuxt.com/docs/api/configuration/nuxt-config
import * as dotenv from 'dotenv'
import path from 'path'

// on charge le .env à la racine
dotenv.config({ path: path.resolve(__dirname, '../.env') })

export default defineNuxtConfig({
  compatibilityDate: '2024-04-03',
  app: {
    head: {
      title: 'Dine Management Software',
      link: [
        { rel: 'icon', type: 'image/x-icon', href: '/favicon.ico' }
      ]
    },
  },
  runtimeConfig: {
    public: {
      apiUrl: process.env.API_URL,
    }
  },
  modules: [
    '@nuxtjs/tailwindcss',
    'shadcn-nuxt',
    '@nuxt/image',
    '@pinia/nuxt',
  ],
  shadcn: {
    prefix: '',
    componentDir: './components/ui',
  },
  css: [
    '@/assets/css/global.css',
  ],
  nitro: {
    routeRules: {
      '/**': { cors: true }
    }
  },
  vite: {
    optimizeDeps: {
      include: ['vue', 'vue-router', 'pinia']
    }
  }
})
