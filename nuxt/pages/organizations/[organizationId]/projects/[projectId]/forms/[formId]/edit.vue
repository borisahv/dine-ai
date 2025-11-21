<template>
  <div class="container mx-auto p-6">
    <div class="flex items-center justify-between mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Modifier le formulaire</h1>
        <p class="text-gray-600 mt-1">Modifiez les détails de votre formulaire</p>
      </div>
      <Button
        variant="outline"
        class="rounded-full border-gray-200 hover:bg-gray-50"
        @click="router.push(`/organizations/${organizationId}/projects/${projectId}/forms`)"
      >
        Retour à la liste
      </Button>
    </div>

    <div class="bg-white rounded-lg shadow-sm border p-6">
      <div v-if="isLoading" class="flex items-center justify-center h-64">
        <Loader2 class="h-8 w-8 animate-spin text-gray-400" />
      </div>
      <FormEditor
        v-else-if="form.name"
        :organization-id="organizationId"
        :project-id="projectId"
        :form-id="formId"
        :initial-form="form"
        mode="edit"
      />
      <div v-else class="text-center text-gray-500">
        Aucune donnée trouvée
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useApi } from '~/composables/useApi'
import type { FormField, FormFieldType } from '~/types/Form'
import FormEditor from '~/components/forms/FormEditor.vue'
import { Loader2 } from 'lucide-vue-next'
import { useMenuStore } from '~/stores/menu'

type ConditionalOperator = 'equals' | 'notEquals' | 'contains' | 'greaterThan' | 'lessThan'

const route = useRoute()
const router = useRouter()
const $api = useApi()
const { setBreadcrumbs } = useMenuStore()

const organizationId = route.params.organizationId as string
const projectId = route.params.projectId as string
const formId = route.params.formId as string

const isLoading = ref(true)
const form = ref<{
  name: string
  description: string
  fields: FormField[]
}>({
  name: '',
  description: '',
  fields: []
})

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

const fetchForm = async () => {
  try {
    isLoading.value = true
    const response = await $api.get<{
      id: string
      name: string
      description: string
      fields: Array<{
        id: string
        name: string
        type: FormFieldType
        mandatory: boolean
        options?: string[]
        description?: string
        placeholder?: string
        helpText?: string
        validation?: {
          minLength?: number
          maxLength?: number
          min?: number
          max?: number
          pattern?: string
          customValidation?: string
        }
        allowFileUpload?: boolean
        allowedFileTypes?: string[]
        maxFileSize?: number
        isSignature?: boolean
        calculation?: {
          formula: string
          dependencies: string[]
        }
        defaultValue?: string
        style?: {
          width?: string
          height?: string
          color?: string
          backgroundColor?: string
          fontSize?: string
          customClass?: string
        }
        section?: string
        order?: number
        isConditional?: boolean
        conditionalLogic?: {
          fieldId: string
          operator: string
          value: string
        }
      }>
    }>(`${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${organizationId}/projects/${projectId}/forms/${formId}`)

    console.log('API Response:', response)
    if (response.data) {
      console.log('Form data structure:', response.data)
      form.value = {
        name: response.data.name || '',
        description: response.data.description || '',
        fields: response.data.fields.map(field => ({
          id: field.id,
          name: field.name,
          type: field.type,
          description: field.description || '',
          placeholder: field.placeholder || '',
          helpText: field.helpText || '',
          section: field.section || '',
          order: field.order || 0,
          isMandatory: field.mandatory,
          isConditional: field.isConditional || false,
          conditionalLogic: field.conditionalLogic || {
            fieldId: '',
            operator: 'equals',
            value: ''
          },
          validation: field.validation || {
            minLength: 0,
            maxLength: 0,
            min: 0,
            max: 0,
            pattern: '',
            customValidation: ''
          },
          allowFileUpload: field.allowFileUpload || false,
          allowedFileTypes: field.allowedFileTypes || [],
          maxFileSize: field.maxFileSize || 0,
          isSignature: field.isSignature || false,
          calculation: field.calculation || {
            formula: '',
            dependencies: []
          },
          defaultValue: field.defaultValue || '',
          style: field.style || {
            width: '',
            height: '',
            color: '',
            backgroundColor: '',
            fontSize: '',
            customClass: ''
          },
          options: field.options || []
        })) as any
      }
    }
  } catch (error) {
    console.error('Error fetching form:', error)
  } finally {
    isLoading.value = false
  }
}

onMounted(async () => {
  await fetchOrganization()
  await fetchProject()
  await fetchForm()
  while (!organization.value?.name || !project.value?.name || !form.value?.name) {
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
      title: form.value.name,
    },
  ])
})
</script> 