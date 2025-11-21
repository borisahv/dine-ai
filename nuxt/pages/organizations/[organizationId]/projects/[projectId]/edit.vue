<template>
  <div class="container mx-auto py-10">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Modifier le projet</h1>
        <p class="text-gray-500">Modifiez les informations de votre projet</p>
      </div>
      <Button 
        variant="outline" 
        class="rounded-full border-gray-200 hover:bg-gray-50"
        @click="navigateTo(`/organizations/${route.params.organizationId}/projects`)"
      >
        Retour
      </Button>
    </div>

    <div class="max-w-2xl mx-auto">
      <div class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm">
        <form @submit.prevent="submit" class="space-y-6">
          <div>
            <Label for="name">Nom du projet</Label>
            <Input
              id="name"
              v-model="name"
              placeholder="Entrez le nom du projet"
              class="mt-1 rounded-full"
            />
          </div>

          <div>
            <Label for="description">Description</Label>
            <Textarea
              id="description"
              v-model="description"
              placeholder="Entrez la description du projet"
              class="mt-1 rounded-lg"
            />
          </div>

          <div class="flex justify-end gap-3">
            <Button
              type="button"
              variant="outline"
              class="rounded-full border-gray-200 hover:bg-gray-50"
              @click="navigateTo(`/organizations/${route.params.organizationId}/projects`)"
            >
              Annuler
            </Button>
            <Button
              type="submit"
              class="rounded-full bg-purple-900 hover:bg-purple-800 text-white"
              :disabled="isSubmitting"
            >
              <Loader2 v-if="isSubmitting" class="mr-2 h-4 w-4 animate-spin" />
              Enregistrer
            </Button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { Textarea } from '@/components/ui/textarea'
import { Loader2 } from 'lucide-vue-next'
import { useMetadataStore } from '~/stores/metadata'
import { useMenuStore } from '~/stores/menu'
import { useApi } from '~/composables/useApi'

interface Project {
  id: string
  name: string
  description: string | null
  createdAt: string
  organization: {
    id: string
  }
  formCount?: number
}

const route = useRoute()
const { organizationId, projectId } = route.params
const { $api } = useNuxtApp()
const { setBreadcrumbs } = useMenuStore()
const metadataStore = useMetadataStore()
const { get, put } = useApi()

const name = ref('')
const description = ref<string | null>('')
const isSubmitting = ref(false)
const organization = ref<any>(null)

const fetchProjectAndOrg = async () => {
  try {
    const response = await get<Project>(
      `${useRuntimeConfig().public.apiUrl}/v1/organizations/${organizationId}/projects/${projectId}`
    )
    if (response.data) {
      name.value = response.data.name ?? ''
      description.value = response.data.description ?? ''
      organization.value = response.data.organization
      metadataStore.setOrganization({ id: response.data.organization.id, name: response.data.organization.name })
    }
  } catch (error) {
    console.error('Error fetching project:', error)
  }
}

onMounted(async () => {
  await fetchProjectAndOrg()
  while (!organization.value || !organization.value.name || !name.value) {
    await new Promise(resolve => setTimeout(resolve, 50))
  }
  setBreadcrumbs([
   
    {
      title: organization.value && typeof organization.value.name === 'string' ? organization.value.name : '',
      url: `/organizations/${organizationId}/projects`,
    },
   
    {
      title: name.value ?? '',
      url: `/organizations/${organizationId}/projects/${projectId}/details`,
    },
    {
      title: 'Modifier le projet',
    },
  ])
})

const submit = async () => {
  if (!name.value) return

  try {
    isSubmitting.value = true
    const requestBody = { 
      name: name.value,
      description: description.value
    }
    
    const response = await put(
      `${useRuntimeConfig().public.apiUrl}/v1/organizations/${organizationId}/projects/${projectId}`,
      requestBody
    )
    navigateTo(`/organizations/${organizationId}/projects`)
  } catch (error) {
    console.error('Error updating project:', error)
  } finally {
    isSubmitting.value = false
  }
}
</script> 