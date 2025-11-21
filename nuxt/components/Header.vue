<template>
  <div class="hidden md:flex bg-white rounded-xl px-6 py-3 items-center justify-between">
    <!-- Logo et Breadcrumb à gauche -->
    <div class="flex items-center gap-4 flex-1">
      <Breadcrumb>
        <BreadcrumbList>
          <BreadcrumbItem>
            <BreadcrumbLink as-child>
              <NuxtLink to="/" class="flex items-center gap-1 hover:text-purple-900 transition">
                <HomeIcon class="w-4 h-4" />
                <span class="sr-only">Accueil</span>
              </NuxtLink>
            </BreadcrumbLink>
          </BreadcrumbItem>
          <template v-for="menu in breadcrumbs" :key="menu.url">
            <BreadcrumbSeparator />
            <BreadcrumbItem>
              <template v-if="menu.title && menu.title.trim()">
                <BreadcrumbLink v-if="menu.url" as-child>
                  <NuxtLink :to="menu.url" class="text-sm transition-colors hover:text-purple-900 font-medium">
                    {{ menu.title }}
                  </NuxtLink>
                </BreadcrumbLink>
                <BreadcrumbPage v-else class="text-sm font-semibold text-purple-900">
                  {{ menu.title }}
                </BreadcrumbPage>
              </template>
              <template v-else>
                <span class="inline-block w-16 h-4 bg-gray-100 rounded animate-pulse"></span>
              </template>
            </BreadcrumbItem>
          </template>
        </BreadcrumbList>
      </Breadcrumb>
    </div>

    <!-- Icônes à droite -->
    <div class="flex items-center gap-3 ml-2">
      <!-- Recherche -->
      <div class="relative">
        <div class="flex items-center">
          <button 
            @click="toggleSearch"
            class=" hover:text-purple-900 hover:bg-purple-50 rounded-full transition-colors"
          >
            <Search class="w-4 h-4" />
          </button>
          
          <!-- Input de recherche qui se déroule -->
          <div 
            class="ml-2 transition-all duration-300 ease-out overflow-hidden"
            :class="showSearch ? 'w-64 opacity-100' : 'w-0 opacity-0'"
          >
            <div class="relative">
              <input
                ref="searchInput"
                v-model="searchQuery"
                type="text"
                placeholder="Rechercher..."
                class="w-full px-3 py-2 text-sm border-none bg-gray-50 rounded-full focus:outline-none focus:ring-0 focus:bg-white transition-colors"
                @keydown.esc="closeSearch"
                @blur="handleSearchBlur"
                @input="handleSearch"
              />
              
              <!-- Résultats de recherche -->
              <div v-if="showSearch && searchResults.length > 0" class="absolute top-full left-0 right-0 mt-2 bg-white border border-gray-200 rounded-lg shadow-lg z-50 max-h-64 overflow-y-auto">
                <div v-for="result in searchResults" :key="result.id" class="p-3 hover:bg-gray-50 cursor-pointer border-b border-gray-100 last:border-b-0" @click="handleResultClick(result)">
                  <div class="flex items-center gap-3">
                    <div class="flex-shrink-0">
                      <component :is="result.icon" class="w-4 h-4 text-gray-500" />
                    </div>
                    <div class="flex-1 min-w-0">
                      <p class="text-sm font-medium text-gray-900 truncate">{{ result.title }}</p>
                      <p class="text-xs text-gray-500 truncate">{{ result.subtitle }}</p>
                    </div>
                    <div class="flex-shrink-0">
                      <span class="text-xs px-2 py-1 bg-gray-100 text-gray-600 rounded-full">{{ result.type }}</span>
                    </div>
                  </div>
                </div>
              </div>
              
              <!-- Aucun résultat -->
              <div v-if="showSearch && searchQuery && searchResults.length === 0" class="absolute top-full left-0 right-0 mt-2 bg-white border border-gray-200 rounded-lg shadow-lg z-50 p-3">
                <p class="text-sm text-gray-500 text-center">Aucun résultat trouvé</p>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Notifications -->
      <div class="relative">
        <button 
          @click="toggleNotifications"
          class="relative p-2 hover:text-purple-900 hover:bg-purple-50 rounded-full transition-colors"
        >
          <Bell class="w-4 h-4" />
          <!-- Badge de notification -->
          <span v-if="unreadNotifications > 0" class="absolute font-bold -top-1 -right-1 h-4 w-4 bg-purple-700 text-white text-xs rounded-full flex items-center justify-center">
            {{ unreadNotifications }}
          </span>
        </button>
        
        <!-- Dropdown Notifications -->
        <div v-if="showNotifications" class="absolute right-0 top-full mt-2 w-80 bg-white  border border-gray-200 rounded-2xl shadow-2xl z-50">
          <div class="p-4 border-b border-gray-200">
            <div class="flex items-center justify-between">
              <span class="font-medium text-gray-900">Notifications</span>
              <button 
                @click="markAllAsRead" 
                class="text-xs font-medium text-purple-600 hover:text-purple-800"
              >
                Tout marquer comme lu
              </button>
            </div>
          </div>
          
          <div class="max-h-64 overflow-y-auto rounded-lg">
            <div v-for="notification in notifications" :key="notification.id" class="p-3 hover:bg-gray-50">
              <div class="flex items-start gap-3">
                <div class="flex-shrink-0 mt-1">
                  <div :class="[
                    'w-2 h-2 rounded-full',
                    notification.read ? 'bg-gray-300' : 'bg-blue-500'
                  ]"></div>
                </div>
                <div class="flex-1 min-w-0 cursor-pointer" @click="handleNotificationClick(notification)">
                  <p class="text-sm font-medium text-gray-900">{{ notification.title }}</p>
                  <p class="text-sm text-gray-600 mt-1">{{ notification.message }}</p>
                  <p class="text-sm text-gray-400 mt-1">{{ formatTime(notification.time) }}</p>
                </div>
                <button 
                  @click.stop="deleteNotification(notification.id)"
                  class="text-gray-400 hover:text-red-500 transition-colors p-1 rounded"
                >
                  <X class="h-3 w-3" />
                </button>
              </div>
            </div>
          </div>
          
          <div class="p-3 border-t border-gray-200">
            <button class="w-full text-center text-purple-600 hover:text-purple-800 text-sm font-medium">
              Voir toutes les notifications
            </button>
          </div>
        </div>
      </div>

      <!-- Langue -->
      <div class="relative">
        <button 
          @click="toggleLanguage"
          class="p-2 hover:text-purple-900 hover:bg-purple-50 rounded-full transition-colors"
        >
          <Globe class="w-4 h-4" />
        </button>
        
        <!-- Dropdown Langue -->
        <div v-if="showLanguage" class="absolute right-0 top-full mt-2 w-48 bg-white border border-gray-200 rounded-2xl shadow-2xl z-50">
          <div class="p-3 border-b border-gray-200">
            <span class="font-medium text-gray-900">Langue</span>
          </div>
          
          <div class="py-1">
            <button 
              v-for="lang in languages" 
              :key="lang.code"
              @click="changeLanguage(lang.code)"
              :class="[
                'w-full px-3 py-2 text-left text-sm hover:bg-gray-50 transition-colors',
                currentLanguage === lang.code ? 'bg-purple-50 text-purple-900' : 'text-gray-700'
              ]"
            >
              <div class="flex items-center gap-2">
                <span class="text-sm">{{ lang.flag }}</span>
                <span>{{ lang.name }}</span>
                <Check v-if="currentLanguage === lang.code" class="h-4 w-4 ml-auto" />
              </div>
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { HomeIcon, Bell, Globe, Check, X, Search, Building, FolderOpen, FileText } from 'lucide-vue-next'
import {
  Breadcrumb,
  BreadcrumbItem,
  BreadcrumbLink,
  BreadcrumbList,
  BreadcrumbSeparator,
  BreadcrumbPage,
} from '@/components/ui/breadcrumb'
import type { Breadcrumb as BreadcrumbMenu } from '~/stores/menu'
import { useOrganizationsStore } from '~/stores/organizations'
import { useProjectsStore } from '~/stores/projects'

