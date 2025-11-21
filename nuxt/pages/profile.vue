<template>
  <div class="container mx-auto py-10">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Profil</h1>
        <p class="text-gray-500">Gérez vos informations de compte</p>
      </div>
      <Button 
        variant="outline" 
        class="rounded-full border-gray-200 hover:bg-gray-50"
        @click="navigateTo('/')"
      >
        Retour
      </Button>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
      <!-- Profile Information -->
      <div class="lg:col-span-2">
        <div class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm">
          <div class="mb-6">
            <h2 class="text-lg font-semibold text-gray-900">Informations personnelles</h2>
            <p class="text-sm text-gray-500 mt-1">Mettez à jour vos détails personnels</p>
          </div>
          
          <form @submit.prevent="updateProfile" class="space-y-6">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <Label for="firstName">Prénom</Label>
                <Input 
                  id="firstName" 
                  v-model="profile.firstName" 
                  placeholder="Entrez votre prénom"
                  class="mt-1 rounded-full"
                  required
                />
              </div>
              <div>
                <Label for="lastName">Nom</Label>
                <Input 
                  id="lastName" 
                  v-model="profile.lastName" 
                  placeholder="Entrez votre nom"
                  class="mt-1 rounded-full"
                  required
                />
              </div>
            </div>
            
            <div>
              <Label for="email">Email</Label>
              <Input 
                id="email" 
                v-model="profile.email" 
                type="email" 
                placeholder="Entrez votre email"
                class="mt-1 rounded-full"
                required
              />
            </div>
            
            <div>
              <Label for="phone">Numéro de téléphone</Label>
              <Input 
                id="phone" 
                v-model="profile.phone" 
                placeholder="Entrez votre numéro de téléphone"
                class="mt-1 rounded-full"
              />
            </div>
            
            <div class="flex justify-end gap-3">
              <Button
                type="button"
                variant="outline"
                class="rounded-full border-gray-200 hover:bg-gray-50"
                @click="navigateTo('/')"
              >
                Annuler
              </Button>
              <Button
                type="submit"
                class="rounded-full bg-purple-900 hover:bg-purple-800 text-white"
                :disabled="loading"
              >
                <Loader2 v-if="loading" class="mr-2 h-4 w-4 animate-spin" />
                Mettre à jour
              </Button>
            </div>
          </form>
        </div>
      </div>

      <!-- Profile Summary -->
      <div class="space-y-6">
        <div class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm">
          <h2 class="text-lg font-semibold text-gray-900 mb-4">Résumé du profil</h2>
          <div class="flex items-center space-x-4 mb-4">
            <div class="w-16 h-16 bg-gray-200 rounded-full flex items-center justify-center">
              <User class="w-8 h-8 text-gray-600" />
            </div>
            <div>
              <h3 class="text-lg font-semibold">{{ profile.firstName }} {{ profile.lastName }}</h3>
              <p class="text-sm text-gray-500">{{ profile.email }}</p>
            </div>
          </div>
          
          <div class="space-y-3">
            <div class="flex justify-between">
              <span class="text-sm text-gray-600">Membre depuis</span>
              <span class="text-sm font-medium">{{ memberSince }}</span>
            </div>
            <!-- <div class="flex justify-between">
              <span class="text-sm text-gray-600">Dernière connexion</span>
              <span class="text-sm font-medium">{{ lastLogin }}</span>
            </div> -->
            <div class="flex justify-between">
              <span class="text-sm text-gray-600">Statut</span>
              <span class="px-2 py-1 text-xs bg-green-100 text-green-800 rounded-full">Actif</span>
            </div>
          </div>
        </div>

        <div class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm">
          <h2 class="text-lg font-semibold text-gray-900 mb-4">Actions rapides</h2>
          <div class="space-y-2">
            <Button variant="outline" class="w-full justify-start rounded-full" @click="showPasswordForm = !showPasswordForm">
              <Lock class="w-4 h-4 mr-2" />
              Changer le mot de passe
            </Button>
            <div v-if="showPasswordForm" class="mt-2 space-y-2">
              <Input v-model="oldPassword" type="password" placeholder="Ancien mot de passe" class="rounded-full" />
              <Input v-model="newPassword" type="password" placeholder="Nouveau mot de passe" class="rounded-full" />
              <Button :disabled="passwordLoading" class="rounded-full bg-purple-900 text-white w-full" @click="submitPasswordChange">
                <Loader2 v-if="passwordLoading" class="mr-2 h-4 w-4 animate-spin" />
                Valider
              </Button>
            </div>
            <Button variant="outline" class="w-full justify-start rounded-full" @click="exportData">
              <Download class="w-4 h-4 mr-2" />
              Exporter les données
            </Button>
            <Button variant="outline" class="w-full justify-start rounded-full text-red-600 hover:text-red-700" @click="deleteAccount">
              <Trash2 class="w-4 h-4 mr-2" />
              Supprimer le compte
            </Button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { User, Lock, Download, Trash2, Loader2 } from 'lucide-vue-next'
