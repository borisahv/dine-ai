<template>
  <div class="container mx-auto p-6">
    <div class="flex items-center justify-between mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Détails du projet</h1>
        <p class="text-gray-600 mt-1">Consultez les informations de votre projet</p>
      </div>
      <div class="flex gap-3">
        <Button
          variant="outline"
          class="rounded-full border-gray-200 hover:bg-gray-50"
          @click="router.push(`/organizations/${organizationId}/projects`)"
        >
          Retour à la liste
        </Button>
        <Button
          class="rounded-full bg-purple-900 hover:bg-purple-800 text-white"
          @click="router.push(`/organizations/${organizationId}/projects/${projectId}/edit`)"
        >
          <Edit class="mr-2 h-4 w-4" />
          Modifier
        </Button>
      </div>
    </div>

    <div class="bg-white rounded-lg shadow-sm border p-6">
      <div v-if="isLoading" class="flex items-center justify-center h-64">
        <Loader2 class="h-8 w-8 animate-spin text-gray-400" />
      </div>
      <div v-else-if="project" class="space-y-6">
        <div>
          <h2 class="text-lg font-semibold text-gray-900 mb-2">Informations générales</h2>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <Label class="text-gray-700">Nom du projet</Label>
              <div class="mt-1 text-purple-900 font-semibold">{{ project.name }}</div>
            </div>
            <div>
              <Label class="text-gray-700">Description</Label>
              <div class="mt-1 text-gray-500 text-sm">{{ project.description || '-' }}</div>
            </div>
            <div>
              <Label class="text-gray-700">Date de création</Label>
              <div class="mt-1 text-gray-500 text-sm">{{ formatDate(project.createdAt) }}</div>
            </div>
            <div>
              <Label class="text-gray-700">Nombre de formulaires</Label>
              <div class="mt-1 text-gray-500 text-sm">{{ project.formCount ?? '-' }}</div>
            </div>
          </div>
        </div>
      </div>
      <div v-else class="text-gray-500">Projet introuvable.</div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { Button } from '@/components/ui/button'
import { Label } from '@/components/ui/label'
import { Edit, Loader2 } from 'lucide-vue-next'
import { useApi } from '~/composables/useApi'
import { useMenuStore } from '~/stores/menu'

const route = useRoute()
const router = useRouter()
const $api = useApi()
const menuStore = useMenuStore()
menuStore.setBreadcrumbs([])

const organizationId = route.params.organizationId as string
const projectId = route.params.projectId as string

const isLoading = ref(true)
const project = ref<any>(null)

const fetchProject = async () => {
  try {
    isLoading.value = true
    const url = `${useRuntimeConfig().public.apiUrl}/v1/organizations/${organizationId}/projects/${projectId}`
    console.log('Fetching project with URL:', url)
    const response = await $api.get(url)
    console.log('Project API response:', response)
    project.value = response.data
  } catch (e) {
    console.error('Error fetching project:', e)
    project.value = null
  } finally {
    isLoading.value = false
  }
}

onMounted(async () => {
  await fetchProject()
  if (project.value?.name && project.value?.organization?.name) {
    menuStore.setBreadcrumbs([
      {
        title: project.value.organization.name,
        url: `/organizations/${project.value.organization.id}/details`,
      },
      {
        title: project.value.name,
        url: `/organizations/${project.value.organization.id}/projects/${projectId}/details`,
      },
    ])
  }
})

function formatDate(dateStr: string) {
  if (!dateStr) return '-'
  return new Date(dateStr).toLocaleDateString('fr-FR', { year: 'numeric', month: 'long', day: 'numeric' })
}
</script> 