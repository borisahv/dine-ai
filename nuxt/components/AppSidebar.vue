<template>
  <Sidebar class="flex flex-col h-full border-none bg-transparent transition-all duration-200 ease-in-out" :class="menuStore.isCollapsed ? 'w-20' : 'w-64 p-1'">
    <SidebarHeader :class="['flex flex-col justify-center transition-all duration-200 ease-in-out min-h-[150px]', menuStore.isCollapsed ? 'p-4' : 'p-4']">
      
      <!-- État déplié -->
      <div v-if="!menuStore.isCollapsed">
        <div class="flex items-center justify-between">
          <Logo />
          <button 
            @click="menuStore.toggleCollapse" 
            class=" hover:text-purple-800 p-1 rounded-full hover:bg-purple-100 -mr-2"
            aria-label="Réduire"
          >
            <ChevronLeft class="w-4 h-4" />
          </button>
        </div>
        <div class="mt-4">
          <Select v-model="selectedOrgId" class="w-full border border-gray-200 rounded-2xl shadow-2xl">
            <SelectTrigger class="w-full bg-transparent border-2 border-purple-200 rounded-full px-4 py-2 text-sm font-semibold text-gray-700">
              <SelectValue :placeholder="activeOrganization ? activeOrganization.name : 'Sélectionner une organisation'" />
            </SelectTrigger>
            <SelectContent class="bg-white border border-gray-200 rounded-xl shadow-lg mt-2">
              <SelectItem v-for="org in organizations" :key="org.id" :value="org.id">
                <span class="truncate">{{ org.name }}</span>
              </SelectItem>
              <SelectSeparator />
              <SelectItem value="__add__" class="text-purple-900 font-medium cursor-pointer hover:bg-purple-50">
                <div class="flex items-center gap-2 w-full">
                  <Plus class="w-4 h-4 flex-shrink-0" />
                  <span class="truncate">Ajouter</span>
                </div>
              </SelectItem>
              <SelectSeparator />
              <SelectItem value="__all__" class="text-purple-900 font-semibold cursor-pointer">
                <div class="flex items-center gap-2 w-full">
                  <Building class="w-4 h-4 flex-shrink-0" />
                  <span class="truncate">Mes organisations</span>
                </div>
              </SelectItem>
            </SelectContent>
          </Select>
        </div>
      </div>
      
      <!-- État réduit -->
      <div v-else class="flex flex-col items-center mt-3">
        <button 
          @click="menuStore.toggleCollapse" 
          class="text-gray-500 p-1 rounded-full"
          aria-label="Agrandir"
        >
          <img src="~/public/logo.png" alt="Logo" class="w-5 mx-auto mb-3" />
        </button>
        <DropdownMenu @open-change="isOrgMenuOpen = $event">
          <DropdownMenuTrigger as-child>
            <div
              v-if="activeOrganization"
              :class="['sidebar-org-initials', { 'sidebar-org-initials--open': isOrgMenuOpen }]"
            >
              {{ getInitials(activeOrganization.name) }}
            </div>
          </DropdownMenuTrigger>
          <DropdownMenuContent class="w-48 mt-2 ml-5">
            <DropdownMenuItem v-for="org in organizations" :key="org.id" @click="selectOrg(org.id)">
              <span class="truncate">{{ org.name }}</span>
              <span v-if="org.id === activeOrganization?.id" class="ml-auto text-xs text-purple-700 font-bold">Actif</span>
            </DropdownMenuItem>
            <DropdownMenuSeparator />
            <DropdownMenuItem @click="selectOrg('__add__')" class="text-purple-900 font-medium cursor-pointer hover:bg-purple-50">
              <Plus class="w-4 h-4 flex-shrink-0 mr-2" />
              <span>Ajouter</span>
            </DropdownMenuItem>
            <DropdownMenuSeparator />
            <DropdownMenuItem @click="selectOrg('__all__')" class="text-purple-900 font-semibold cursor-pointer">
              <Building class="w-4 h-4 flex-shrink-0 mr-2" />
              <span>Mes organisations</span>
            </DropdownMenuItem>
          </DropdownMenuContent>
        </DropdownMenu>
      </div>

    </SidebarHeader>

    <SidebarContent class="flex-1 flex flex-col gap-2 mt-4 p-3">
      <!-- Dashboard -->
      <div>
        <NuxtLink to="/"
          :class="[
            'flex items-center gap-2 px-3 py-2 rounded-lg text-gray-700 text-sm transition',
            { 'justify-center': menuStore.isCollapsed },
            route.path === '/' ? 'font-bold' : 'font-medium'
          ]"
          @mouseenter="menuStore.isCollapsed ? showTooltip($event, 'Tableau de bord') : null"
          @mouseleave="menuStore.isCollapsed ? hideTooltip() : null"
        >
          <Home class="w-4 h-4 flex-shrink-0" />
          <span v-if="!menuStore.isCollapsed" class="truncate">Tableau de bord</span>
        </NuxtLink>
      </div>

      <!-- Projets -->
      <div>
        <NuxtLink :to="`/organizations/${activeOrganization?.id}/projects`"
          :class="[
            'flex items-center gap-2 px-3 py-2 rounded-lg text-gray-700 text-sm transition',
            { 'justify-center': menuStore.isCollapsed },
            route.path.startsWith(`/organizations/${activeOrganization?.id}/projects`) ? 'font-bold' : 'font-medium'
          ]"
          @mouseenter="menuStore.isCollapsed ? showTooltip($event, 'Projets') : null"
          @mouseleave="menuStore.isCollapsed ? hideTooltip() : null"
        >
          <FolderOpen class="w-4 h-4 flex-shrink-0" />
          <span v-if="!menuStore.isCollapsed" class="truncate">Projets</span>
        </NuxtLink>
      </div>
      <!-- Fil d'ariane vertical contextuel -->
      <template v-if="!menuStore.isCollapsed">
        <template v-if="activeFormId && formMenuChildren.length">
          <ul class="ml-8 mt-1 flex flex-col gap-1">
            <li v-for="item in formMenuChildren" :key="item.url">
              <NuxtLink
                :to="item.url"
                class="flex items-center gap-2 px-2 py-1 rounded text-xs truncate transition"
                :class="route.path === item.url ? 'font-bold' : 'font-medium text-gray-600 hover:text-purple-800'"
              >
                <FileText v-if="item.icon === 'lucide:file-text'" class="w-4 h-4 flex-shrink-0" />
                <ClipboardList v-else-if="item.icon === 'lucide:clipboard-list'" class="w-4 h-4 flex-shrink-0" />
                <BarChart3 v-else-if="item.icon === 'lucide:bar-chart-3'" class="w-4 h-4 flex-shrink-0" />
                <span class="truncate">{{ item.title }}</span>
              </NuxtLink>
            </li>
          </ul>
        </template>
        <template v-else-if="activeProjectId && projectMenuChildren.length">
          <ul class="ml-8 mt-1 flex flex-col gap-1">
            <li v-for="item in projectMenuChildren" :key="item.url">
              <NuxtLink
                :to="item.url"
                class="flex items-center gap-2 px-2 py-1 rounded text-xs truncate transition"
                :class="route.path === item.url ? 'font-bold' : 'font-medium text-gray-600 hover:text-purple-800'"
              >
                <FileText v-if="item.icon === 'lucide:file-text'" class="w-4 h-4 flex-shrink-0" />
                <ClipboardList v-else-if="item.icon === 'lucide:clipboard-list'" class="w-4 h-4 flex-shrink-0" />
                <BarChart3 v-else-if="item.icon === 'lucide:bar-chart-3'" class="w-4 h-4 flex-shrink-0" />
                <span class="truncate">{{ item.title }}</span>
              </NuxtLink>
            </li>
          </ul>
        </template>
      </template>

      <!-- Reports -->
      <div>
        <NuxtLink to="/reports"
          :class="[
            'flex items-center gap-2 px-3 py-2 rounded-lg text-gray-700 text-sm transition',
            { 'justify-center': menuStore.isCollapsed },
            route.path.startsWith('/reports') ? 'font-bold' : 'font-medium'
          ]"
          @mouseenter="menuStore.isCollapsed ? showTooltip($event, 'Rapports') : null"
          @mouseleave="menuStore.isCollapsed ? hideTooltip() : null"
        >
          <FileBarChart class="w-4 h-4 flex-shrink-0" />
          <span v-if="!menuStore.isCollapsed" class="truncate">Rapports</span>
        </NuxtLink>
      </div>
      <!-- Abonnements -->
      <div>
        <NuxtLink to="/subscriptions"
          :class="[
            'flex items-center gap-2 px-3 py-2 rounded-lg text-gray-700 text-sm transition',
            { 'justify-center': menuStore.isCollapsed },
            route.path.startsWith('/subscriptions') ? 'font-bold' : 'font-medium'
          ]"
          @mouseenter="menuStore.isCollapsed ? showTooltip($event, 'Abonnements') : null"
          @mouseleave="menuStore.isCollapsed ? hideTooltip() : null"
        >
          <CreditCard class="w-4 h-4 flex-shrink-0" />
          <span v-if="!menuStore.isCollapsed" class="truncate">Abonnements</span>
        </NuxtLink>
      </div>
      <!-- Profile -->
      <div>
        <NuxtLink to="/profile"
          :class="[
            'flex items-center gap-2 px-3 py-2 rounded-lg text-gray-700 text-sm transition',
            { 'justify-center': menuStore.isCollapsed },
            route.path.startsWith('/profile') ? 'font-bold' : 'font-medium'
          ]"
          @mouseenter="menuStore.isCollapsed ? showTooltip($event, 'Profil') : null"
          @mouseleave="menuStore.isCollapsed ? hideTooltip() : null"
        >
          <User class="w-4 h-4 flex-shrink-0" />
          <span v-if="!menuStore.isCollapsed" class="truncate">Profil</span>
        </NuxtLink>
      </div>
      <!-- Settings -->
      <div>
        <NuxtLink to="/settings"
          :class="[
            'flex items-center gap-2 px-3 py-2 rounded-lg text-gray-700 text-sm transition',
            { 'justify-center': menuStore.isCollapsed },
            route.path.startsWith('/settings') ? 'font-bold' : 'font-medium'
          ]"
          @mouseenter="menuStore.isCollapsed ? showTooltip($event, 'Paramètres') : null"
          @mouseleave="menuStore.isCollapsed ? hideTooltip() : null"
        >
          <Settings class="w-4 h-4 flex-shrink-0" />
          <span v-if="!menuStore.isCollapsed" class="truncate">Paramètres</span>
        </NuxtLink>
      </div>
    </SidebarContent>

    <!-- Tooltip global -->
    <Teleport to="body">
      <transition name="fade">
        <div v-if="tooltip.show && menuStore.isCollapsed" :style="{ top: tooltip.top + 'px', left: tooltip.left + 'px' }" class="fixed z-[9999] px-3 py-1 rounded bg-gray-900 text-white text-xs font-medium whitespace-nowrap pointer-events-none opacity-90 shadow-lg" style="transform: translateY(-50%);">
          {{ tooltip.text }}
        </div>
      </transition>
    </Teleport>

    <SidebarFooter class="p-4 mb-4 border-t border-gray-100">
      <div v-if="!menuStore.isCollapsed" class="flex items-center justify-between gap-2">
        <div class="flex items-center min-w-0">
          <div class="flex-shrink-0 w-8 h-8 rounded-full bg-gray-200 flex items-center justify-center">
            <User class="w-4 h-4" />
          </div>
          <div class="ml-2 min-w-0">
            <p v-if="user" class="text-sm font-medium truncate">{{ user.firstName }} {{ user.lastName }}</p>
            <p v-if="user" class="text-xs text-gray-400 truncate">{{ user.email }}</p>
            <p v-else class="text-sm text-gray-400">Non connecté</p>
          </div>
        </div>
        <button 
          v-if="user"
          @click="logout" 
          class=" hover:text-red-600 transition-colors p-2 rounded-full hover:bg-red-50 flex-shrink-0"
          aria-label="Déconnexion"
        >
          <LogOut class="w-4 h-4" />
        </button>
      </div>

      <!-- Footer réduit -->
      <div v-else class="flex justify-center">
        <button 
          v-if="user"
          @click="logout" 
          class=" hover:text-red-600 transition-colors p-2 rounded-full hover:bg-red-50 flex-shrink-0"
          aria-label="Déconnexion"
        >
          <LogOut class="w-4 h-4" />
        </button>
      </div>
    </SidebarFooter>
  </Sidebar>
