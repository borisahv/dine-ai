<template>
  <div class="container mx-auto py-10">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Paramètres</h1>
        <p class="text-gray-500">Gérez vos préférences de compte et système</p>
      </div>
      <Button 
        variant="outline" 
        class="rounded-full border-gray-200 hover:bg-gray-50"
        @click="navigateTo('/')"
      >
        Retour
      </Button>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-4 gap-6">
      <!-- Settings Navigation -->
      <div class="lg:col-span-1">
        <div class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm">
          <h2 class="text-lg font-semibold text-gray-900 mb-4">Sections</h2>
          <nav class="space-y-2">
            <button
              v-for="section in settingsSections"
              :key="section.id"
              @click="activeSection = section.id"
              :class="[
                'w-full text-left px-3 py-2 rounded-full text-sm font-medium transition-colors',
                activeSection === section.id
                  ? 'bg-purple-100'
                  : 'text-gray-600 hover:text-gray-900 hover:bg-gray-100'
              ]"
            >
              <div class="flex items-center">
                <component :is="section.icon" class="w-4 h-4 mr-2" />
                {{ section.title }}
              </div>
            </button>
          </nav>
        </div>
      </div>

      <!-- Settings Content -->
      <div class="lg:col-span-3">
        <!-- Account Settings -->
        <div v-if="activeSection === 'account'" class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm">
          <div class="mb-6">
            <h2 class="text-lg font-semibold text-gray-900">Paramètres du compte</h2>
            <p class="text-sm text-gray-500 mt-1">Gérez vos préférences de compte et sécurité</p>
          </div>
          
          <div class="space-y-6">
            <div>
              <Label for="language">Langue</Label>
              <Select v-model="settings.language">
                <SelectTrigger class="mt-1 rounded-full">
                  <SelectValue />
                </SelectTrigger>
                <SelectContent>
                  <SelectItem value="en">English</SelectItem>
                  <SelectItem value="fr">Français</SelectItem>
                  <SelectItem value="es">Español</SelectItem>
                </SelectContent>
              </Select>
            </div>

            <div>
              <Label for="timezone">Fuseau horaire</Label>
              <Select v-model="settings.timezone">
                <SelectTrigger class="mt-1 rounded-full">
                  <SelectValue />
                </SelectTrigger>
                <SelectContent>
                  <SelectItem value="UTC">UTC</SelectItem>
                  <SelectItem value="Europe/Paris">Heure d'Europe centrale</SelectItem>
                  <SelectItem value="America/New_York">Heure de l'Est</SelectItem>
                </SelectContent>
              </Select>
            </div>

            <div>
              <Label for="dateFormat">Format de date</Label>
              <Select v-model="settings.dateFormat">
                <SelectTrigger class="mt-1 rounded-full">
                  <SelectValue />
                </SelectTrigger>
                <SelectContent>
                  <SelectItem value="DD/MM/YYYY">DD/MM/YYYY</SelectItem>
                  <SelectItem value="MM/DD/YYYY">MM/DD/YYYY</SelectItem>
                  <SelectItem value="YYYY-MM-DD">YYYY-MM-DD</SelectItem>
                </SelectContent>
              </Select>
            </div>

            <div class="flex items-center space-x-2">
              <input type="checkbox" v-model="settings.notifications" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
              <Label for="notifications">Activer les notifications par email</Label>
            </div>

            <div class="flex items-center space-x-2">
              <input type="checkbox" v-model="settings.twoFactor" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
              <Label for="twoFactor">Activer l'authentification à deux facteurs</Label>
            </div>
          </div>
        </div>

        <!-- Form Settings -->
        <div v-if="activeSection === 'forms'" class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm">
          <div class="mb-6">
            <h2 class="text-lg font-semibold text-gray-900">Paramètres des formulaires</h2>
            <p class="text-sm text-gray-500 mt-1">Configurez le comportement et l'apparence des formulaires</p>
          </div>
          
          <div class="space-y-6">
            <div>
              <Label for="defaultFormTheme">Thème par défaut des formulaires</Label>
              <Select v-model="settings.defaultFormTheme">
                <SelectTrigger class="mt-1 rounded-full">
                  <SelectValue />
                </SelectTrigger>
                <SelectContent>
                  <SelectItem value="light">Clair</SelectItem>
                  <SelectItem value="dark">Sombre</SelectItem>
                  <SelectItem value="auto">Automatique</SelectItem>
                </SelectContent>
              </Select>
            </div>

            <div>
              <Label for="autoSave">Intervalle de sauvegarde automatique (minutes)</Label>
              <Input 
                v-model="settings.autoSaveInterval" 
                type="number" 
                min="1" 
                max="60"
                placeholder="5"
                class="mt-1 rounded-full"
              />
            </div>

            <div class="flex items-center space-x-2">
              <input type="checkbox" v-model="settings.showProgressBar" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
              <Label for="showProgress">Afficher la barre de progression sur les formulaires</Label>
            </div>

            <div class="flex items-center space-x-2">
              <input type="checkbox" v-model="settings.allowDraftSaving" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
              <Label for="allowDraft">Autoriser la sauvegarde de brouillon</Label>
            </div>

            <div class="flex items-center space-x-2">
              <input type="checkbox" v-model="settings.requireFieldValidation" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
              <Label for="requireValidation">Exiger la validation des champs</Label>
            </div>
          </div>
        </div>

        <!-- Notification Settings -->
        <div v-if="activeSection === 'notifications'" class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm">
          <div class="mb-6">
            <h2 class="text-lg font-semibold text-gray-900">Paramètres de notification</h2>
            <p class="text-sm text-gray-500 mt-1">Configurez comment vous recevez les notifications</p>
          </div>
          
          <div class="space-y-6">
            <div class="space-y-4">
              <h4 class="font-medium">Notifications par email</h4>
              
              <div class="flex items-center space-x-2">
                <input type="checkbox" v-model="settings.emailNewResponse" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
                <Label for="newResponse">Nouvelles réponses de formulaires</Label>
              </div>

              <div class="flex items-center space-x-2">
                <input type="checkbox" v-model="settings.emailFormCompleted" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
                <Label for="formCompleted">Achèvement de formulaire</Label>
              </div>

              <div class="flex items-center space-x-2">
                <input type="checkbox" v-model="settings.emailWeeklyReport" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
                <Label for="weeklyReport">Rapports de résumé hebdomadaire</Label>
              </div>

              <div class="flex items-center space-x-2">
                <input type="checkbox" v-model="settings.emailSystemUpdates" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
                <Label for="systemUpdates">Mises à jour et maintenance système</Label>
              </div>
            </div>

            <Separator />

            <div class="space-y-4">
              <h4 class="font-medium">Notifications dans l'application</h4>
              
              <div class="flex items-center space-x-2">
                <input type="checkbox" v-model="settings.inAppNewResponse" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
                <Label for="inAppNewResponse">Nouvelles réponses de formulaires</Label>
              </div>

              <div class="flex items-center space-x-2">
                <input type="checkbox" v-model="settings.inAppFormCompleted" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
                <Label for="inAppFormCompleted">Achèvement de formulaire</Label>
              </div>

              <div class="flex items-center space-x-2">
                <input type="checkbox" v-model="settings.inAppSystemUpdates" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
                <Label for="inAppSystemUpdates">Mises à jour système</Label>
              </div>
            </div>
          </div>
        </div>

        <!-- Security Settings -->
        <div v-if="activeSection === 'security'" class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm">
          <div class="mb-6">
            <h2 class="text-lg font-semibold text-gray-900">Sécurité</h2>
            <p class="text-sm text-gray-500 mt-1">Paramètres de sécurité de votre compte</p>
          </div>
          
          <div class="space-y-6">
            <div>
              <Label for="sessionTimeout">Délai d'expiration de session (minutes)</Label>
              <Input 
                v-model="settings.sessionTimeout" 
                type="number" 
                min="5" 
                max="480"
                class="mt-1 rounded-full"
              />
            </div>

            <div class="flex items-center space-x-2">
              <input id="requirePasswordChange" v-model="settings.requirePasswordChange" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
              <Label for="requirePasswordChange">Exiger le changement de mot de passe périodique</Label>
            </div>

            <div class="flex items-center space-x-2">
              <input id="loginNotifications" v-model="settings.loginNotifications" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
              <Label for="loginNotifications">Notifications de connexion</Label>
            </div>
          </div>
        </div>

        <!-- Integration Settings -->
        <div v-if="activeSection === 'integrations'" class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm">
          <div class="mb-6">
            <h2 class="text-lg font-semibold text-gray-900">Intégrations</h2>
            <p class="text-sm text-gray-500 mt-1">Connectez votre compte à d'autres services</p>
          </div>
          
          <div class="space-y-6">
            <div class="flex items-center space-x-2">
              <input id="enableApi" v-model="settings.enableApi" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
              <Label for="enableApi">Activer l'API</Label>
            </div>

            <div v-if="settings.enableApi">
              <Label for="webhookUrl">URL Webhook</Label>
              <Input 
                v-model="settings.webhookUrl" 
                placeholder="https://votre-domaine.com/webhook"
                class="mt-1 rounded-full"
              />
            </div>

            <div class="flex items-center space-x-2">
              <input id="slackIntegration" v-model="settings.slackIntegration" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
              <Label for="slackIntegration">Intégration Slack</Label>
            </div>

            <div class="flex items-center space-x-2">
              <input id="emailIntegration" v-model="settings.emailIntegration" class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer" />
              <Label for="emailIntegration">Intégration email</Label>
            </div>
          </div>
        </div>

        <!-- Save Button -->
        <div class="flex justify-end gap-3 mt-6">
          <Button
            variant="outline"
            class="rounded-full border-gray-200 hover:bg-gray-50"
            @click="resetSettings"
          >
            Réinitialiser
          </Button>
          <Button
            class="rounded-full bg-purple-900 hover:bg-purple-800 text-white"
            @click="saveSettings"
            :disabled="saving"
          >
            <Loader2 v-if="saving" class="mr-2 h-4 w-4 animate-spin" />
            Enregistrer
          </Button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch, onMounted, onBeforeUnmount } from 'vue'
