<template>
  <div class="container mx-auto py-10">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Réponses au formulaire</h1>
        <p class="text-gray-500">Consultez les réponses reçues pour ce formulaire</p>
      </div>
      <Button 
        variant="outline" 
        class="rounded-full border-gray-200 hover:bg-gray-50"
        @click="navigateTo(`/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms`)"
      >
        Retour
      </Button>
    </div>

    <div class="flex items-center gap-4 mb-6">
      <div class="relative flex-1">
        <Search class="absolute left-3 top-1/2 transform -translate-y-1/2 h-4 w-4 text-gray-400" />
        <Input
          v-model="searchQuery"
          placeholder="Rechercher une réponse..."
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
            <TableHead class="text-gray-600">Date de réponse</TableHead>
            <TableHead class="text-gray-600">Répondant</TableHead>
            <TableHead class="text-gray-600">Statut</TableHead>
            <TableHead class="text-gray-600">Champs renseigné</TableHead>
            <TableHead class="text-right text-gray-600">Actions</TableHead>
          </TableRow>
        </TableHeader>
        <TableBody>
          <TableRow v-for="response in filteredAndSortedResponses" :key="response.id" class="hover:bg-gray-50">
            <TableCell class="text-gray-600">
              {{ format(new Date(response.createdAt), 'dd MMMM yyyy HH:mm', { locale: fr }) }}
            </TableCell>
            <TableCell class="text-gray-600">
              {{ response.user ? `${response.user.firstName} ${response.user.lastName}` : 'Anonyme' }}
            </TableCell>
            <TableCell>
              <Badge :variant="response.status === 'completed' ? 'default' : 'secondary'" class="rounded-full">
                {{ response.status === 'completed' ? 'Complété' : 'En cours' }}
              </Badge>
            </TableCell>
            <TableCell>
              <div class="flex items-center gap-2">
                <Badge variant="outline" class="bg-purple-50 text-purple-900 border-purple-200">
                  {{ countFilledFields(response) }}
                </Badge>
                <Tooltip v-if="formData?.fields && formData.fields.length > 0">
                  <TooltipTrigger>
                    <Info class="h-4 w-4 text-gray-400" />
                  </TooltipTrigger>
                  <TooltipContent>
                    <div class="space-y-2 p-2 min-w-[220px]">
                      <div v-for="field in (formData?.fields || []) as FormField[]" :key="field.id" class="flex flex-col gap-1">
                        <span class="text-gray-700 font-medium">{{ field.name }}</span>
                        <span class="text-gray-600 text-xs">
                          <template v-if="getResponseFieldValue(response, field)">
                            {{ getResponseFieldValue(response, field) }}
                          </template>
                          <template v-else>
                            <span class="italic text-gray-400">Non renseigné</span>
                          </template>
                        </span>
                      </div>
                    </div>
                  </TooltipContent>
                </Tooltip>
              </div>
              <pre class="text-xs text-gray-400 mt-1">{{ JSON.stringify(response.fields, null, 2) }}</pre>
            </TableCell>
            <TableCell class="text-right">
              <div class="flex justify-end gap-2">
                <Button
                  variant="ghost"
                  size="icon"
                  class="rounded-full hover:bg-purple-50 hover:text-purple-900"
                  @click="navigateTo(`/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms/${route.params.formId}/responses/${response.id}/details`)"
                >
                  <Eye class="h-4 w-4" />
                </Button>

                <Button
                  variant="ghost"
                  size="icon"
                  class="rounded-full hover:bg-red-50 hover:text-red-600"
                  @click="deleteResponse(response.id)"
                >
                  <Trash2 class="h-4 w-4" />
                </Button>
              </div>
            </TableCell>
          </TableRow>
        </TableBody>
      </Table>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRuntimeConfig } from '#app'
import { useApi } from '~/composables/useApi'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Badge } from '@/components/ui/badge'
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table'
import { format } from 'date-fns'
import { fr } from 'date-fns/locale'
import { Loader2, Search, ArrowUpDown, Eye, Trash2, Info } from 'lucide-vue-next'
import { useMenuStore } from '~/stores/menu'
import { useMetadataStore } from '~/stores/metadata'
import { useRouter } from 'vue-router'
import { Tooltip, TooltipContent, TooltipTrigger } from '@/components/ui/tooltip'

const route = useRoute()
const config = useRuntimeConfig()
const { get } = useApi()
const menuStore = useMenuStore()
const metadataStore = useMetadataStore()
const router = useRouter()

interface ResponseField {
  id: string
  intValues?: number[]
  textValues?: string[]
  fileValues?: string[]
}

interface FormField {
  id: string
  name: string
}

interface Form {
  id: string
  fields: FormField[]
}

interface FormResponse {
  id: string
  createdAt: string
  status: 'completed' | 'in_progress'
  user?: {
    firstName: string
    lastName: string
  }
  fields?: ResponseField[]
  detailedFields?: ResponseField[]
}

const responses = ref<FormResponse[]>([])
const searchQuery = ref('')
const sortField = ref('createdAt')
const sortDirection = ref('desc')
const isDeleting = ref(false)

const organizationId = route.params.organizationId as string
const projectId = route.params.projectId as string
const formId = route.params.formId as string

const organization = ref<any>(null)
const project = ref<any>(null)
const formData = ref<Form | null>(null)