</template>

<script setup lang="ts">
import { Sidebar, SidebarHeader, SidebarContent, SidebarFooter } from '@/components/ui/sidebar'
import { useAuthStore } from '@/stores/auth'
import { useMenuStore } from '@/stores/menu'
import { computed, ref, watch, onMounted, onBeforeUnmount } from 'vue'
import { Home, Building, FileText, ClipboardList, BarChart3, FileBarChart, User, Settings, LogOut, FolderOpen, CreditCard, Plus, ChevronLeft, ChevronRight } from 'lucide-vue-next'
import { useRoute, useRouter } from 'vue-router'
import { Select, SelectTrigger, SelectContent, SelectItem, SelectValue, SelectSeparator } from '@/components/ui/select'
import { useOrganizationsStore } from '@/stores/organizations'
import Logo from '@/components/Logo.vue'
import { DropdownMenu, DropdownMenuTrigger, DropdownMenuContent, DropdownMenuItem, DropdownMenuSeparator } from '@/components/ui/dropdown-menu'

const props = defineProps({
  isCollapsed: Boolean // pour synchro descendante si besoin
})
const emit = defineEmits(['update:is-collapsed'])

const authStore = useAuthStore()
const menuStore = useMenuStore()
const user = computed(() => authStore.user)
const route = useRoute()
const router = useRouter()
const organizationsStore = useOrganizationsStore()
const organizations = computed(() => organizationsStore.organizations)
const activeOrganization = computed(() => organizationsStore.activeOrganization)
const selectedOrgId = ref(activeOrganization.value?.id || '')

