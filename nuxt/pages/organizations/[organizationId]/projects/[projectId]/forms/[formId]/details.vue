<template>
  <div class="container mx-auto p-6">
    <div class="flex items-center justify-between mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Détails du formulaire</h1>
        <p class="text-gray-600 mt-1">Consultez les détails de votre formulaire</p>
      </div>
      <div class="flex gap-3">
        <Button
          variant="outline"
          class="rounded-full border-gray-200 hover:bg-gray-50"
          @click="router.push(`/organizations/${organizationId}/projects/${projectId}/forms`)"
        >
          Retour à la liste
        </Button>
        <Button
          class="rounded-full bg-purple-900 hover:bg-purple-800 text-white"
          @click="router.push(`/organizations/${organizationId}/projects/${projectId}/forms/${formId}/edit`)"
        >
          <Edit class="mr-2 h-4 w-4" />
          Modifier
        </Button>
        <Button
          variant="outline"
          class="rounded-full border-blue-200 text-blue-700 hover:bg-blue-50"
          @click="router.push(`/organizations/${organizationId}/projects/${projectId}/forms/${formId}/responses`)"
        >
          Voir réponses
        </Button>
      </div>
    </div>

    <div class="bg-white rounded-lg shadow-sm border p-6">
      <div v-if="isLoading" class="flex items-center justify-center h-64">
        <Loader2 class="h-8 w-8 animate-spin text-gray-400" />
      </div>
      <div v-else-if="form.name" class="space-y-6">
        <div>
          <h2 class="text-lg font-semibold text-gray-900 mb-2">Informations générales</h2>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <Label class="text-gray-700">Nom du formulaire</Label>
              <div class="mt-1 text-purple-900 font-semibold">{{ form.name }}</div>
            </div>
            <div>
              <Label class="text-gray-700">Description</Label>
              <div class="mt-1 text-gray-500 text-sm">{{ form.description || '-' }}</div>
            </div>
          </div>
        </div>

        <div>
          <h2 class="text-lg font-semibold text-gray-900 mb-4">Champs du formulaire</h2>
          <div class="space-y-4">
            <div v-for="(field, index) in form.fields" :key="field.id" class="p-6 border rounded-lg bg-white shadow-sm hover:shadow-md transition-shadow">
              <div class="flex items-center justify-between mb-4">
                <div class="flex items-center gap-3">
                  <div class="w-8 h-8 bg-purple-100 rounded-full flex items-center justify-center">
                    <span class="text-purple-700 font-semibold text-sm">{{ index + 1 }}</span>
                  </div>
                  <div>
                    <h3 class="font-semibold text-gray-900">{{ field.name }}</h3>
                    <p class="text-sm text-gray-500">{{ fieldTypes.find(t => t.type === field.type)?.name || field.type }}</p>
                  </div>
                </div>
                <div class="flex items-center gap-2">
                  <Badge v-if="field.isMandatory" class="bg-red-50 text-red-700 border-red-200">
                    Obligatoire
                  </Badge>
                  <Badge class="bg-blue-50 text-blue-700 border-blue-200">
                    <component :is="fieldTypes.find(t => t.type === field.type)?.icon || Type" class="mr-1 h-3 w-3" />
                    {{ fieldTypes.find(t => t.type === field.type)?.name || field.type }}
                  </Badge>
                </div>
              </div>

              <div class="space-y-6">
                <!-- Section: Informations de base -->
                <div class="bg-gray-50 rounded-lg p-4">
                  <h4 class="text-sm font-semibold text-gray-700 mb-3 flex items-center gap-2">
                    <div class="w-2 h-2 bg-blue-500 rounded-full"></div>
                    Informations de base
                  </h4>
                  <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <div v-if="field.description">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Description</Label>
                      <div class="mt-1 text-gray-900">{{ field.description }}</div>
                    </div>
                    <div v-if="field.placeholder">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Placeholder</Label>
                      <div class="mt-1 text-gray-900 font-mono text-sm">{{ field.placeholder }}</div>
                    </div>
                    <div v-if="field.helpText">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Aide contextuelle</Label>
                      <div class="mt-1 text-gray-900">{{ field.helpText }}</div>
                    </div>
                    <div v-if="field.section">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Section</Label>
                      <div class="mt-1 text-gray-900">{{ field.section }}</div>
                    </div>
                    <div v-if="field.order !== undefined">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Ordre</Label>
                      <div class="mt-1 text-gray-900 font-semibold">{{ field.order }}</div>
                    </div>
                    <div v-if="field.defaultValue">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Valeur par défaut</Label>
                      <div class="mt-1 text-gray-900 font-mono text-sm">{{ field.defaultValue }}</div>
                    </div>
                  </div>
                </div>

                <!-- Section: Configuration avancée -->
                <div v-if="field.isConditional || field.isSignature || field.allowFileUpload" class="bg-orange-50 rounded-lg p-4">
                  <h4 class="text-sm font-semibold text-gray-700 mb-3 flex items-center gap-2">
                    <div class="w-2 h-2 bg-orange-500 rounded-full"></div>
                    Configuration avancée
                  </h4>
                  <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <div v-if="field.isConditional">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Champ conditionnel</Label>
                      <div class="mt-1 text-gray-900">
                        Dépend de: <span class="font-semibold">{{ getFieldName(field.conditionalLogic?.fieldId) }}</span>
                        <br><span class="text-sm text-gray-600">({{ field.conditionalLogic?.operator }} {{ field.conditionalLogic?.value }})</span>
                      </div>
                    </div>
                    <div v-if="field.isSignature">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Champ de signature</Label>
                      <div class="mt-1 text-gray-900">
                        <Badge class="bg-green-50 text-green-700 border-green-200">Activé</Badge>
                      </div>
                    </div>
                    <div v-if="field.allowFileUpload">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Upload de fichier</Label>
                      <div class="mt-1 text-gray-900">
                        <Badge class="bg-green-50 text-green-700 border-green-200">Autorisé</Badge>
                      </div>
                    </div>
                    <div v-if="field.allowedFileTypes && field.allowedFileTypes.length > 0">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Types autorisés</Label>
                      <div class="mt-1 text-gray-900">
                        <div class="flex flex-wrap gap-1">
                          <Badge v-for="type in field.allowedFileTypes" :key="type" class="bg-blue-50 text-blue-700 border-blue-200 text-xs">
                            {{ type }}
                          </Badge>
                        </div>
                      </div>
                    </div>
                    <div v-if="field.maxFileSize">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Taille max</Label>
                      <div class="mt-1 text-gray-900 font-semibold">{{ field.maxFileSize }} Mo</div>
                    </div>
                  </div>
                </div>

                <!-- Section: Validation et calculs -->
                <div v-if="field.validation || field.calculation" class="bg-purple-50 rounded-lg p-4">
                  <h4 class="text-sm font-semibold text-gray-700 mb-3 flex items-center gap-2">
                    <div class="w-2 h-2 bg-purple-500 rounded-full"></div>
                    Validation et calculs
                  </h4>
                  <div class="space-y-4">
                    <div v-if="field.calculation">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Calcul automatique</Label>
                      <div class="mt-2 bg-white p-3 rounded border">
                        <div class="font-mono text-sm text-purple-700">{{ field.calculation.formula }}</div>
                        <div v-if="field.calculation.dependencies && field.calculation.dependencies.length > 0" class="text-sm text-gray-600 mt-2">
                          Dépend de: <span class="font-semibold">{{ field.calculation.dependencies.join(', ') }}</span>
                        </div>
                      </div>
                    </div>

                    <div v-if="field.validation">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Règles de validation</Label>
                      <div class="mt-2 bg-white p-3 rounded border space-y-2">
                        <div v-if="field.validation.minLength" class="flex justify-between items-center">
                          <span class="text-sm text-gray-600">Longueur min:</span>
                          <span class="font-semibold text-purple-700">{{ field.validation.minLength }}</span>
                        </div>
                        <div v-if="field.validation.maxLength" class="flex justify-between items-center">
                          <span class="text-sm text-gray-600">Longueur max:</span>
                          <span class="font-semibold text-purple-700">{{ field.validation.maxLength }}</span>
                        </div>
                        <div v-if="field.validation.min" class="flex justify-between items-center">
                          <span class="text-sm text-gray-600">Valeur min:</span>
                          <span class="font-semibold text-purple-700">{{ field.validation.min }}</span>
                        </div>
                        <div v-if="field.validation.max" class="flex justify-between items-center">
                          <span class="text-sm text-gray-600">Valeur max:</span>
                          <span class="font-semibold text-purple-700">{{ field.validation.max }}</span>
                        </div>
                        <div v-if="field.validation.pattern" class="flex justify-between items-center">
                          <span class="text-sm text-gray-600">Pattern:</span>
                          <span class="font-mono text-xs text-purple-700">{{ field.validation.pattern }}</span>
                        </div>
                        <div v-if="field.validation.customValidation" class="flex justify-between items-center">
                          <span class="text-sm text-gray-600">Validation personnalisée:</span>
                          <span class="font-semibold text-purple-700">{{ field.validation.customValidation }}</span>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>

                <!-- Section: Styles -->
                <div v-if="field.style" class="bg-indigo-50 rounded-lg p-4">
                  <h4 class="text-sm font-semibold text-gray-700 mb-3 flex items-center gap-2">
                    <div class="w-2 h-2 bg-indigo-500 rounded-full"></div>
                    Styles personnalisés
                  </h4>
                  <div class="grid grid-cols-2 md:grid-cols-3 gap-4 bg-white p-3 rounded border">
                    <div v-if="field.style.width">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Largeur</Label>
                      <div class="mt-1 text-gray-900 text-sm font-mono">{{ field.style.width }}</div>
                    </div>
                    <div v-if="field.style.height">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Hauteur</Label>
                      <div class="mt-1 text-gray-900 text-sm font-mono">{{ field.style.height }}</div>
                    </div>
                    <div v-if="field.style.color">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Couleur</Label>
                      <div class="mt-1 text-gray-900 text-sm font-mono">{{ field.style.color }}</div>
                    </div>
                    <div v-if="field.style.backgroundColor">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Couleur de fond</Label>
                      <div class="mt-1 text-gray-900 text-sm font-mono">{{ field.style.backgroundColor }}</div>
                    </div>
                    <div v-if="field.style.fontSize">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Taille de police</Label>
                      <div class="mt-1 text-gray-900 text-sm font-mono">{{ field.style.fontSize }}</div>
                    </div>
                    <div v-if="field.style.customClass">
                      <Label class="text-gray-600 text-xs uppercase tracking-wide">Classe CSS</Label>
                      <div class="mt-1 text-gray-900 text-sm font-mono">{{ field.style.customClass }}</div>
                    </div>
                  </div>
                </div>

                <!-- Section: Options -->
                <div v-if="field.options && field.options.length > 0" class="bg-green-50 rounded-lg p-4">
                  <h4 class="text-sm font-semibold text-gray-700 mb-3 flex items-center gap-2">
                    <div class="w-2 h-2 bg-green-500 rounded-full"></div>
                    Options disponibles ({{ field.options.length }})
                  </h4>
                  <div class="bg-white p-3 rounded border">
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-2">
                      <div v-for="(option, idx) in field.options" :key="option.id || idx" class="flex items-center gap-2 p-2 bg-gray-50 rounded">
                        <div class="w-2 h-2 bg-green-500 rounded-full"></div>
                        <div class="text-gray-900 font-medium">
                          {{ option.label || option.value || option }}
                        </div>
                        <div v-if="option.value" class="text-gray-500 text-xs">({{ option.value }})</div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <div v-else class="text-center text-gray-500">
        Aucune donnée trouvée
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, watchEffect } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useApi } from '~/composables/useApi'
import type { FormField, FormFieldType } from '~/types/Form'
import { Loader2, Edit, Type, Hash, Mail, Phone, Calendar, Clock, ChevronDown, Circle, CheckSquare, Upload, PenTool } from 'lucide-vue-next'
import { useMenuStore } from '~/stores/menu'
import { useMetadataStore } from '~/stores/metadata'