defineProps<{ breadcrumbs: BreadcrumbMenu[] }>()

// Stores
const organizationsStore = useOrganizationsStore()
const projectsStore = useProjectsStore()

// Données dummy pour les notifications
const notifications = ref([
  {
    id: 1,
    title: 'Nouveau formulaire créé',
    message: 'Le formulaire "Sondage Satisfaction" a été créé avec succès.',
    time: new Date(Date.now() - 5 * 60 * 1000), // 5 minutes ago
    read: false
  },
  {
    id: 2,
    title: 'Réponse reçue',
    message: 'Vous avez reçu 3 nouvelles réponses sur le formulaire "Baromètre QVT".',
    time: new Date(Date.now() - 15 * 60 * 1000), // 15 minutes ago
    read: false
  },
  {
    id: 3,
    title: 'Mise à jour disponible',
    message: 'Une nouvelle version de Dine.io est disponible. Mettez à jour pour bénéficier des nouvelles fonctionnalités.',
    time: new Date(Date.now() - 2 * 60 * 60 * 1000), // 2 hours ago
    read: true
  },
  {
    id: 4,
    title: 'Facture générée',
    message: 'Votre facture pour le mois de janvier 2025 a été générée et est disponible dans votre espace abonnements.',
    time: new Date(Date.now() - 24 * 60 * 60 * 1000), // 1 day ago
    read: true
  }
])