// Charger les organisations au montage si besoin
if (!organizations.value.length) {
  organizationsStore.fetchOrganizations()
}

// Synchroniser le select avec l'organisation active
watch(activeOrganization, (org) => {
  if (org) selectedOrgId.value = org.id
})

let isFirstWatch = true
watch(selectedOrgId, (id, oldId) => {
  if (isFirstWatch) {
    isFirstWatch = false
    return
  }
  if (id === "__all__") {
    router.push('/organizations')
    selectedOrgId.value = activeOrganization.value?.id || ''
    return
  }
  if (id === "__add__") {
    router.push('/organizations/new')
    selectedOrgId.value = activeOrganization.value?.id || ''
    return
  }
  const org = organizations.value.find(o => o.id === id)
  if (org) {
    organizationsStore.setActiveOrganization(org)
    // On ne redirige plus automatiquement vers la liste des projets ici
    // L'utilisateur reste sur la page courante
  }
})

function logout() {
  authStore.logout()
  menuStore.clearContext()
}

// Détecter si on est dans une page de projet et récupérer le projet actif
const activeProjectId = computed(() => {
  const match = route.path.match(/\/projects\/([\w-]+)/)
  return match ? match[1] : null
})
// Récupérer les enfants du menu pour le projet actif
const projectMenuChildren = computed(() => {
  if (!activeProjectId.value) return []
  const projectMenu = menuStore.menus.find(m => m.url && m.url.endsWith(`/projects/${activeProjectId.value}`))
  return projectMenu?.children || []
})

