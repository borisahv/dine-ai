<template>
  <div class="container mx-auto py-10">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Formulaires</h1>
        <p class="text-gray-500">Gérez les formulaires de votre projet <span class="text-purple-900 font-semibold">{{ metadataStore.project?.name }}</span></p>
      </div>
      <Button 
        class="bg-purple-900 hover:bg-purple-800 text-white rounded-full px-6"
        @click="navigateTo(`/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms/new`)"
      >
        <Plus class="mr-2 h-4 w-4" />
        Nouveau formulaire
      </Button>
    </div>

    <div class="flex items-center gap-4 mb-6">
      <div class="relative flex-1">
        <Search class="absolute left-3 top-1/2 transform -translate-y-1/2 h-4 w-4 text-gray-400" />
        <Input
          v-model="searchQuery"
          placeholder="Rechercher un formulaire..."
          class="pl-10 bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full"
        />
      </div>
      <Button
        variant="outline"
        class="rounded-full border-gray-200 hover:bg-gray-50"
        @click="toggleSort('createdAt')"
      >
        <ArrowUpDown class="mr-2 h-4 w-4" />
        {{ sortField === 'createdAt' ? (sortDirection === 'asc' ? 'Plus ancien' : 'Plus récent') : 'Trier' }}
      </Button>
    </div>

    <div class="rounded-xl border border-gray-200 bg-white shadow-sm">
      <Table>
        <TableHeader>
          <TableRow class="bg-gray-50">
            <TableHead class="text-gray-600">Nom</TableHead>
            <TableHead class="text-gray-600">Description</TableHead>
            <TableHead class="text-gray-600">Créé par</TableHead>
            <TableHead class="text-gray-600">Date de création</TableHead>
            <TableHead class="text-gray-600">Champs</TableHead>
            <TableHead class="text-gray-600">Réponses</TableHead>
            <TableHead class="text-right text-gray-600">Actions</TableHead>
          </TableRow>
        </TableHeader>
        <TableBody>
          <TableRow v-for="form in filteredAndSortedForms as EnrichedForm[]" :key="form.id" class="hover:bg-gray-50">
              <TableCell>
                <div class="font-medium text-gray-900">
                  <NuxtLink 
                    :to="`/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms/${form.id}/details`"
                    class="text-sm text-purple-900 hover:text-purple-900 font-semibold"
                    @click="metadataStore.setForm({ id: form.id, name: form.name })"
                  >
                    {{ form.name }}
                  </NuxtLink>
                </div>
              <div v-if="form.hasMandatoryFields" class="text-xs text-purple-900 mt-1">
                Contient des champs obligatoires
              </div>
            </TableCell>
            <TableCell class="text-gray-600">
              <div v-if="form.description" class="max-w-xs text-sm">
                <div v-if="form.description.length > 100" class="relative">
                  <div :class="{ 'line-clamp-2': !isExpanded[form.id] }">
                    {{ form.description }}
                  </div>
                  <button 
                    @click="toggleDescription(form.id)"
                    class="text-purple-900 hover:text-purple-800 text-sm mt-1"
                  >
                    {{ isExpanded[form.id] ? 'Voir moins' : 'Voir plus' }}
                  </button>
                </div>
                <div v-else>
                  {{ form.description }}
                </div>
              </div>
              <div v-else class="text-gray-400">-</div>
            </TableCell>
            <TableCell class="text-gray-600">
              {{ form.user ? `${form.user.firstName} ${form.user.lastName}` : '-' }}
            </TableCell>
            <TableCell class="text-gray-600">
              {{ format(new Date(form.createdAt), 'dd MMMM yyyy', { locale: fr }) }}
            </TableCell>
            <TableCell>
              <div class="flex items-center gap-2">
                <Badge variant="outline" class="bg-purple-50 text-purple-900 border-purple-200">
                  {{ form.fields?.length || 0 }}
                </Badge>
                <Tooltip v-if="form.fields?.length > 0">
                  <TooltipTrigger>
                    <Info class="h-4 w-4 text-gray-400" />
                  </TooltipTrigger>
                  <TooltipContent>
                    <div class="space-y-2 p-2">
                      <div v-for="field in form.fields" :key="field.id" class="flex items-center gap-2">
                        <span class="text-gray-700">{{ field.name }}</span>
                        <Badge v-if="field.mandatory" class="bg-purple-50 text-purple-900 border-purple-200">
                          Obligatoire
                        </Badge>
                      </div>
                    </div>
                  </TooltipContent>
                </Tooltip>
              </div>
            </TableCell>
            <TableCell>
              <Badge class="bg-gray-100 text-gray-700 border-gray-200">
                {{ form.responseCount }}
              </Badge>
            </TableCell>
            <TableCell class="text-right">
              <div class="flex justify-end gap-2">
                <Tooltip>
                  <TooltipTrigger asChild>
                    <Button
                      variant="ghost"
                      size="icon"
                      class="rounded-full hover:bg-purple-50 hover:text-purple-900"
                      @click="metadataStore.setForm({ id: form.id, name: form.name }); navigateTo(`/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms/${form.id}/details`)"
                    >
                      <Eye class="h-4 w-4" />
                    </Button>
                  </TooltipTrigger>
                  <TooltipContent>
                    <p>Voir les détails</p>
                  </TooltipContent>
                </Tooltip>

                <Tooltip>
                  <TooltipTrigger asChild>
                    <Button
                      variant="ghost"
                      size="icon"
                      class="rounded-full hover:bg-purple-50 hover:text-purple-900"
                      @click="navigateTo(`/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms/${form.id}/responses`)"
                    >
                      <Info class="h-4 w-4" />
                    </Button>
                  </TooltipTrigger>
                  <TooltipContent>
                    <p>Voir les réponses</p>
                  </TooltipContent>
                </Tooltip>

                <Tooltip>
                  <TooltipTrigger asChild>
                    <Button
                      variant="ghost"
                      size="icon"
                      class="rounded-full hover:bg-purple-50 hover:text-purple-900"
                      @click="navigateTo(`/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms/${form.id}/edit`)"
                    >
                      <Edit class="h-4 w-4" />
                    </Button>
                  </TooltipTrigger>
                  <TooltipContent>
                    <p>Modifier</p>
                  </TooltipContent>
                </Tooltip>

                <Tooltip>
                  <TooltipTrigger asChild>
                    <Button
                      variant="ghost"
                      size="icon"
                      class="rounded-full hover:bg-red-50 hover:text-red-600"
                      @click="openDeleteDialog(form.id)"
                    >
                      <Trash2 class="h-4 w-4" />
                    </Button>
                  </TooltipTrigger>
                  <TooltipContent>
                    <p>Supprimer</p>
                  </TooltipContent>
                </Tooltip>
              </div>
            </TableCell>
          </TableRow>
        </TableBody>
      </Table>
    </div>

    <DialogComponent v-model="isDeleteDialogOpen">
      <div class="p-6">
        <h2 class="text-xl font-semibold text-gray-900">Supprimer le formulaire</h2>
        <p class="mt-2 text-gray-600">
          Êtes-vous sûr de vouloir supprimer ce formulaire ? Cette action est irréversible.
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
            @click="deleteForm(formToDelete || undefined)" 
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
import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from '@/components/ui/table'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import {
  Tooltip,
  TooltipContent,
  TooltipTrigger,
} from '@/components/ui/tooltip'
import { useApi } from '~/composables/useApi'
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
} from '@/components/ui/dialog'
import {
  Loader2,
  Trash2,
  Plus,
  Edit,
  Info,
  AlertCircle,
  ArrowUpDown,
  Search,
  Eye,
} from 'lucide-vue-next'
import { Badge } from '@/components/ui/badge'
import { useMenuStore } from '~/stores/menu'
import { format } from 'date-fns'
import { fr } from 'date-fns/locale'
import DialogComponent from '@/components/ui/dialog/Dialog.vue'
import { NuxtLink } from '#components'
import { useMetadataStore } from '~/stores/metadata'

