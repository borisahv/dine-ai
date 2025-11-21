<template>
  <div class="space-y-6">
   

    <div class="space-y-4">
      <div>
        <Label for="name" class="text-gray-700">Nom du formulaire</Label>
        <Input
          id="name"
          v-model="form.name"
          placeholder="Entrez le nom du formulaire"
          class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full"
        />
      </div>

      <div>
        <Label for="description" class="text-gray-700">Description du formulaire</Label>
        <Textarea
          id="description"
          v-model="form.description"
          placeholder="Entrez une description du formulaire"
          class="w-full bg-white border border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full min-h-[80px] resize-y mt-1"
        />
      </div>

      <div class="space-y-4">
        <div class="flex items-center justify-between mb-4">
          <h2 class="text-lg font-semibold text-gray-900">Champs du formulaire</h2>
          <h2 class="text-lg font-semibold text-gray-900">Ajouter un champ</h2>
        </div>

        <div class="flex gap-6">
          <div class="flex-1">
            <draggable
              v-model="form.fields"
              item-key="id"
              handle=".drag-handle"
              class="space-y-4"
            >
              <template #item="{ element: field, index }">
                <div>
                  <div class="p-4 border rounded-lg space-y-4 bg-white shadow-sm">
                    <div class="flex items-center justify-between">
                      <div class="flex items-center gap-2">
                        <Icon icon="mdi:drag" class="drag-handle cursor-move text-gray-400 hover:text-gray-600" />
                        <h3 class="font-medium text-gray-900">Champ {{ index + 1 }}</h3>
                      </div>
                      <div class="cursor-pointer" @click="removeField(index)">
                        <Icon icon="mdi:trash-can-outline" class="text-3xl text-gray-500 hover:text-red-500 transition-colors" />
                      </div>
                    </div>

                    <div class="grid grid-cols-2 gap-4">
                      <div>
                        <Label class="text-gray-700">Nom du champ</Label>
                        <Input v-model="field.name" placeholder="Entrez le nom du champ" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                      </div>

                      <div>
                        <Label class="text-gray-700">Type de champ</Label>
                        <Select v-model="field.type">
                          <SelectTrigger class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full">
                            <SelectValue>
                              <div class="flex items-center gap-2">
                                <Icon :icon="fieldTypes.find(t => t.type === field.type)?.icon || 'mdi:help'" class="text-xl" />
                                <span>{{ fieldTypes.find(t => t.type === field.type)?.name || field.type }}</span>
                              </div>
                            </SelectValue>
                          </SelectTrigger>
                          <SelectContent>
                            <SelectItem v-for="type in fieldTypes" :key="type.type" :value="type.type">
                              <div class="flex items-center gap-2">
                                <Icon :icon="type.icon" class="text-xl" />
                                <span>{{ type.name }}</span>
                              </div>
                            </SelectItem>
                          </SelectContent>
                        </Select>
                      </div>

                      <div class="flex items-center space-x-2">
                        <label class="flex items-center cursor-pointer select-none">
                          <input
                            type="checkbox"
                            v-model="field.isMandatory"
                            class="rounded-full border-2 border-purple-400 text-purple-900 focus:ring-purple-900 w-4 h-4 accent-purple-700 cursor-pointer"
                          />
                          <span class="ml-2 text-gray-700 text-sm">Obligatoire</span>
                        </label>
                      </div>

                      <div
                        v-if="['select', 'radio', 'checkbox'].includes(field.type)"
                        class="col-span-2 space-y-4"
                      >
                        <div
                          v-for="(option, idx) in field.options"
                          :key="option.id"
                          class="flex items-center gap-2"
                        >
                          <input
                            type="text"
                            v-model="option.label"
                            placeholder="Libellé de l'option"
                            class="flex-1 rounded-full border-gray-200 shadow-sm focus:border-purple-900 focus:ring-purple-900"
                          />
                          <input
                            type="text"
                            v-model="option.value"
                            placeholder="Valeur de l'option"
                            class="flex-1 rounded-full border-gray-200 shadow-sm focus:border-purple-900 focus:ring-purple-900"
                          />
                          <Button
                            variant="outline"
                            size="sm"
                            @click="removeOption(field, idx)"
                            class="rounded-full border-gray-200 hover:bg-gray-50"
                          >
                            Supprimer
                          </Button>
                        </div>
                        <Button
                          variant="outline"
                          size="sm"
                          @click="addOption(field)"
                          class="rounded-full border-gray-200 hover:bg-gray-50"
                        >
                          Ajouter une option
                        </Button>
                      </div>

                      <div class="col-span-2">
                        <Button
                          variant="outline"
                          class="w-full rounded-full border-gray-200 hover:bg-gray-50"
                          @click="field.showAdvanced = !field.showAdvanced"
                        >
                          {{ field.showAdvanced ? 'Masquer les options avancées' : 'Afficher les options avancées' }}
                        </Button>
                      </div>

                      <div v-if="field.showAdvanced" class="col-span-2 space-y-4">
                        <div>
                          <Label class="text-gray-700">Description</Label>
                          <Input v-model="field.description" placeholder="Description du champ" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                        </div>

                        <div>
                          <Label class="text-gray-700">Placeholder</Label>
                          <Input v-model="field.placeholder" placeholder="Texte d'exemple" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                        </div>

                        <div>
                          <Label class="text-gray-700">Aide contextuelle</Label>
                          <Input v-model="field.helpText" placeholder="Texte d'aide" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                        </div>

                        <div>
                          <Label class="text-gray-700">Section</Label>
                          <Input v-model="field.section" placeholder="Nom de la section" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                        </div>

                        <div>
                          <Label class="text-gray-700">Ordre</Label>
                          <Input type="number" v-model="field.order" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                        </div>

                        <div class="flex items-center space-x-2">
                          <Checkbox v-model="field.isConditional" class="rounded-full border-gray-200 text-purple-900 focus:ring-purple-900 data-[state=checked]:bg-purple-900 data-[state=checked]:text-white" />
                          <Label class="text-gray-700">Champ conditionnel</Label>
                        </div>

                        <div v-if="field.isConditional" class="space-y-4">
                          <div>
                            <Label class="text-gray-700">Champ de référence</Label>
                            <Select v-model="field.conditionalLogic.fieldId">
                              <SelectTrigger class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-lg">
                                <SelectValue :placeholder="field.conditionalLogic?.fieldId" />
                              </SelectTrigger>
                              <SelectContent>
                                <SelectItem v-for="f in form.fields" :key="f.id" :value="f.id">
                                  {{ f.name }}
                                </SelectItem>
                              </SelectContent>
                            </Select>
                          </div>

                          <div>
                            <Label class="text-gray-700">Opérateur</Label>
                            <Select v-model="field.conditionalLogic.operator">
                              <SelectTrigger class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-lg">
                                <SelectValue :placeholder="field.conditionalLogic?.operator" />
                              </SelectTrigger>
                              <SelectContent>
                                <SelectItem value="equals">Égal à</SelectItem>
                                <SelectItem value="notEquals">Différent de</SelectItem>
                                <SelectItem value="contains">Contient</SelectItem>
                                <SelectItem value="greaterThan">Supérieur à</SelectItem>
                                <SelectItem value="lessThan">Inférieur à</SelectItem>
                              </SelectContent>
                            </Select>
                          </div>

                          <div>
                            <Label class="text-gray-700">Valeur</Label>
                            <Input
                              v-model="field.conditionalLogic.value"
                              :type="typeof field.conditionalLogic.value === 'number' ? 'number' : 'text'"
                              class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full"
                            />
                          </div>
                        </div>

                        <div v-if="field.type === 'file'" class="space-y-4">
                          <div class="flex items-center space-x-2">
                            <Checkbox v-model="field.allowFileUpload" class="rounded-full border-gray-200 text-purple-900 focus:ring-purple-900 data-[state=checked]:bg-purple-900 data-[state=checked]:text-white" />
                            <Label class="text-gray-700">Autoriser l'upload de fichiers</Label>
                          </div>

                          <div v-if="field.allowFileUpload">
                            <Label class="text-gray-700">Types de fichiers autorisés</Label>
                            <Input
                              :model-value="field.allowedFileTypes.join(', ')"
                              @update:model-value="(val: string | number) => {
                                if (typeof val === 'string') {
                                  field.allowedFileTypes = val.split(',').map((t: string) => t.trim())
                                }
                              }"
                              placeholder=".pdf, .doc, .docx"
                              class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full"
                            />
                          </div>

                          <div v-if="field.allowFileUpload">
                            <Label class="text-gray-700">Taille maximale (en Mo)</Label>
                            <Input type="number" v-model="field.maxFileSize" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                          </div>
                        </div>

                        <div v-if="field.type === 'number'" class="space-y-4">
                          <div>
                            <Label class="text-gray-700">Valeur minimale</Label>
                            <Input type="number" v-model="field.validation.min" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                          </div>

                          <div>
                            <Label class="text-gray-700">Valeur maximale</Label>
                            <Input type="number" v-model="field.validation.max" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                          </div>
                        </div>

                        <div v-if="['text', 'textarea', 'email'].includes(field.type) && field.validation" class="space-y-4">
                          <div>
                            <Label class="text-gray-700">Longueur minimale</Label>
                            <Input type="number" v-model="field.validation.minLength" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                          </div>

                          <div>
                            <Label class="text-gray-700">Longueur maximale</Label>
                            <Input type="number" v-model="field.validation.maxLength" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                          </div>

                          <div>
                            <Label class="text-gray-700">Expression régulière</Label>
                            <Input v-model="field.validation.pattern" placeholder="^[a-zA-Z]+$" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                          </div>
                        </div>

                        <div>
                          <Label class="text-gray-700">Valeur par défaut</Label>
                          <Input v-model="field.defaultValue" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                        </div>

                        <div>
                          <Label class="text-gray-700">Style personnalisé</Label>
                          <div class="grid grid-cols-2 gap-4">
                            <div>
                              <Label class="text-gray-700">Largeur</Label>
                              <Input v-model="field.style.width" placeholder="100%" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                            </div>
                            <div>
                              <Label class="text-gray-700">Hauteur</Label>
                              <Input v-model="field.style.height" placeholder="40px" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                            </div>
                            <div>
                              <Label class="text-gray-700">Couleur</Label>
                              <Input v-model="field.style.color" placeholder="#000000" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                            </div>
                            <div>
                              <Label class="text-gray-700">Couleur de fond</Label>
                              <Input v-model="field.style.backgroundColor" placeholder="#ffffff" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                            </div>
                            <div>
                              <Label class="text-gray-700">Taille de police</Label>
                              <Input v-model="field.style.fontSize" placeholder="16px" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                            </div>
                            <div>
                              <Label class="text-gray-700">Classe CSS personnalisée</Label>
                              <Input v-model="field.style.customClass" class="bg-white border-gray-200 focus:border-purple-900 focus:ring-purple-900 rounded-full" />
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </template>
            </draggable>
          </div>

          <div class="w-64">
              <div class="grid grid-cols-2 gap-2">
                <button
                  v-for="type in fieldTypes"
                  :key="type.type"
                  @click="addField(type.type as FormFieldType)"
                  class="flex flex-col items-center p-2 rounded-lg border hover:bg-gray-50 transition-colors"
                >
                  <Icon :icon="type.icon" class="text-2xl mb-1" />
                  <span class="text-sm text-gray-700">{{ type.name }}</span>
                </button>
              </div>
          </div>
        </div>
      </div>
    </div>

    <div class="sticky bottom-0 bg-white border-t p-4 mt-8">
      <div class="flex justify-start">
        <Button @click="() => { console.log('Button clicked'); submit(); }" class="bg-purple-900 hover:bg-purple-800 text-white rounded-full px-6">Enregistrer</Button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { useNuxtApp } from '#app'