import { useRouter } from 'vue-router'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { Select, SelectTrigger, SelectValue, SelectContent, SelectItem } from '@/components/ui/select'
import { Checkbox } from '@/components/ui/checkbox'
import { Separator } from '@/components/ui/separator'
// import { toast } from '@/components/ui/toast'
import { Settings, FileText, Bell, ShieldCheck, Loader2 } from 'lucide-vue-next'

definePageMeta({
  layout: 'default'
})

const router = useRouter()
const saving = ref(false)

const settingsSections = [
  { id: 'account', title: 'Compte', icon: Settings },
  { id: 'forms', title: 'Formulaires', icon: FileText },
  { id: 'notifications', title: 'Notifications', icon: Bell },
  { id: 'security', title: 'Sécurité', icon: ShieldCheck },
]

const activeSection = ref('account')

const defaultSettings = {
  language: 'fr',
  timezone: 'Europe/Paris',
  dateFormat: 'DD/MM/YYYY',
  notifications: true,
  twoFactor: false,
  defaultFormTheme: 'light',
  autoSaveInterval: 5,
  showProgressBar: true,
  allowDraftSaving: true,
  requireFieldValidation: false,
  emailNewResponse: true,
  emailFormCompleted: false,
  emailWeeklyReport: false,
  emailSystemUpdates: false,
  inAppNewResponse: true,
  inAppFormCompleted: false,
  inAppWeeklyReport: false,
  inAppSystemUpdates: false,
  sessionTimeout: 30,
  requirePasswordChange: false,
  loginNotifications: false,
  enableApi: false,
  webhookUrl: '',
  slackIntegration: false,
  emailIntegration: false,
}