interface EnrichedForm {
  id: string
  name: string
  description: string | null
  createdAt: Date
  updatedAt: Date
  fields: Array<{
    id: string
    name: string
    type: string
    mandatory: boolean
  }>
  hasMandatoryFields: boolean
  responseCount: number
  user?: {
    firstName: string
    lastName: string
  }
}

const route = useRoute()
const { organizationId, projectId } = route.params
const { $api } = useNuxtApp()
const menuStore = useMenuStore()
const metadataStore = useMetadataStore()
const { delete: del, get } = useApi()

const isDeleteDialogOpen = ref(false)
const formToDelete = ref<string | null>(null)
const isDeleting = ref(false)
const searchQuery = ref('')
const sortField = ref<'name' | 'createdAt'>('createdAt')
const sortDirection = ref<'asc' | 'desc'>('desc')

// État pour l'expansion des descriptions
const isExpanded = ref<Record<string, boolean>>({})

const organization = ref<any>(null)
const project = ref<any>(null)

const fetchOrganization = async () => {
  try {
    const url = `${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${organizationId}`
    const response = await get(url)
    organization.value = response.data
  } catch (e) {
    organization.value = null
  }
}

const fetchProject = async () => {
  try {
    const url = `${useRuntimeConfig().public.apiUrl}/v1/organizations/${organizationId}/projects/${projectId}`
    const response = await get(url)
    project.value = response.data
  } catch (e) {
    project.value = null
  }
}