// Détecter si on est dans une page de formulaire et récupérer le formulaire actif
const activeFormId = computed(() => {
  const match = route.path.match(/\/forms\/([\w-]+)/)
  return match ? match[1] : null
})

const formMenuChildren = computed(() => {
  if (!activeFormId.value) return []
  const formMenu = menuStore.menus.find(m => m.url && m.url.endsWith(`/forms/${activeFormId.value}`))
  return formMenu?.children || []
})

// Bloque toute redirection automatique vers /organizations sur le dashboard
onMounted(() => {
  watch(
    () => organizationsStore.activeOrganization,
    (org) => {
      if (!org && route.path !== '/') {
        // Supprime ou commente cette ligne si elle existe :
        // router.push('/organizations')
      }
    },
    { immediate: true }
  )
})

// Tooltip state
const tooltip = ref({ show: false, text: '', top: 0, left: 0 })
let tooltipTimeout: any = null

function showTooltip(e: MouseEvent, text: string) {
  if (tooltipTimeout) clearTimeout(tooltipTimeout)
  const target = e.currentTarget as HTMLElement
  const rect = target.getBoundingClientRect()
  tooltip.value = {
    show: true,
    text,
    top: rect.top + rect.height / 2,
    left: rect.right + 8,
  }
}
function hideTooltip() {
  tooltipTimeout = setTimeout(() => {
    tooltip.value.show = false
  }, 100)
}

onBeforeUnmount(() => {
  if (tooltipTimeout) clearTimeout(tooltipTimeout)
})

function getInitials(name: string): string {
  if (!name) return ''
  const words = name.trim().split(' ')
  if (words.length === 1) return words[0].slice(0, 2).toUpperCase()
  return (words[0][0] + words[words.length - 1][0]).toUpperCase()
}

const isOrgMenuOpen = ref(false)

function selectOrg(id: string) {
  if (id === "__all__") {
    router.push('/organizations')
    selectedOrgId.value = activeOrganization.value?.id || ''
    return
  }
  if (id === "__add__") {
    router.push('/organizations/new')
    selectedOrgId.value = activeOrganization.value?.id || ''
    return
  }
  const org = organizations.value.find(o => o.id === id)
  if (org) {
    organizationsStore.setActiveOrganization(org)
  }
}

watch(
  () => menuStore.isCollapsed,
  (val) => {
    emit('update:is-collapsed', val)
  },
  { immediate: true }
)
</script>

<style scoped>
.sidebar-tooltip {
  @apply absolute left-full top-1/2 -translate-y-1/2 ml-2 px-3 py-1 rounded bg-gray-900 text-white text-xs font-medium whitespace-nowrap pointer-events-none opacity-90 scale-0 transition-transform duration-150 origin-left z-50 shadow-lg;
}
.sidebar-org-initials {
  @apply rounded-full border-2 border-purple-200 font-medium flex items-center justify-center w-10 h-10 text-base mt-2 select-none cursor-pointer transition;
}
.sidebar-org-initials--open {
  @apply bg-purple-200 border-purple-400 shadow-lg cursor-pointer;
}
</style>