import { useRuntimeConfig } from 'nuxt/app'
import { Icon } from '@iconify/vue'
import draggable from 'vuedraggable'
import type { FormField, FormFieldType, ValidationRules, ConditionalLogic, Calculation, FieldStyle, FormFieldOption, CreateFormApi, CreateFormFieldApi } from '~/types/Form'
import type { V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum } from '~/packages/api-client'
import { Accordion, AccordionContent, AccordionItem, AccordionTrigger } from '~/components/ui/accordion'
import { Checkbox } from '~/components/ui/checkbox'
import { useApi } from '~/composables/useApi'

const props = defineProps<{
  organizationId: string
  projectId: string
  formId?: string
  initialForm?: {
    name: string
    description?: string
    fields: FormField[]
  }
}>()

const router = useRouter()
const { $fetch } = useNuxtApp()

const fieldTypes = [
  { type: 'text', name: 'Texte', icon: 'mdi:format-text' },
  { type: 'number', name: 'Nombre', icon: 'mdi:numeric' },
  { type: 'textarea', name: 'Zone de texte', icon: 'mdi:textarea' },
  { type: 'email', name: 'Email', icon: 'mdi:email-outline' },
  { type: 'date', name: 'Date', icon: 'mdi:calendar' },
  { type: 'select', name: 'Liste déroulante', icon: 'mdi:menu-down' },
  { type: 'checkbox', name: 'Case à cocher', icon: 'mdi:checkbox-marked' },
  { type: 'radio', name: 'Bouton radio', icon: 'mdi:radiobox-marked' },
  { type: 'file', name: 'Fichier', icon: 'mdi:file-upload' },
  { type: 'signature', name: 'Signature', icon: 'mdi:draw' },
]

