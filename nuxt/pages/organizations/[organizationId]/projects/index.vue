<template>
  <div class="container mx-auto py-10">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Projets</h1>
        <p class="text-gray-500">Gérez vos projets et leurs formulaires</p>
      </div>
      <Button 
        variant="outline" 
        class="bg-purple-900 hover:bg-purple-800 text-white rounded-full px-6"
        @click="navigateTo(`/organizations/${route.params.organizationId}/projects/new`)"
      >
        <Plus class="mr-2 h-4 w-4" />
        Nouveau projet
      </Button>
    </div>

    <div class="flex items-center gap-4 mb-6">
      <div class="relative flex-1">
        <Search class="absolute left-3 top-1/2 transform -translate-y-1/2 h-4 w-4 text-gray-400" />
        <Input
          v-model="searchQuery"
          placeholder="Rechercher un projet..."
          class="pl-10 bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full"
        />
      </div>
      <Button
        variant="outline"
        class="rounded-full border-gray-200 hover:bg-gray-50"
        @click="toggleSort('name')"
      >
        <ArrowUpDown class="mr-2 h-4 w-4" />
        {{ sortField === 'name' ? (sortDirection === 'asc' ? 'A-Z' : 'Z-A') : 'Trier' }}
      </Button>
    </div>

    <div class="rounded-xl border border-gray-200 bg-white shadow-sm">
      <Table>
        <TableHeader>
          <TableRow class="bg-gray-50">
            <TableHead class="text-gray-600">Nom du projet</TableHead>
            <TableHead class="text-gray-600">Description</TableHead>
            <TableHead class="text-gray-600">Formulaires</TableHead>
            <TableHead class="text-right text-gray-600">Actions</TableHead>
          </TableRow>
        </TableHeader>
        <TableBody>
          <TableRow v-for="project in filteredAndSortedProjects" :key="project.id" class="hover:bg-gray-50">
            <TableCell class="text-gray-600">
              <div class="flex flex-col">
                <NuxtLink 
                  :to="`/organizations/${route.params.organizationId}/projects/${project.id}/forms`"
                  class="text-sm text-purple-900 hover:text-purple-900 font-semibold"
                >
                {{ project.name }}
                </NuxtLink>
              </div>
            </TableCell>
            <TableCell class="text-gray-600">
              <div v-if="project.description" class="max-w-md">
                <div v-if="project.description.length > 100" class="relative">
                  <div :class="{ 'line-clamp-2': !isExpanded[project.id] }">
                    {{ project.description }}
                  </div>
                  <button 
                    @click="toggleDescription(project.id)"
                    class="text-purple-900 hover:text-purple-800 text-sm mt-1"
                  >
                    {{ isExpanded[project.id] ? 'Voir moins' : 'Voir plus' }}
                  </button>
                </div>
                <div v-else>
                  {{ project.description }}
                </div>
              </div>
              <div v-else>-</div>
            </TableCell>
            <TableCell class="text-gray-600">
              {{ project.formCount || 0 }} formulaires
            </TableCell>
            <TableCell class="text-right">
              <div class="flex justify-end gap-2">
                <Button
                  variant="ghost"
                  size="icon"
                  class="rounded-full hover:bg-purple-50 hover:text-purple-900"
                  @click="navigateTo(`/organizations/${route.params.organizationId}/projects/${project.id}/details`)"
                >
                  <Eye class="h-4 w-4" />
                </Button>

                <Button
                  variant="ghost"
                  size="icon"
                  class="rounded-full hover:bg-purple-50 hover:text-purple-900"
                  @click="navigateTo(`/organizations/${route.params.organizationId}/projects/${project.id}/edit`)"
                >
                  <Edit class="h-4 w-4" />
                </Button>

                <Button
                  variant="ghost"
                  size="icon"
                  class="rounded-full hover:bg-red-50 hover:text-red-600"
                  @click="openDeleteDialog(project.id)"
                >
                  <Trash2 class="h-4 w-4" />
                </Button>
              </div>
            </TableCell>
          </TableRow>
        </TableBody>
      </Table>
    </div>

    <DialogComponent v-model="isDeleteDialogOpen">
      <div class="p-6">
        <h2 class="text-xl font-semibold text-gray-900">Supprimer le projet</h2>
        <p class="mt-2 text-gray-600">
          Êtes-vous sûr de vouloir supprimer ce projet ? Cette action est irréversible.
        </p>
        <div class="mt-6 flex justify-end gap-3">
          <Button 
            variant="outline" 
            @click="closeDeleteDialog" 
            :disabled="isDeleting"
            class="rounded-full border-gray-200 hover:bg-gray-50"
          >
            Annuler
          </Button>
          <Button 
            variant="destructive" 
            @click="deleteProject(projectToDelete || undefined)" 
            :disabled="isDeleting"
            class="rounded-full bg-red-600 hover:bg-red-700"
          >
            <Loader2 v-if="isDeleting" class="mr-2 h-4 w-4 animate-spin" />
            Supprimer
          </Button>
        </div>
      </div>
    </DialogComponent>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'
