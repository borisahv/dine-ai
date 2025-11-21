<template>
  <div class="w-full max-w-md mx-auto bg-white/90 rounded-2xl  px-10 py-12 flex flex-col gap-6 items-center">
    <div class="flex flex-col items-center gap-2">
      
      <h1 class="text-3xl font-bold text-gray-900 mt-2">Connexionnnn</h1>
      <p class="text-gray-500 text-center text-base">Accédez à votre espace de gestion</p>
    </div>
    <form @submit.prevent="submit" class="w-full flex flex-col gap-5">
      <div class="flex flex-col gap-2">
        <label for="email" class="text-sm font-medium text-gray-700">Email</label>
        <div class="relative">
          <svg class="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-purple-300" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16 12H8m8 0a4 4 0 11-8 0 4 4 0 018 0z" /></svg>
          <Input id="email" type="email" placeholder="Votre email" v-model="form.email" class="pl-10 rounded-full border-gray-300 focus:border-gray-400" autocomplete="username" />
        </div>
      </div>
      <div class="flex flex-col gap-2">
        <label for="password" class="text-sm font-medium text-gray-700">Mot de passe</label>
        <div class="relative">
          <svg class="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-purple-300" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 15v2m0-6a2 2 0 100 4 2 2 0 000-4zm6 2a6 6 0 11-12 0 6 6 0 0112 0z" /></svg>
          <Input id="password" type="password" placeholder="Votre mot de passe" v-model="form.password" class="pl-10 rounded-full border-gray-300 focus:border-gray-400" autocomplete="current-password" />
        </div>
      </div>
      <Button class="bg-purple-900 hover:bg-purple-800 text-white font-semibold rounded-full py-3 mt-2 w-full text-base transition-colors duration-200">
        Connexion
      </Button>
      <div class="flex justify-between items-center mt-2">
        <a href="#" class="text-xs text-purple-700 hover:underline text-center">Mot de passe oublié ?</a>
      </div>
      <div class="flex justify-center items-center mt-2">
        <NuxtLink to="/register" class="text-xs text-purple-700 hover:underline text-center">Créer un compte</NuxtLink>
      </div>
      <div v-if="error" class="bg-red-50 border border-red-200 text-red-700 rounded-md px-4 py-2 text-sm mt-2 text-center">
        {{ error }}
      </div>
    </form>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { Input } from '@/components/ui/input'
import { Button } from '@/components/ui/button'
import { useAuthStore } from '@/stores/auth'

definePageMeta({
  layout: 'auth',
});

const form = reactive({ email: '', password: '' })
const authStore = useAuthStore()
const error = ref('')
const router = useRouter()

async function submit() {
  error.value = ''
  try {
    console.log('submit', form.email, form.password)
    await authStore.login(form.email, form.password)
    router.push('/')
  } catch (err: any) {
    console.error(err)
    error.value = err.message || 'Une erreur est survenue.'
  }
}
</script>
