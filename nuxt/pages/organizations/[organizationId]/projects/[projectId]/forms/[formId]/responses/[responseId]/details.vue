<template>
  <div class="container mx-auto py-10">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Détail de la réponse</h1>
        <p class="text-gray-500">Consultez le détail d'une réponse au formulaire</p>
      </div>
      <Button 
        variant="outline" 
        class="rounded-full border-gray-200 hover:bg-gray-50"
        @click="router.push(`/organizations/${organizationId}/projects/${projectId}/forms/${formId}/responses`)"
      >
        Retour
      </Button>
    </div>

    <div v-if="isLoading" class="flex items-center justify-center h-64">
      <Loader2 class="h-8 w-8 animate-spin text-gray-400" />
    </div>
    <div v-else-if="response" class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm">
      <div class="mb-6 flex flex-col md:flex-row gap-4 md:gap-10">
        <div>
          <div class="text-gray-500 text-sm">Date de réponse</div>
          <div class="font-semibold text-purple-900">{{ formatDate(response.createdAt) }}</div>
        </div>
        <div>
          <div class="text-gray-500 text-sm">Répondant</div>
          <div class="font-semibold text-gray-900">{{ response.user ? `${response.user.firstName} ${response.user.lastName}` : 'Anonyme' }}</div>
        </div>
        <div>
          <div class="text-gray-500 text-sm">Statut</div>
          <Badge :variant="response.status === 'completed' ? 'default' : 'secondary'" class="rounded-full">
            {{ response.status === 'completed' ? 'Complété' : 'En cours' }}
          </Badge>
        </div>
      </div>
      <div>
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Valeurs des champs</h2>
        <div v-if="response.fields && response.fields.length > 0" class="space-y-4">
          <div v-for="field in response.fields" :key="field.id" class="p-4 border rounded-lg bg-gray-50">
            <div class="font-semibold text-purple-900">{{ field.name }}</div>
            <div class="text-gray-700 mt-1">
              <span v-if="(field.intValues && field.intValues.length > 0)">
                {{ field.intValues[0] }}
              </span>
              <span v-else-if="(field.textValues && field.textValues.length > 0)">
                {{ field.textValues[0] }}
              </span>
              <span v-else-if="(field.fileValues && field.fileValues.length > 0)">
                <a :href="field.fileValues[0]" target="_blank" class="text-blue-600 underline">Fichier</a>
              </span>
              <span v-else class="italic text-gray-400">Non renseigné</span>
            </div>
          </div>
        </div>
        <div v-else class="text-gray-500 italic">Aucune valeur saisie</div>
      </div>
    </div>
    <div v-else class="text-center text-gray-500">Aucune donnée trouvée</div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useApi } from '~/composables/useApi'
import { Button } from '@/components/ui/button'
import { Badge } from '@/components/ui/badge'
import { Loader2 } from 'lucide-vue-next'
import { useMenuStore } from '~/stores/menu'
import { useMetadataStore } from '~/stores/metadata'
import { format } from 'date-fns'
import { fr } from 'date-fns/locale'

const route = useRoute()
const router = useRouter()
const { get } = useApi()
const menuStore = useMenuStore()
const metadataStore = useMetadataStore()

const organizationId = route.params.organizationId as string
const projectId = route.params.projectId as string
const formId = route.params.formId as string
const responseId = route.params.responseId as string

const organization = ref<any>(null)
const project = ref<any>(null)
const form = ref<any>(null)
const response = ref<any>(null)
const isLoading = ref(true)

const fetchOrganization = async () => {
  try {
    const url = `/v1/web/organizations/${organizationId}`
    const res = await get(url)
    const data = res.data as any
    organization.value = data
    metadataStore.setOrganization({ id: organizationId, name: data.name })
  } catch (e) {
    organization.value = null
  }
}
const fetchProject = async () => {
  try {
    const url = `${useRuntimeConfig().public.apiUrl}/v1/organizations/${organizationId}/projects/${projectId}`
    const res = await get(url)
    const data = res.data as any
    project.value = data
    metadataStore.setProject({ id: projectId, name: data.name })
  } catch (e) {
    project.value = null
  }
}
const fetchForm = async () => {
  try {
    const url = `${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${organizationId}/projects/${projectId}/forms/${formId}`
    const res = await get(url)
    const data = res.data as any
    form.value = data
    metadataStore.setForm({ id: formId, name: data.name })
  } catch (e) {
    form.value = null
  }
}
const fetchResponse = async () => {
  try {
    const url = `${useRuntimeConfig().public.apiUrl}/v1/organizations/${organizationId}/projects/${projectId}/forms/${formId}/responses/${responseId}`
    const res = await get(url)
    response.value = res.data as any
  } catch (e) {
    response.value = null
  } finally {
    isLoading.value = false
  }
}

function formatDate(date: string) {
  return format(new Date(date), 'dd MMMM yyyy HH:mm', { locale: fr })
}

onMounted(async () => {
  menuStore.setBreadcrumbs([])
  await fetchOrganization()
  await fetchProject()
  await fetchForm()
  await fetchResponse()
  while (!form.value?.name || !organization.value?.name || !project.value?.name) {
    await new Promise(resolve => setTimeout(resolve, 50))
  }
  menuStore.setFormMenu(
    organizationId,
    organization.value.name,
    projectId,
    project.value.name,
    formId,
    form.value.name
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
      title: form.value.name,
      url: `/organizations/${organizationId}/projects/${projectId}/forms/${formId}/responses`,
    },
    {
      title: 'Réponse',
      url: `/organizations/${organizationId}/projects/${projectId}/forms/${formId}/responses/${responseId}`,
    },
  ])
})
</script> 