import { useRoute } from '#app'
import { useMetadataStore } from '~/stores/metadata'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table'
import { Plus, Search, ArrowUpDown, Eye, Trash2, Edit } from 'lucide-vue-next'
import { useApi } from '~/composables/useApi'
import { useMenuStore } from '~/stores/menu'
import DialogComponent from '@/components/ui/dialog/Dialog.vue'
import { Loader2 } from 'lucide-vue-next'
import { useOrganizationsStore } from '@/stores/organizations'
import { useRouter } from 'vue-router'

interface Project {
  id: string
  name: string
  createdAt: string
  organization: {
    id: string
  }
  formCount?: number
  description?: string
}

const route = useRoute()
const { organizationId } = route.params
const { $api } = useNuxtApp()
const menuStore = useMenuStore()
const metadataStore = useMetadataStore()
const { delete: del, get } = useApi()
const organizationsStore = useOrganizationsStore()
const router = useRouter()

const { data: projects, refresh } = await useAsyncData('projects', async () => {
  const response = await get(
    `${useRuntimeConfig().public.apiUrl}/v1/organizations/${organizationId}/projects`
  )
  return response.data
})

const searchQuery = ref('')
const sortField = ref('name')
const sortDirection = ref('asc')
const isDeleteDialogOpen = ref(false)
const projectToDelete = ref<string | null>(null)
const isDeleting = ref(false)
const isExpanded = ref<Record<string, boolean>>({})
const organization = ref<any>(null)

const filteredAndSortedProjects = computed(() => {
  let result = [...(projects.value || [])]
  
  if (searchQuery.value) {
    const query = searchQuery.value.toLowerCase()
    result = result.filter(project => 
      project.name?.toLowerCase().includes(query)
    )
  }
  
  if (sortField.value === 'name') {
    result.sort((a, b) => {
      const nameA = (a.name || '').toLowerCase()
      const nameB = (b.name || '').toLowerCase()
      return sortDirection.value === 'asc' ? nameA.localeCompare(nameB) : nameB.localeCompare(nameA)
    })
  }
  
  return result
})

const toggleSort = (field: string) => {
  if (sortField.value === field) {
    sortDirection.value = sortDirection.value === 'asc' ? 'desc' : 'asc'
  } else {
    sortField.value = field
    sortDirection.value = 'asc'
  }
}

const openDeleteDialog = (projectId: string) => {
  projectToDelete.value = projectId
  isDeleteDialogOpen.value = true
}

const closeDeleteDialog = () => {
  projectToDelete.value = null
  isDeleteDialogOpen.value = false
}

const deleteProject = async (projectId: string | undefined) => {
  if (!projectId) return
  try {
    isDeleting.value = true
    await del(
      `${useRuntimeConfig().public.apiUrl}/v1/organizations/${route.params.organizationId}/projects/${projectId}`,
      { headers: {} }
    )
    await refresh()
    closeDeleteDialog()
  } catch (error) {
    console.error('Error deleting project:', error)
  } finally {
    isDeleting.value = false
  }
}

const toggleDescription = (projectId: string) => {
  isExpanded.value[projectId] = !isExpanded.value[projectId]
}

const fetchOrganization = async () => {
  try {
    const url = `${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${organizationId}`
    const response = await get(url)
    organization.value = response.data
  } catch (e) {
    organization.value = null
  }
}

onMounted(async () => {
  menuStore.setBreadcrumbs([])
  await fetchOrganization()
  if (organization.value?.name) {
    menuStore.setBreadcrumbs([
      {
        title: organization.value.name,
        url: `/organizations/${organizationId}/details`,
      },
    ])
  }
})

// Rafraîchir les projets si l'organisation active change (ex: via la sidebar)
watch(
  () => organizationsStore.activeOrganization?.id,
  (newOrgId, oldOrgId) => {
    if (newOrgId && newOrgId !== organizationId) {
      // Naviguer vers la page projets de la nouvelle organisation sans hard refresh
      router.push(`/organizations/${newOrgId}/projects`)
      // OU, si on veut juste refresh (mais l'URL ne change pas):
      // refresh()
    }
  }
)
</script>