const defaultValidationRules: ValidationRules = {
  minLength: 0,
  maxLength: 0,
  min: 0,
  max: 0,
  pattern: '',
  customValidation: ''
}

const defaultField: FormField = {
  id: '',
  name: '',
  type: 'text',
  description: '',
  placeholder: '',
  helpText: '',
  section: '',
  order: 0,
  isMandatory: false,
  isConditional: false,
  conditionalLogic: {
    fieldId: '',
    operator: 'equals',
    value: ''
  },
  validation: { ...defaultValidationRules },
  allowFileUpload: false,
  allowedFileTypes: [],
  maxFileSize: 0,
  isSignature: false,
  calculation: {
    formula: '',
    dependencies: []
  },
  defaultValue: '',
  style: {
    width: '100%',
    height: '',
    color: '',
    backgroundColor: '',
    fontSize: '',
    customClass: ''
  },
  options: [],
  showAdvanced: false
}

const form = ref<{
  name: string
  description: string
  fields: FormField[]
}>({
  name: props.initialForm?.name || '',
  description: props.initialForm?.description || '',
  fields: props.initialForm?.fields.map(field => {
    const f = reactive({ ...field })
    f.isMandatory = field.isMandatory || false
    f.options = Array.isArray(field.options)
      ? field.options.map(opt =>
          typeof opt === 'object'
            ? { ...opt }
            : { id: Date.now().toString() + Math.random(), label: opt, value: opt }
        )
      : []
    // Force la réactivité de options
    f.options = [...f.options]
    return f
  }) || []
})

