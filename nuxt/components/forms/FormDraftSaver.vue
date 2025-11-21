<template>
  <div>
    <div v-if="lastSaved" class="text-sm text-gray-500">
      Dernière sauvegarde : {{ formatDate(lastSaved) }}
    </div>
    <div v-if="error" class="text-sm text-red-500">
      {{ error }}
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch, onMounted, onUnmounted } from 'vue'
import { useApi } from '~/composables/useApi'

const props = defineProps<{
  formId: string
  formData: Record<string, any>
  organizationId: string
  projectId: string
}>()

const { $api } = useApi()
const lastSaved = ref<Date | null>(null)
const error = ref<string | null>(null)
const saveTimeout = ref<number | null>(null)
const isSaving = ref(false)

// Formater la date
function formatDate(date: Date) {
  return new Intl.DateTimeFormat('fr-FR', {
    hour: '2-digit',
    minute: '2-digit',
    second: '2-digit',
  }).format(date)
}

// Sauvegarder le brouillon
async function saveDraft() {
  if (isSaving.value) return

  try {
    isSaving.value = true
    error.value = null

    await $api.v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdDraftsPost(
      props.organizationId,
      props.projectId,
      props.formId,
      {
        data: props.formData,
      }
    )

    lastSaved.value = new Date()
  } catch (err) {
    console.error('Erreur lors de la sauvegarde du brouillon:', err)
    error.value = 'Erreur lors de la sauvegarde du brouillon'
  } finally {
    isSaving.value = false
  }
}

// Charger le dernier brouillon
async function loadLastDraft() {
  try {
    const response = await $api.v1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdDraftsGet(
      props.organizationId,
      props.projectId,
      props.formId
    )

    if (response.data) {
      // Émettre un événement pour mettre à jour les données du formulaire
      emit('draft-loaded', response.data)
      lastSaved.value = new Date(response.data.updatedAt)
    }
  } catch (err) {
    console.error('Erreur lors du chargement du brouillon:', err)
    error.value = 'Erreur lors du chargement du brouillon'
  }
}

// Surveiller les changements dans les données du formulaire
watch(() => props.formData, () => {
  // Annuler la sauvegarde précédente
  if (saveTimeout.value) {
    window.clearTimeout(saveTimeout.value)
  }

  // Programmer une nouvelle sauvegarde
  saveTimeout.value = window.setTimeout(() => {
    saveDraft()
  }, 2000) // Sauvegarder après 2 secondes d'inactivité
}, { deep: true })

// Sauvegarder avant de quitter la page
function handleBeforeUnload(e: BeforeUnloadEvent) {
  if (isSaving.value) {
    e.preventDefault()
    e.returnValue = ''
  }
}

// Charger le dernier brouillon au montage
onMounted(() => {
  loadLastDraft()
  window.addEventListener('beforeunload', handleBeforeUnload)
})

// Nettoyer les écouteurs d'événements
onUnmounted(() => {
  if (saveTimeout.value) {
    window.clearTimeout(saveTimeout.value)
  }
  window.removeEventListener('beforeunload', handleBeforeUnload)
})

const emit = defineEmits<{
  (e: 'draft-loaded', data: any): void
}>()
</script> 