const settings = ref({ ...defaultSettings })
const isDirty = ref(false)

// Sauvegarde/restauration localStorage
const STORAGE_KEY = 'dine-settings-v1'

onMounted(() => {
  const saved = localStorage.getItem(STORAGE_KEY)
  if (saved) {
    try {
      settings.value = { ...defaultSettings, ...JSON.parse(saved) }
    } catch {}
  }
})

watch(settings, () => {
  isDirty.value = true
}, { deep: true })

function saveSettings() {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(settings.value))
  isDirty.value = false
  // if (toast) toast.success?.('Paramètres enregistrés !')
  // else alert('Paramètres enregistrés !')
  alert('Paramètres enregistrés !')
}

function navigateTo(url: string) {
  if (isDirty.value && !confirm('Vous avez des modifications non enregistrées. Quitter la page ?')) return
  router.push(url)
}

function beforeUnloadHandler(e: BeforeUnloadEvent) {
  if (isDirty.value) {
    e.preventDefault()
    e.returnValue = ''
    return ''
  }
}
onMounted(() => {
  window.addEventListener('beforeunload', beforeUnloadHandler)
})
onBeforeUnmount(() => {
  window.removeEventListener('beforeunload', beforeUnloadHandler)
})

function resetSettings() {
  console.log('Réinitialisation des paramètres')
  // TODO: Implement settings reset
}
</script> 