const addField = (type: FormFieldType) => {
  const newField = { ...defaultField, id: Date.now().toString(), type, options: [] }
  form.value.fields.push(newField)
}

const removeField = (index: number) => {
  form.value.fields.splice(index, 1)
}

const addOption = (field: FormField) => {
  if (!Array.isArray(field.options)) field.options = []
  // Correction : forcer la réactivité
  field.options = [
    ...field.options,
    { id: Date.now().toString(), label: '', value: '' }
  ]
  console.log('Options après ajout:', JSON.stringify(field.options, null, 2))
}

const removeOption = (field: FormField, index: number) => {
  field.options.splice(index, 1)
}

const submit = async () => {
  console.log('Form value avant mapping:', JSON.stringify(form.value, null, 2))
  console.log('Nombre de champs:', form.value.fields.length)
  
  const formData: CreateFormApi = {
    name: form.value.name,
    description: form.value.description,
    fields: form.value.fields.map(field => {
      console.log('Mapping field:', field.name, field.type)
      return {
        name: field.name,
        type: field.type,
        mandatory: !!field.isMandatory,
        // Correction : on envoie uniquement les valeurs pour text[]
        options: (field.options || []).map(option => option.value),
        description: field.description,
        placeholder: field.placeholder,
        helpText: field.helpText,
        section: field.section,
        order: field.order,
        isConditional: field.isConditional,
        conditionalLogic: field.conditionalLogic,
        validation: field.validation,
        allowFileUpload: field.allowFileUpload,
        allowedFileTypes: field.allowedFileTypes,
        maxFileSize: field.maxFileSize,
        isSignature: field.isSignature,
        calculation: field.calculation,
        defaultValue: field.defaultValue,
        style: field.style
      }
    })
  }

  console.log('Données envoyées:', JSON.stringify(formData, null, 2))
  console.log('Nombre de champs dans formData:', formData.fields.length)

  try {
    if (props.formId) {
      console.log('URL de mise à jour:', `${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${props.organizationId}/projects/${props.projectId}/forms/${props.formId}`)
      const response = await useApi().put(`${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${props.organizationId}/projects/${props.projectId}/forms/${props.formId}`, formData)
      console.log('Réponse de mise à jour:', response)
    } else {
      const response = await useApi().post(`${useRuntimeConfig().public.apiUrl}/v1/web/organizations/${props.organizationId}/projects/${props.projectId}/forms`, formData)
      console.log('Réponse de création:', response)
    }

    router.push(`/organizations/${props.organizationId}/projects/${props.projectId}/forms`)
  } catch (error) {
    console.error('Error submitting form:', error)
    console.error('Error details:', JSON.stringify(error, null, 2))
  }
}
</script>

<style scoped>
.drag-handle {
  cursor: move;
  font-size: 1.5rem;
  transition: transform 0.2s ease;
}

.drag-handle:hover {
  transform: scale(1.1);
  color: #4B5563;
}

.sortable-ghost {
  opacity: 0.5;
  background: #F3F4F6;
  border: 2px dashed #9CA3AF;
}

.sortable-drag {
  background: white;
  box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
  transform: scale(1.02);
  z-index: 50;
}
</style>