// Données dummy pour les langues
const languages = ref([
  { code: 'fr', name: 'Français', flag: '🇫🇷' },
  { code: 'en', name: 'English', flag: '🇺🇸' },
  { code: 'es', name: 'Español', flag: '🇪🇸' },
  { code: 'de', name: 'Deutsch', flag: '🇩🇪' },
  { code: 'it', name: 'Italiano', flag: '🇮🇹' }
])

const currentLanguage = ref('fr')

// Computed pour les notifications non lues
const unreadNotifications = computed(() => {
  return notifications.value.filter(n => !n.read).length
})

// Fonctions
const markAllAsRead = () => {
  notifications.value.forEach(notification => {
    notification.read = true
  })
}

const deleteNotification = (id: number) => {
  const index = notifications.value.findIndex(n => n.id === id)
  if (index > -1) {
    notifications.value.splice(index, 1)
  }
}

const changeLanguage = (langCode: string) => {
  currentLanguage.value = langCode
  // Ici on pourrait ajouter la logique pour changer la langue de l'app
  console.log(`Langue changée vers: ${langCode}`)
}

const formatTime = (time: Date) => {
  const now = new Date()
  const diff = now.getTime() - time.getTime()
  const minutes = Math.floor(diff / (1000 * 60))
  const hours = Math.floor(diff / (1000 * 60 * 60))
  const days = Math.floor(diff / (1000 * 60 * 60 * 24))

  if (minutes < 1) return 'À l\'instant'
  if (minutes < 60) return `Il y a ${minutes} min`
  if (hours < 24) return `Il y a ${hours}h`
  if (days < 7) return `Il y a ${days}j`
  return time.toLocaleDateString('fr-FR')
}

const handleNotificationClick = (notification: any) => {
  // Marquer la notification comme lue
  notification.read = true
  
  // Ici on pourrait ajouter la logique pour naviguer vers la page appropriée
  // selon le type de notification
  console.log('Notification cliquée:', notification.title)
  
  // Exemple de navigation selon le type de notification
  if (notification.title.includes('formulaire')) {
    // Naviguer vers les formulaires
    console.log('Navigation vers les formulaires')
  } else if (notification.title.includes('réponse')) {
    // Naviguer vers les réponses
    console.log('Navigation vers les réponses')
  } else if (notification.title.includes('facture')) {
    // Naviguer vers les abonnements
    console.log('Navigation vers les abonnements')
  }
}

const showNotifications = ref(false)
const showLanguage = ref(false)
const showSearch = ref(false)
const searchQuery = ref('')
const searchInput = ref<HTMLInputElement>()
const searchResults = ref<any[]>([])