const route = useRoute()
const router = useRouter()
const $api = useApi()
const menuStore = useMenuStore()
const metadataStore = useMetadataStore()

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

const fieldTypes = [
  { type: 'text', name: 'Texte', icon: Type },
  { type: 'textarea', name: 'Zone de texte', icon: Type },
  { type: 'number', name: 'Nombre', icon: Hash },
  { type: 'email', name: 'Email', icon: Mail },
  { type: 'tel', name: 'Téléphone', icon: Phone },
  { type: 'date', name: 'Date', icon: Calendar },
  { type: 'time', name: 'Heure', icon: Clock },
  { type: 'select', name: 'Liste déroulante', icon: ChevronDown },
  { type: 'radio', name: 'Boutons radio', icon: Circle },
  { type: 'checkbox', name: 'Cases à cocher', icon: CheckSquare },
  { type: 'file', name: 'Fichier', icon: Upload },
  { type: 'signature', name: 'Signature', icon: PenTool }
]

const getFieldName = (fieldId?: string) => {
  if (!fieldId) return '-'
  const field = form.value.fields.find(f => f.id === fieldId)
  return field ? field.name : '-'
}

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

const fetchForm = async () => {
  try {
    isLoading.value = true
    console.log('Fetching form with URL:', `${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${organizationId}/projects/${projectId}/forms/${formId}`)
    
    const response = await $api.get(`${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${organizationId}/projects/${projectId}/forms/${formId}`)
    const data = response.data as { name?: string; description?: string; fields?: any[] }
    if (data) {
      console.log('Form data structure:', data)
      console.log('Fields structure:', data.fields)
      console.log('First field details:', data.fields?.[0])
      
      form.value = {
        name: data.name || '',
        description: data.description || '',
        fields: data.fields || []
      }
      
      console.log('Form value after assignment:', form.value)
      console.log('Form fields after assignment:', form.value.fields)
      metadataStore.setForm({ id: formId, name: form.value.name })
    }
  } catch (error) {
    console.error('Error fetching form:', error)
  } finally {
    isLoading.value = false
  }
}

onMounted(async () => {
  menuStore.setBreadcrumbs([])
  await fetchOrganization()
  await fetchProject()
  await fetchForm()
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
      url: `/organizations/${organizationId}/projects/${projectId}/forms/${formId}/details`,
    },
  ])
})

watchEffect(() => {
  if (metadataStore.project?.name && form.value.name) {
    menuStore.setFormMenu(
      organizationId,
      metadataStore.organization?.name || '',
      projectId,
      metadataStore.project?.name || '',
      formId,
      form.value.name || 'Formulaire'
    )
  }
})
</script> 