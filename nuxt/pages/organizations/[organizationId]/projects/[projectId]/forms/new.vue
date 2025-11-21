<template>
  <div class="container mx-auto py-10 bg-white">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Nouveau formulaire</h1>
        <p class="text-gray-500">Créez un nouveau formulaire pour votre projet</p>
      </div>
      <Button 
        variant="outline" 
        class="rounded-full border-gray-200 hover:bg-gray-50 text-purple-900"
        @click="navigateTo(`/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms`)"
      >
        Retour
      </Button>
    </div>

    <div class="rounded-xl border border-gray-200 bg-white shadow-sm p-6">
      <FormEditor
        :organization-id="route.params.organizationId as string"
        :project-id="route.params.projectId as string"
        @success="navigateTo(`/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms`)"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { useRoute } from 'vue-router'
import { Button } from '@/components/ui/button'
import FormEditor from '@/components/forms/FormEditor.vue'
import { ref, onMounted } from 'vue'
import { useMenuStore } from '~/stores/menu'
import { useApi } from '~/composables/useApi'

const route = useRoute()
const { setBreadcrumbs } = useMenuStore()
const $api = useApi()

const organizationId = route.params.organizationId as string
const projectId = route.params.projectId as string

const organization = ref<any>(null)
const project = ref<any>(null)

const fetchOrganization = async () => {
  try {
    const url = `${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${organizationId}`
    const response = await $api.get(url)
    organization.value = response.data
  } catch (e) {
    organization.value = null
  }
}
const fetchProject = async () => {
  try {
    const url = `${useRuntimeConfig().public.apiUrl}/v1/organizations/${organizationId}/projects/${projectId}`
    const response = await $api.get(url)
    project.value = response.data
  } catch (e) {
    project.value = null
  }
}

onMounted(async () => {
  await fetchOrganization()
  await fetchProject()
  while (!organization.value?.name || !project.value?.name) {
    await new Promise(resolve => setTimeout(resolve, 50))
  }
  setBreadcrumbs([
    {
      title: organization.value.name,
      url: `/organizations/${organizationId}/projects`,
    },
    {
      title: project.value.name,
      url: `/organizations/${organizationId}/projects/${projectId}/forms`,
    },
    {
      title: 'Nouveau formulaire',
    },
  ])
})
</script>

<style scoped>
.container {
  min-height: 100vh;
}

.rounded-xl {
  border-radius: 0.75rem;
}

.shadow-sm {
  box-shadow: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
}

.text-purple-900 {
  color: #3b0764;
}

.bg-white {
  background: #fff;
}
</style>
