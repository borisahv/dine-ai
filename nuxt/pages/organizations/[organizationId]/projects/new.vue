<template>
  <div class="container mx-auto py-10">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Nouveau projet</h1>
        <p class="text-gray-500">Créez un nouveau projet</p>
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
              Créer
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

const route = useRoute()
const { organizationId } = route.params
const { $api } = useNuxtApp()
const { setBreadcrumbs } = useMenuStore()
const metadataStore = useMetadataStore()

const name = ref('')
const description = ref('')
const isSubmitting = ref(false)
const organization = ref<any>(null)
const createdProjectId = ref<string | null>(null)

const fetchOrganization = async () => {
  try {
    const url = `${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${organizationId}`
    const response = await $api.get(url)
    organization.value = response.data
    metadataStore.setOrganization({ id: organizationId, name: response.data.name })
  } catch (e) {
    organization.value = null
  }
}

onMounted(async () => {
  await fetchOrganization()
  setBreadcrumbs([
    {
      title: 'Organisations',
      url: `/organizations`,
    },
    {
      title: organization.value?.name ?? '',
      url: `/organizations/${organizationId}/projects`,
    },
    {
      title: 'Projets',
      url: `/organizations/${organizationId}/projects`,
    },
    {
      title: 'Nouveau projet',
    },
  ])
})

const submit = async () => {
  if (!name.value) return
  try {
    isSubmitting.value = true
    const response = await $api.v1OrganizationsOrganizationIdProjectsPost(organizationId as string, {
      name: name.value,
      description: description.value || undefined
    })
    createdProjectId.value = response.data?.id || null
    if (createdProjectId.value && typeof createdProjectId.value === 'string') {
      navigateTo(`/organizations/${organizationId}/projects/${createdProjectId.value}/details`)
    } else {
      navigateTo(`/organizations/${organizationId}/projects`)
    }
  } catch (error) {
    console.error('Error creating project:', error)
  } finally {
    isSubmitting.value = false
  }
}
</script>
