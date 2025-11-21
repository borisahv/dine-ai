<template>
  <div class="space-y-6">
    <div v-if="form.name" class="mb-6">
      <h2 class="text-xl font-semibold text-gray-900">{{ form.name }}</h2>
      <p v-if="form.description" class="text-gray-600 mt-1">{{ form.description }}</p>
    </div>

    <form @submit.prevent="handleSubmit" class="space-y-6">
      <div v-for="field in form.fields" :key="field.id" class="space-y-2">
        <FormField
          :field="field"
          :model-value="formData[field.id]"
          @update:model-value="updateFieldValue(field.id, $event)"
          @input="handleFieldInput"
        />
      </div>

      <div class="flex justify-end space-x-4 pt-6 border-t">
        <Button type="button" variant="outline" @click="resetForm">
          Réinitialiser
        </Button>
        <Button type="submit" :disabled="isSubmitting">
          {{ isSubmitting ? 'Envoi...' : 'Envoyer' }}
        </Button>
      </div>
    </form>

    <!-- Debug: Afficher les valeurs calculées -->
    <div v-if="showDebug" class="mt-8 p-4 bg-gray-50 rounded-lg">
      <h3 class="text-sm font-medium text-gray-700 mb-2">Debug - Valeurs calculées:</h3>
      <pre class="text-xs text-gray-600">{{ JSON.stringify(calculatedValues, null, 2) }}</pre>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, computed } from 'vue'
import { useFormCalculator } from '~/composables/useFormCalculator'

interface FormField {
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

interface Form {
  id: string
  name: string
  description?: string
  fields: FormField[]
}

interface Props {
  form: Form
  showDebug?: boolean
}

const props = defineProps<Props>()
const emit = defineEmits<{
  'submit': [data: any]
}>()

const { 
  formData, 
  calculatedValues, 
  setCalculationFields, 
  updateValue, 
  getCalculatedValue,
  isCalculatedField 
} = useFormCalculator()

const isSubmitting = ref(false)

// Initialiser les champs de calcul
onMounted(() => {
  const calculationFields = props.form.fields
    .filter(field => field.calculation)
    .map(field => ({
      id: field.id,
      formula: field.calculation!.formula,
      dependencies: field.calculation!.dependencies
    }))

  setCalculationFields(calculationFields)
})

// Mettre à jour la valeur d'un champ
const updateFieldValue = (fieldId: string, value: any) => {
  formData.value[fieldId] = value
  updateValue(fieldId, value)
}

// Gérer l'input d'un champ
const handleFieldInput = (fieldId: string, value: any) => {
  console.log(`Champ ${fieldId} mis à jour:`, value)
}

// Soumettre le formulaire
const handleSubmit = async () => {
  try {
    isSubmitting.value = true
    
    // Préparer les données avec les valeurs calculées
    const submitData = { ...formData.value }
    
    // Ajouter les valeurs calculées
    Object.keys(calculatedValues.value).forEach(fieldId => {
      submitData[fieldId] = calculatedValues.value[fieldId]
    })
    
    console.log('Données à envoyer:', submitData)
    emit('submit', submitData)
    
  } catch (error) {
    console.error('Erreur lors de la soumission:', error)
  } finally {
    isSubmitting.value = false
  }
}

// Réinitialiser le formulaire
const resetForm = () => {
  Object.keys(formData.value).forEach(key => {
    formData.value[key] = ''
  })
}
</script> 