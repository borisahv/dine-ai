<template>
  <div class="w-full max-w-md mx-auto bg-white/90 rounded-2xl px-10 py-12 flex flex-col gap-6 items-center">
    <div class="flex flex-col items-center gap-2">
      <h1 class="text-3xl font-bold text-gray-900 mt-2">Créer un compte</h1>
      <p class="text-gray-500 text-center text-base">Rejoignez Dine.io et simplifiez votre gestion</p>
    </div>
    <form @submit.prevent="submit" class="w-full flex flex-col gap-5">
      <div class="flex flex-col gap-2">
        <label for="lastName" class="text-sm font-medium text-gray-700">Nom</label>
        <div class="relative">
          <svg class="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-purple-300" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z" /></svg>
          <Input id="lastName" type="text" placeholder="Votre nom" v-model="form.lastName" class="pl-10 rounded-full border-gray-300 focus:border-gray-400" autocomplete="family-name" />
        </div>
      </div>
      <div class="flex flex-col gap-2">
        <label for="firstName" class="text-sm font-medium text-gray-700">Prénom</label>
        <div class="relative">
          <svg class="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-purple-300" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z" /></svg>
          <Input id="firstName" type="text" placeholder="Votre prénom" v-model="form.firstName" class="pl-10 rounded-full border-gray-300 focus:border-gray-400" autocomplete="given-name" />
        </div>
      </div>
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
          <Input id="password" type="password" placeholder="Mot de passe" v-model="form.password" class="pl-10 rounded-full border-gray-300 focus:border-gray-400" autocomplete="new-password" />
        </div>
      </div>
      <div class="flex flex-col gap-2">
        <label for="confirmPassword" class="text-sm font-medium text-gray-700">Confirmer le mot de passe</label>
        <div class="relative">
          <svg class="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-purple-300" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 15v2m0-6a2 2 0 100 4 2 2 0 000-4zm6 2a6 6 0 11-12 0 6 6 0 0112 0z" /></svg>
          <Input id="confirmPassword" type="password" placeholder="Confirmez le mot de passe" v-model="form.confirmPassword" class="pl-10 rounded-full border-gray-300 focus:border-gray-400" autocomplete="new-password" />
        </div>
      </div>
      <Button class="bg-purple-900 hover:bg-purple-800 text-white font-semibold rounded-full py-3 mt-2 w-full text-base transition-colors duration-200">
        S'inscrire
      </Button>
      <div class="flex justify-center items-center mt-2">
        <NuxtLink to="/login" class="text-xs text-purple-700 hover:underline text-center">Déjà un compte ? Se connecter</NuxtLink>
      </div>
      <div v-if="error" class="bg-red-50 border border-red-200 text-red-700 rounded-md px-4 py-2 text-sm mt-2 text-center">
        {{ error }}
      </div>
    </form>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from 'vue'
import { Input } from '@/components/ui/input'
import { Button } from '@/components/ui/button'
import { useAuthStore } from '@/stores/auth'
import { useRouter } from 'nuxt/app'

definePageMeta({
  layout: 'auth',
})

const form = reactive({
  firstName: '',
  lastName: '',
  email: '',
  password: '',
  confirmPassword: ''
})
const authStore = useAuthStore()
const error = ref('')
const router = useRouter()

async function submit() {
    console.log('SUBMIT REGISTER CALLED')
  error.value = ''
  if (!form.firstName || !form.lastName || !form.email || !form.password || !form.confirmPassword) {
    error.value = 'Tous les champs sont obligatoires.'
    return
  }
  if (form.password !== form.confirmPassword) {
    error.value = 'Les mots de passe ne correspondent pas.'
    return
  }
  try {
    // Remplace par ton appel API d'inscription
    await authStore.register?.(form)
    router.push('/organizations')
  } catch (err: any) {
    console.error('REGISTER ERROR', err)
    error.value = err.message || 'Une erreur est survenue.'
  }
}
</script> 