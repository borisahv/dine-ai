<template>
  <div class="space-y-2">
    <Label :for="field.id" class="text-sm font-medium text-gray-700">
      {{ field.name }}
      <span v-if="field.mandatory" class="text-red-500 ml-1">*</span>
    </Label>
    
    <div v-if="field.description" class="text-sm text-gray-500 mb-2">
      {{ field.description }}
    </div>

    <!-- Champ de saisie normal -->
    <div v-if="!isCalculatedField">
      <Input
        :id="field.id"
        v-model="fieldValue"
        :type="getInputType(field.type)"
        :placeholder="field.placeholder"
        :required="field.mandatory"
        :disabled="isCalculatedField"
        class="w-full"
        @input="handleInput"
      />
    </div>

    <!-- Champ calculé (lecture seule) -->
    <div v-else class="relative">
      <Input
        :id="field.id"
        :value="calculatedValue"
        type="text"
        readonly
        class="w-full bg-gray-50 border-gray-300 text-gray-900 font-mono"
      />
      <div class="absolute right-3 top-1/2 transform -translate-y-1/2">
        <div class="w-4 h-4 bg-purple-100 rounded-full flex items-center justify-center">
          <span class="text-purple-600 text-xs">∑</span>
        </div>
      </div>
    </div>

    <!-- Aide contextuelle -->
    <div v-if="field.helpText" class="text-sm text-gray-500">
      {{ field.helpText }}
    </div>

    <!-- Info de calcul -->
    <div v-if="isCalculatedField && field.calculation" class="text-xs text-purple-600 bg-purple-50 p-2 rounded">
      <div class="font-medium">Calcul automatique:</div>
      <div class="font-mono">{{ field.calculation.formula }}</div>
      <div v-if="field.calculation.dependencies && field.calculation.dependencies.length > 0" class="mt-1">
        Dépend de: {{ field.calculation.dependencies.join(', ') }}
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed, ref, watch } from 'vue'
import { useFormCalculator } from '~/composables/useFormCalculator'

interface Props {
  field: {
    id: string
    name: string
    type: string
    mandatory: boolean
    description?: string
    placeholder?: string
    helpText?: string
    calculation?: {
      formula: string
      dependencies: string[]
    }
  }
  modelValue?: any
}

const props = defineProps<Props>()
const emit = defineEmits<{
  'update:modelValue': [value: any]
  'input': [fieldId: string, value: any]
}>()

const { isCalculatedField, getCalculatedValue, updateValue } = useFormCalculator()

const fieldValue = ref(props.modelValue || '')

// Vérifier si c'est un champ calculé
const isCalculated = computed(() => isCalculatedField(props.field.id))

// Obtenir la valeur calculée
const calculatedValue = computed(() => {
  if (isCalculated.value) {
    return getCalculatedValue(props.field.id)
  }
  return fieldValue.value
})

// Déterminer le type d'input
const getInputType = (fieldType: string) => {
  switch (fieldType) {
    case 'number':
      return 'number'
    case 'email':
      return 'email'
    case 'date':
      return 'date'
    default:
      return 'text'
  }
}

// Gérer les changements d'input
const handleInput = (event: Event) => {
  const target = event.target as HTMLInputElement
  const value = target.value
  
  fieldValue.value = value
  emit('update:modelValue', value)
  emit('input', props.field.id, value)
  
  // Mettre à jour le calculateur si ce n'est pas un champ calculé
  if (!isCalculated.value) {
    updateValue(props.field.id, value)
  }
}

// Watcher pour les changements externes
watch(() => props.modelValue, (newValue) => {
  if (!isCalculated.value) {
    fieldValue.value = newValue || ''
  }
})
</script> 