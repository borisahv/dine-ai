<template>
  <div>
    <div v-for="field in fields" :key="field.id" class="mb-4">
      <div v-if="errors[field.id]" class="text-red-500 text-sm mt-1">
        {{ errors[field.id] }}
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import { FormField } from '~/types/Form'

const props = defineProps<{
  fields: FormField[]
  formData: Record<string, any>
}>()

const emit = defineEmits<{
  (e: 'validation-change', isValid: boolean): void
}>()

const errors = ref<Record<string, string>>({})

// Valider un champ
function validateField(field: FormField, value: any): string | null {
  // Validation des champs obligatoires
  if (field.mandatory && !value) {
    return 'Ce champ est obligatoire'
  }

  // Si le champ est vide et non obligatoire, pas besoin de validation supplémentaire
  if (!value) {
    return null
  }

  // Validation de la longueur pour les champs texte
  if (['text', 'textarea', 'email'].includes(field.type)) {
    const strValue = String(value)
    if (field.validation?.minLength && strValue.length < field.validation.minLength) {
      return `Minimum ${field.validation.minLength} caractères requis`
    }
    if (field.validation?.maxLength && strValue.length > field.validation.maxLength) {
      return `Maximum ${field.validation.maxLength} caractères autorisés`
    }
  }

  // Validation des nombres
  if (field.type === 'number') {
    const numValue = Number(value)
    if (field.validation?.min !== undefined && numValue < field.validation.min) {
      return `La valeur minimale est ${field.validation.min}`
    }
    if (field.validation?.max !== undefined && numValue > field.validation.max) {
      return `La valeur maximale est ${field.validation.max}`
    }
  }

  // Validation des emails
  if (field.type === 'email') {
    const emailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/
    if (!emailRegex.test(String(value))) {
      return 'Format d\'email invalide'
    }
  }

  // Validation des fichiers
  if (field.type === 'file' && value instanceof File) {
    if (field.maxFileSize && value.size > field.maxFileSize * 1024 * 1024) {
      return `Le fichier est trop volumineux (max ${field.maxFileSize} Mo)`
    }
    if (field.allowedFileTypes && field.allowedFileTypes.length > 0) {
      const fileExtension = '.' + value.name.split('.').pop()
      if (!field.allowedFileTypes.includes(fileExtension)) {
        return `Type de fichier non autorisé (${field.allowedFileTypes.join(', ')})`
      }
    }
  }

  // Validation par expression régulière
  if (field.validation?.pattern) {
    const regex = new RegExp(field.validation.pattern)
    if (!regex.test(String(value))) {
      return 'Format invalide'
    }
  }

  // Validation personnalisée
  if (field.validation?.customValidation) {
    try {
      const isValid = new Function('value', field.validation.customValidation)(value)
      if (!isValid) {
        return 'Validation personnalisée échouée'
      }
    } catch (error) {
      console.error('Erreur de validation personnalisée:', error)
      return 'Erreur de validation'
    }
  }

  return null
}

// Valider tous les champs
function validateAll() {
  const newErrors: Record<string, string> = {}
  let isValid = true

  props.fields.forEach(field => {
    const error = validateField(field, props.formData[field.id])
    if (error) {
      newErrors[field.id] = error
      isValid = false
    }
  })

  errors.value = newErrors
  emit('validation-change', isValid)
  return isValid
}

// Surveiller les changements dans les données du formulaire
watch(() => props.formData, () => {
  validateAll()
}, { deep: true })

// Exposer la fonction de validation
defineExpose({
  validate: validateAll
})
</script> 