onMounted(async () => {
  menuStore.setBreadcrumbs([])
  await fetchOrganization()
  await fetchProject()
  if (organization.value?.name && project.value?.name) {
    menuStore.setBreadcrumbs([
      {
        title: organization.value.name,
        url: `/organizations/${organizationId}/details`,
      },
      {
        title: project.value.name,
        url: `/organizations/${organizationId}/projects/${projectId}/details`,
      },
    ])
  }
})

const { data: forms, refresh } = await useAsyncData<EnrichedForm[]>(async () => {
  const formsList = await get(
    `${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${organizationId}/projects/${projectId}/forms`
  ).then((response) => response.data as any[])

  // Récupérer les détails de chaque formulaire
  const formsWithDetails = await Promise.all(
    (formsList as any[]).map(async (form: any) => {
      const details = await get(
        `${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${organizationId}/projects/${projectId}/forms/${form.id}`
      ).then((response) => response.data as object)

      // Récupérer le nombre de réponses
      const responses = await get(
        `${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${organizationId}/projects/${projectId}/forms/${form.id}/responses`
      ).then((response) => response.data as any[])

      return {
        ...(form as object),
        ...(details as object),
        responseCount: Array.isArray(responses) ? responses.length : 0
      } as EnrichedForm
    })
  )

  return formsWithDetails
})

const filteredAndSortedForms = computed(() => {
  if (!forms.value) return []
  
  let result = [...forms.value]
  
  // Apply search filter
  if (searchQuery.value) {
    const query = searchQuery.value.toLowerCase()
    result = result.filter(form => 
      form.name.toLowerCase().includes(query) ||
      form.description?.toLowerCase().includes(query) ||
      form.user?.firstName.toLowerCase().includes(query) ||
      form.user?.lastName.toLowerCase().includes(query)
    )
  }
  
  // Apply sorting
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

const toggleSort = (field: 'name' | 'createdAt') => {
  if (sortField.value === field) {
    sortDirection.value = sortDirection.value === 'asc' ? 'desc' : 'asc'
  } else {
    sortField.value = field
    sortDirection.value = 'desc'
  }
}

const openDeleteDialog = (formId: string) => {
  formToDelete.value = formId
  isDeleteDialogOpen.value = true
}

const closeDeleteDialog = () => {
  formToDelete.value = null
  isDeleteDialogOpen.value = false
}

const toggleDescription = (formId: string) => {
  isExpanded.value[formId] = !isExpanded.value[formId]
}

const hasMandatoryFields = computed(() => {
  return filteredAndSortedForms.value?.some((form) =>
    form.fields.some((f: { mandatory: boolean }) => f.mandatory)
  ) ?? false
})

const deleteForm = async (formId: string | undefined) => {
  if (!formId) return
  try {
    isDeleting.value = true
    await del(
      `${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms/${formId}`,
      { body: JSON.stringify({}) }
    )
    await refresh()
    closeDeleteDialog()
  } catch (error) {
    console.error('Error deleting form:', error)
  } finally {
    isDeleting.value = false
  }
}
</script>


