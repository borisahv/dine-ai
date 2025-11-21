<template>
  <div class="container mx-auto p-6">
    <div class="flex items-center justify-between mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Détails de l'organisation</h1>
        <p class="text-gray-600 mt-1">Consultez les informations de votre organisation</p>
      </div>
      <div class="flex gap-3">
        <Button
          variant="outline"
          class="rounded-full border-gray-200 hover:bg-gray-50"
          @click="router.push('/organizations')"
        >
          Retour à la liste
        </Button>
        <Button
          class="rounded-full bg-purple-900 hover:bg-purple-800 text-white"
          @click="router.push(`/organizations/${organizationId}/edit`)"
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
      <div v-else-if="organization" class="space-y-6">
        <div>
          <h2 class="text-lg font-semibold text-gray-900 mb-2">Informations générales</h2>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <Label class="text-gray-700">Nom de l'organisation</Label>
              <div class="mt-1 text-purple-900 font-semibold">{{ organization.name }}</div>
            </div>
            <div>
              <Label class="text-gray-700">Description</Label>
              <div class="mt-1 text-gray-500 text-sm">{{ organization.description || '-' }}</div>
            </div>
            <div>
              <Label class="text-gray-700">Date de création</Label>
              <div class="mt-1 text-gray-500 text-sm">{{ formatDate(organization.createdAt) }}</div>
            </div>
            <div>
              <Label class="text-gray-700">Nombre de projets</Label>
              <div class="mt-1 text-gray-500 text-sm">{{ organization.projectCount ?? '-' }}</div>
            </div>
          </div>
        </div>
      </div>
      <div v-else class="text-gray-500">Organisation introuvable.</div>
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

const organizationId = route.params.organizationId as string

const isLoading = ref(true)
const organization = ref<any>(null)

const fetchOrganization = async () => {
  try {
    isLoading.value = true
    const url = `${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${organizationId}`
    console.log('Fetching organization with URL:', url)
    const response = await $api.get(url)
    console.log('Organization API response:', response)
    organization.value = response.data
  } catch (e) {
    console.error('Error fetching organization:', e)
    organization.value = null
  } finally {
    isLoading.value = false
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

function formatDate(dateStr: string) {
  if (!dateStr) return '-'
  return new Date(dateStr).toLocaleDateString('fr-FR', { year: 'numeric', month: 'long', day: 'numeric' })
}
</script> 