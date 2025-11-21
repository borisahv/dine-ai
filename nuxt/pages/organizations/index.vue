<template>
  <div class="container mx-auto py-10">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Organisations</h1>
        <p class="text-gray-500">Gérez vos organisations et leurs projets</p>
      </div>
      <Button 
        variant="outline" 
        class="bg-purple-900 hover:bg-purple-800 text-white rounded-full px-6"
        @click="navigateTo('/organizations/new')"
      >
        <Plus class="mr-2 h-4 w-4" />
        Nouvelle organisation
      </Button>
    </div>

    <div class="flex items-center gap-4 mb-6">
      <div class="relative flex-1">
        <Search class="absolute left-3 top-1/2 transform -translate-y-1/2 h-4 w-4 text-gray-400" />
        <Input
          v-model="searchQuery"
          placeholder="Rechercher une organisation..."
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
            <TableHead class="text-gray-600">Nom</TableHead>
            <TableHead class="text-gray-600">Description</TableHead>
            <TableHead class="text-gray-600">Projets</TableHead>
            <TableHead class="text-right text-gray-600">Actions</TableHead>
          </TableRow>
        </TableHeader>
        <TableBody>
          <TableRow v-for="org in filteredAndSortedOrganizations" :key="org.id" class="hover:bg-gray-50">
            <TableCell class="text-gray-600">
              <NuxtLink 
                :to="`/organizations/${org.id}/projects`"
                class="text-sm text-purple-900 hover:text-purple-900 font-semibold"
                @click="setOrganization({ id: org.id!, name: org.name! })"
              >
                {{ org.name }}
              </NuxtLink>
            </TableCell>
            <TableCell class="text-gray-600">
              <div v-if="org.description" class="max-w-md">
                <div v-if="org.description.length > 100" class="relative">
                  <div v-if="org.id" :class="{ 'line-clamp-2': !isExpanded[org.id] }">
                    {{ org.description }}
                  </div>
                  <button 
                    v-if="org.id"
                    @click="toggleDescription(org.id)"
                    class="text-purple-900 hover:text-purple-800 text-sm mt-1"
                  >
                    {{ isExpanded[org.id] ? 'Voir moins' : 'Voir plus' }}
                  </button>
                </div>
                <div v-else>
                  {{ org.description }}
                </div>
              </div>
              <div v-else>-</div>
            </TableCell>
            <TableCell class="text-gray-600">
              {{ org.projectCount || 0 }} projets
            </TableCell>
            <TableCell class="text-right">
              <div v-if="org.id" class="flex justify-end gap-2">
                <Button
                  variant="ghost"
                  size="icon"
                  class="rounded-full hover:bg-purple-50 hover:text-purple-900"
                  @click="navigateTo(`/organizations/${org.id}/details`)">
                  <Eye class="h-4 w-4" />
                </Button>
                <Button
                  variant="ghost"
                  size="icon"
                  class="rounded-full hover:bg-purple-50 hover:text-purple-900"
                  @click="navigateTo(`/organizations/${org.id}/edit`)">
                  <Edit class="h-4 w-4" />
                </Button>
                <Button
                  variant="ghost"
                  size="icon"
                  class="rounded-full hover:bg-red-50 hover:text-red-600"
                  @click="openDeleteDialog(org.id)">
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
        <h2 class="text-xl font-semibold text-gray-900">Supprimer l'organisation</h2>
        <p class="mt-2 text-gray-600">
          Êtes-vous sûr de vouloir supprimer cette organisation ? Cette action est irréversible.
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
            @click="deleteOrganization(organizationToDelete || undefined)" 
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
import { ref, computed } from 'vue'
import { useRouter } from 'vue-router'
import { useMetadataStore } from '~/stores/metadata'
import { useOrganizationsStore } from '~/stores/organizations'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table'
import { Plus, Search, ArrowUpDown, Eye, Trash2, Edit, Loader2 } from 'lucide-vue-next'
import DialogComponent from '@/components/ui/dialog/Dialog.vue'
import { NuxtLink } from '#components'
import type { Organization } from '~/packages/api-client'

interface OrganizationWithCount extends Organization {
  description: string | null;
  projectCount: number;
}

const { $api } = useNuxtApp()
const { setOrganization } = useMetadataStore()
const router = useRouter()
const organizationsStore = useOrganizationsStore()

const { data: organizations, refresh } = await useAsyncData(
  'organizations',
  async () => {
    const response = await $api.v1OrganizationsGet()
    return response.data
  }
)

const searchQuery = ref('')
const sortField = ref('name')
const sortDirection = ref<'asc' | 'desc'>('asc')
const isDeleteDialogOpen = ref(false)
const organizationToDelete = ref<string | null>(null)
const isDeleting = ref(false)
const isExpanded = ref<Record<string, boolean>>({})

const filteredAndSortedOrganizations = computed(() => {
  if (!organizations.value || !Array.isArray(organizations.value)) return []
  
  let result: OrganizationWithCount[] = organizations.value as OrganizationWithCount[]

  if (searchQuery.value) {
    const query = searchQuery.value.toLowerCase()
    result = result.filter(org =>
      (org.name || '').toLowerCase().includes(query) ||
      (org.description || '').toLowerCase().includes(query)
    )
  }
  if (sortField.value) {
    result.sort((a, b) => {
      const aValue = a[sortField.value as keyof typeof a]
      const bValue = b[sortField.value as keyof typeof b]
      if (typeof aValue === 'string' && typeof bValue === 'string') {
        return sortDirection.value === 'asc' 
          ? aValue.localeCompare(bValue)
          : bValue.localeCompare(aValue)
      }
      return 0
    })
  }
  return result
})

function navigateTo(url: string) {
  router.push(url)
}

function toggleSort(field: string) {
  if (sortField.value === field) {
    sortDirection.value = sortDirection.value === 'asc' ? 'desc' : 'asc'
  } else {
    sortField.value = field
    sortDirection.value = 'asc'
  }
}

function toggleDescription(orgId: string) {
  if (orgId) {
    isExpanded.value[orgId] = !isExpanded.value[orgId]
  }
}

function openDeleteDialog(orgId: string) {
  if (orgId) {
    organizationToDelete.value = orgId
    isDeleteDialogOpen.value = true
  }
}

function closeDeleteDialog() {
  organizationToDelete.value = null
  isDeleteDialogOpen.value = false
}

async function deleteOrganization(orgId: string | undefined) {
  if (!orgId) return
  try {
    isDeleting.value = true
    const apiUrl = useRuntimeConfig().public.apiUrl || ''
    const token = (typeof window !== 'undefined') ? localStorage.getItem('token') : null
    await ($api as any).axios.delete(`${apiUrl}/v1/web/organizations/${orgId}`,
      token ? { headers: { Authorization: `Bearer ${token}` } } : undefined
    )
    isDeleteDialogOpen.value = false
    organizationToDelete.value = null
    await refresh()
    await organizationsStore.fetchOrganizations()
  } catch (error) {
    alert('Erreur lors de la suppression de l\'organisation. Vérifiez qu\'elle ne contient pas de projets ou de dépendances.');
    console.error('Error deleting organization:', error)
  } finally {
    isDeleting.value = false
  }
}
</script>