// Computed pour les données de recherche
const searchableData = computed(() => {
  const data: any[] = []
  
  console.log('Organisations disponibles:', organizationsStore.organizations)
  console.log('Organisation active:', organizationsStore.activeOrganization)
  console.log('Projets disponibles:', projectsStore.projects)
  
  // Ajouter les organisations
  organizationsStore.organizations.forEach(org => {
    data.push({
      id: `org-${org.id}`,
      title: org.name,
      subtitle: org.description || 'Organisation',
      type: 'Organisation',
      icon: 'Building',
      url: `/organizations/${org.id}`,
      originalData: org
    })
  })
  
  // Ajouter les projets de l'organisation active
  if (organizationsStore.activeOrganization) {
    projectsStore.projects.forEach(project => {
      data.push({
        id: `project-${project.id}`,
        title: project.name,
        subtitle: `Projet - ${organizationsStore.activeOrganization?.name}`,
        type: 'Projet',
        icon: 'FolderOpen',
        url: `/organizations/${organizationsStore.activeOrganization?.id}/projects/${project.id}`,
        originalData: project
      })
    })
  }
  
  console.log('Données de recherche générées:', data)
  return data
})

const handleSearch = () => {
  console.log('Recherche déclenchée:', searchQuery.value)
  console.log('Données disponibles:', searchableData.value)
  
  if (!searchQuery.value.trim()) {
    searchResults.value = []
    return
  }
  
  const query = searchQuery.value.toLowerCase()
  const filtered = searchableData.value.filter(item => 
    item.title.toLowerCase().includes(query) ||
    item.subtitle.toLowerCase().includes(query) ||
    item.type.toLowerCase().includes(query)
  )
  
  searchResults.value = filtered.slice(0, 6) // Limiter à 6 résultats
  console.log('Résultats trouvés:', searchResults.value)
}

const handleResultClick = (result: any) => {
  console.log('Résultat cliqué:', result)
  // Navigation vers l'URL du résultat
  if (result.url) {
    navigateTo(result.url)
  }
  closeSearch()
}

// Charger les projets de l'organisation active quand elle change
watch(() => organizationsStore.activeOrganization, async (org) => {
  if (org) {
    await projectsStore.fetchProjects(org.id)
  }
}, { immediate: true })

// Charger les organisations au montage si elles ne sont pas déjà chargées
onMounted(async () => {
  console.log('Composant Header monté')
  console.log('Organisations avant chargement:', organizationsStore.organizations.length)
  
  if (organizationsStore.organizations.length === 0) {
    console.log('Chargement des organisations...')
    await organizationsStore.fetchOrganizations()
    console.log('Organisations après chargement:', organizationsStore.organizations.length)
  }
  
  document.addEventListener('click', (event) => {
    const target = event.target as HTMLElement
    // Ne pas fermer si on clique sur la zone de recherche
    if (!target.closest('.relative') && !target.closest('input')) {
      closeDropdowns()
    }
  })
})

const toggleSearch = () => {
  showSearch.value = !showSearch.value
  if (showSearch.value) {
    // Fermer les autres dropdowns
    showNotifications.value = false
    showLanguage.value = false
    // Focus sur l'input après un petit délai pour laisser l'animation se faire
    setTimeout(() => {
      searchInput.value?.focus()
    }, 150)
  }
}

const closeSearch = () => {
  showSearch.value = false
  searchQuery.value = ''
}

const handleSearchBlur = () => {
  // Fermer la recherche après un petit délai pour permettre les clics sur les résultats
  setTimeout(() => {
    if (!searchQuery.value.trim()) {
      closeSearch()
    }
  }, 200)
}

const toggleNotifications = () => {
  showNotifications.value = !showNotifications.value
  if (showNotifications.value) {
    showLanguage.value = false
    showSearch.value = false
  }
}

const toggleLanguage = () => {
  showLanguage.value = !showLanguage.value
  if (showLanguage.value) {
    showNotifications.value = false
    showSearch.value = false
  }
}

// Fermer les dropdowns quand on clique ailleurs
const closeDropdowns = () => {
  showNotifications.value = false
  showLanguage.value = false
  showSearch.value = false
}
</script>
