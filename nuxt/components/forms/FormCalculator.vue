<template>
  <div>
    <div v-for="field in fieldsWithCalculations" :key="field.id" class="mb-4">
      <Label>{{ field.name }}</Label>
      <div class="text-sm text-gray-500">
        {{ getCalculationDescription(field) }}
      </div>
      <div class="mt-1">
        <Input
          :value="calculateValue(field)"
          readonly
          :class="field.style?.customClass"
        />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed, watch } from 'vue'
import { FormField } from '~/types/Form'

const props = defineProps<{
  fields: FormField[]
  formData: Record<string, any>
}>()

// Filtrer les champs qui ont des calculs
const fieldsWithCalculations = computed(() => {
  return props.fields.filter(field => field.calculation)
})

// Obtenir la description du calcul
function getCalculationDescription(field: FormField) {
  if (!field.calculation) return ''

  const { formula, dependsOn } = field.calculation
  const dependencies = dependsOn
    .map(id => props.fields.find(f => f.id === id)?.name)
    .filter(Boolean)
    .join(', ')

  return `Calculé à partir de : ${dependencies}`
}

// Calculer la valeur d'un champ
function calculateValue(field: FormField) {
  if (!field.calculation) return ''

  const { formula, dependsOn } = field.calculation

  // Remplacer les références aux champs par leurs valeurs
  let calculation = formula
  dependsOn.forEach(fieldId => {
    const value = props.formData[fieldId] || 0
    calculation = calculation.replace(new RegExp(`\\b${fieldId}\\b`, 'g'), value)
  })

  try {
    // Évaluer la formule
    // Note: Utiliser Function au lieu de eval pour plus de sécurité
    const result = new Function(`return ${calculation}`)()
    return isNaN(result) ? '' : result
  } catch (error) {
    console.error('Erreur de calcul:', error)
    return ''
  }
}

// Mettre à jour les valeurs calculées quand les dépendances changent
watch(() => props.formData, () => {
  fieldsWithCalculations.value.forEach(field => {
    if (field.calculation) {
      const value = calculateValue(field)
      props.formData[field.id] = value
    }
  })
}, { deep: true })
</script> 