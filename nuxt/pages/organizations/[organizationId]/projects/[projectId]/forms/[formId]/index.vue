<template>
  <div class="flex justify-between items-center mb-8">
    <h1 class="text-2xl font-bold">{{ form?.name }}</h1>
    <div class="flex gap-4">
      <Button 
        variant="outline"
        @click="navigateTo(`/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms`)"
      >
        Retour à la liste
      </Button>
      <Button 
        variant="outline"
        @click="navigateTo(`/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms/${route.params.formId}/responses`)"
      >
        Voir les réponses
      </Button>
      <Button @click="editForm">Modifier</Button>
    </div>
  </div>

  <div class="mt-8 space-y-6">
    <div v-for="field in form?.fields" :key="field.id" class="bg-white p-4 rounded border">
      <div class="flex items-center justify-between">
        <div class="flex items-center gap-2">
          <Icon :icon="getFieldIcon(field.type as FieldType)" class="text-xl text-gray-500" />
          <h3 class="text-lg font-medium">{{ field.name }}</h3>
        </div>
        <div class="flex items-center gap-2">
          <span class="text-sm text-gray-500">{{ getFieldTypeName(field.type as FieldType) }}</span>
          <span v-if="field.mandatory" class="text-sm text-red-500">*</span>
        </div>
      </div>

      <!-- Options pour les champs de type radio, checkbox et select -->
      <div v-if="field.type === 'radio' || field.type === 'checkbox' || field.type === 'select'" class="mt-4">
        <h4 class="text-sm font-medium mb-2">Options :</h4>
        <ul class="list-disc list-inside space-y-1">
          <li v-for="option in field.options || []" :key="option" class="text-gray-600">
            {{ option }}
          </li>
        </ul>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { Icon } from '@iconify/vue'
import { Button } from '@/components/ui/button'
import { useMetadataStore } from '~/stores/metadata'
import { ref, onMounted } from 'vue'

interface FormField {
  id: string
  name: string
  type: string
  mandatory: boolean
  options?: string[]
}

const route = useRoute()
const { organizationId, projectId, formId } = route.params
const { $api } = useNuxtApp()
const { setBreadcrumbs, setFormMenu } = useMenuStore()
const metadataStore = useMetadataStore()
const router = useRouter()

const organization = ref<any>(null)
const project = ref<any>(null)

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
const fetchProject = async () => {
  try {
    const url = `${useRuntimeConfig().public.apiUrl}/v1/organizations/${organizationId}/projects/${projectId}`
    const response = await $api.get(url)
    project.value = response.data
    metadataStore.setProject({ id: projectId, name: response.data.name })
  } catch (e) {
    project.value = null
  }
}

onMounted(async () => {
  await fetchOrganization()
  await fetchProject()
  while (!form.value?.name || !organization.value?.name || !project.value?.name) {
    await new Promise(resolve => setTimeout(resolve, 50))
  }
  setFormMenu(
    organizationId,
    organization.value.name,
    projectId,
    project.value.name,
    formId,
    form.value.name
  )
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
      title: form.value.name,
    },
  ])
})

const { data: form } = await useAsyncData(async () => {
  const response = await $api.v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet(
    organizationId as string,
    projectId as string,
    formId as string,
  )
  return response.data
})

const fieldTypes = [
  {
    type: 'text',
    name: 'Texte',
    icon: 'mdi:format-text',
  },
  {
    type: 'textarea',
    name: 'Zone de texte',
    icon: 'mdi:textarea',
  },
  {
    type: 'select',
    name: 'Liste déroulante',
    icon: 'mdi:menu-down',
  },
  {
    type: 'date',
    name: 'Date',
    icon: 'mdi:calendar',
  },
  {
    type: 'email',
    name: 'Email',
    icon: 'mdi:email-outline',
  },
  {
    type: 'number',
    name: 'Nombre',
    icon: 'mdi:numeric',
  },
  {
    type: 'checkbox',
    name: 'Case à cocher',
    icon: 'mdi:checkbox-marked',
  },
  {
    type: 'radio',
    name: 'Bouton radio',
    icon: 'mdi:radiobox-marked',
  },
  {
    type: 'file',
    name: 'Fichier',
    icon: 'mdi:file-upload',
  },
  {
    type: 'signature',
    name: 'Signature',
    icon: 'mdi:draw',
  },
] as const

type FieldType = typeof fieldTypes[number]['type']

function getFieldIcon(type: FieldType) {
  return fieldTypes.find(t => t.type === type)?.icon || ''
}

function getFieldTypeName(type: FieldType) {
  return fieldTypes.find(t => t.type === type)?.name || type
}

function editForm() {
  router.push(`/organizations/${route.params.organizationId}/projects/${route.params.projectId}/forms/${route.params.formId}/edit`)
}
</script> 