import { useApi } from '@/composables/useApi'

definePageMeta({
  layout: 'default'
})

const authStore = useAuthStore()
const router = useRouter()
const loading = ref(false)

const profile = ref({
  firstName: '',
  lastName: '',
  email: '',
  phone: '',
})
const memberSince = ref('')
const lastLogin = ref('')

const { get, put, patch } = useApi()

const showPasswordForm = ref(false)
const oldPassword = ref('')
const newPassword = ref('')
const passwordLoading = ref(false)

type UserProfile = {
  firstName: string
  lastName: string
  email: string
  phoneNumber?: string
  createdAt?: string
}

onMounted(async () => {
  // Charger les vraies données du profil utilisateur
  const res = await get<UserProfile>('/v1/users/me')
  if (res.data) {
    profile.value.firstName = res.data.firstName || ''
    profile.value.lastName = res.data.lastName || ''
    profile.value.email = res.data.email || ''
    profile.value.phone = res.data.phoneNumber || ''
    memberSince.value = res.data.createdAt
      ? new Date(res.data.createdAt).toLocaleDateString('fr-FR', { year: 'numeric', month: 'long', day: 'numeric' })
      : ''
  }
})

function navigateTo(url: string) {
  router.push(url)
}

async function updateProfile() {
  loading.value = true
  try {
    const res = await put('/v1/users/me', {
      firstName: profile.value.firstName,
      lastName: profile.value.lastName,
      email: profile.value.email,
      phoneNumber: profile.value.phone,
    })
    if (res.data && res.data.success) {
      // Met à jour le store si besoin
      if (authStore.user) {
        authStore.user.firstName = res.data.user.firstName
        authStore.user.lastName = res.data.user.lastName
        authStore.user.email = res.data.user.email
        authStore.user.phoneNumber = res.data.user.phoneNumber
      }
      alert('Profil mis à jour avec succès !')
    } else {
      alert('Erreur lors de la mise à jour du profil.')
    }
  } catch (error) {
    alert('Erreur lors de la mise à jour du profil.')
    console.error(error)
  } finally {
    loading.value = false
  }
}

async function submitPasswordChange() {
  passwordLoading.value = true
  try {
    const res = await patch('/v1/users/me', {
      oldPassword: oldPassword.value,
      newPassword: newPassword.value,
    })
    if (res.data && res.data.success) {
      alert('Mot de passe changé avec succès !')
      showPasswordForm.value = false
      oldPassword.value = ''
      newPassword.value = ''
    } else {
      alert(res.data?.error || 'Erreur lors du changement de mot de passe.')
    }
  } catch (error: any) {
    alert(error?.response?.data?.error || 'Erreur lors du changement de mot de passe.')
  } finally {
    passwordLoading.value = false
  }
}

function exportData() {
  const dataStr = 'data:text/json;charset=utf-8,' + encodeURIComponent(JSON.stringify(profile.value, null, 2))
  const dlAnchorElem = document.createElement('a')
  dlAnchorElem.setAttribute('href', dataStr)
  dlAnchorElem.setAttribute('download', 'mon_profil.json')
  dlAnchorElem.click()
}

function deleteAccount() {
  if (confirm('Êtes-vous sûr de vouloir supprimer votre compte ? Cette action est irréversible.')) {
    // TODO: Appeler l'API de suppression
    alert('Compte supprimé (simulation).')
  }
}
</script> 