const fetchOrganization = async () => {
  try {
    const url = `${config.public.apiUrl}/v1/web/organizations/${organizationId}`
    const response = await get(url)
    const data = response.data as any
    organization.value = data
    metadataStore.setOrganization({ id: organizationId, name: data.name })
  } catch (e) {
    organization.value = null
  }
}
const fetchProject = async () => {
  try {
    const url = `${config.public.apiUrl}/v1/organizations/${organizationId}/projects/${projectId}`
    const response = await get(url)
    const data = response.data as any
    project.value = data
    metadataStore.setProject({ id: projectId, name: data.name })
  } catch (e) {
    project.value = null
  }
}
const fetchForm = async () => {
  try {
    const url = `${config.public.apiUrl}/v1/web/organizations/${organizationId}/projects/${projectId}/forms/${formId}`
    const response = await get(url)
    const data = response.data as any
    formData.value = data
    metadataStore.setForm({ id: formId, name: data.name })
  } catch (e) {
    formData.value = null
  }
}

onMounted(async () => {
  menuStore.setBreadcrumbs([])
  await fetchOrganization()
  await fetchProject()
  await fetchForm()
  while (!formData.value?.name || !organization.value?.name || !project.value?.name) {
    await new Promise(resolve => setTimeout(resolve, 50))
  }
  menuStore.setFormMenu(
    organizationId,
    organization.value.name,
    projectId,
    project.value.name,
    formId,
    formData.value.name
  )
  menuStore.setBreadcrumbs([
    {
      title: organization.value.name,
      url: `/organizations/${organizationId}/projects`,
    },
    {
      title: project.value.name,
      url: `/organizations/${organizationId}/projects/${projectId}/forms`,
    },
    {
      title: formData.value.name,
      url: `/organizations/${organizationId}/projects/${projectId}/forms/${formId}/responses`,
    },
  ])
  loadResponses()
})

// Fetch des détails pour chaque réponse
async function fetchResponseDetailsForList() {
  if (!responses.value.length) return
  const { get } = useApi()
  const organizationId = route.params.organizationId as string
  const projectId = route.params.projectId as string
  const formId = route.params.formId as string

  await Promise.all(responses.value.map(async (response) => {
    try {
      const url = `${useRuntimeConfig().public.apiUrl}/v1/organizations/${organizationId}/projects/${projectId}/forms/${formId}/responses/${response.id}`
      const res = await get(url)
      response.detailedFields = res.data?.fields || []
    } catch (e) {
      response.detailedFields = []
    }
  }))
}

// Charger les réponses + détails
const loadResponses = async () => {
  try {
    const result = await get<FormResponse[]>(
      `${config.public.apiUrl}/v1/web/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms/${route.params.formId}/responses`
    )
    if (result.data) {
      responses.value = result.data
      await fetchResponseDetailsForList()
    }
  } catch (error) {
    console.error('Error loading responses:', error)
  }
}

const filteredAndSortedResponses = computed<FormResponse[]>(() => {
  let result = [...responses.value]
  
  if (searchQuery.value) {
    const query = searchQuery.value.toLowerCase()
    result = result.filter(response => 
      response.user?.firstName.toLowerCase().includes(query) ||
      response.user?.lastName.toLowerCase().includes(query)
    )
  }
  
  if (sortField.value === 'createdAt') {
    result.sort((a, b) => {
      const dateA = new Date(a.createdAt).getTime()
      const dateB = new Date(b.createdAt).getTime()
      return sortDirection.value === 'asc' ? dateA - dateB : dateB - dateA
    })
  }
  
  return result
})

const toggleSort = (field: string) => {
  if (sortField.value === field) {
    sortDirection.value = sortDirection.value === 'asc' ? 'desc' : 'asc'
  } else {
    sortField.value = field
    sortDirection.value = 'desc'
  }
}

const deleteResponse = async (responseId: string) => {
  if (!confirm('Êtes-vous sûr de vouloir supprimer cette réponse ? Cette action est irréversible.')) {
    return
  }
  
  try {
    isDeleting.value = true
    await get<void>(
      `${config.public.apiUrl}/v1/web/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms/${route.params.formId}/responses/${responseId}`,
      { method: 'DELETE' }
    )
    await loadResponses()
  } catch (error) {
    console.error('Error deleting response:', error)
  } finally {
    isDeleting.value = false
  }
}

function countFilledFields(response: FormResponse): number {
  if (!formData.value?.fields) return 0
  if (!response.detailedFields) return 0
  return formData.value.fields.filter(field => {
    const respField = response.detailedFields?.find(f => f.id === field.id)
    return respField && (
      (respField.intValues && respField.intValues.length > 0) ||
      (respField.textValues && respField.textValues.length > 0) ||
      (respField.fileValues && respField.fileValues.length > 0)
    )
  }).length
}

function getResponseFieldValue(response: FormResponse, field: FormField): string {
  const fields = response.detailedFields || response.fields
  if (!fields) return ''
  const respField = fields.find(f => f.id === field.id)
  if (!respField) return ''
  if (respField.intValues && respField.intValues.length > 0) return respField.intValues.join(', ')
  if (respField.textValues && respField.textValues.length > 0) return respField.textValues.join(', ')
  if (respField.fileValues && respField.fileValues.length > 0) return 'Fichier'
  return ''
}
</script>
