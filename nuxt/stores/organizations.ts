import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { useNuxtApp } from '#app'

export type Organization = {
  id: string
  name: string
  description?: string | null
  updatedAt: string
  [key: string]: any
}

export const useOrganizationsStore = defineStore('organizations', () => {
  const organizations = ref<Organization[]>([])
  const activeOrganization = ref<Organization | null>(null)
  const loading = ref(false)
  const error = ref<string | null>(null)

  // Charger les organisations de l'utilisateur
  async function fetchOrganizations() {
    loading.value = true
    error.value = null
    try {
      const { $api } = useNuxtApp()
      const response = await $api.v1OrganizationsGet()
      organizations.value = response.data || []
      // Sélection automatique de l'organisation la plus récente
      if (organizations.value.length > 0) {
        setActiveOrganization(
          organizations.value.slice().sort((a, b) => new Date(b.updatedAt).getTime() - new Date(a.updatedAt).getTime())[0]
        )
      } else {
        activeOrganization.value = null
      }
    } catch (e: any) {
      error.value = e.message || 'Erreur lors du chargement des organisations'
    } finally {
      loading.value = false
    }
  }

  function setActiveOrganization(org: Organization) {
    activeOrganization.value = org
  }

  // Pour le select : liste des autres organisations
  const otherOrganizations = computed(() => {
    if (!activeOrganization.value) return organizations.value
    return organizations.value.filter(org => org.id !== activeOrganization.value?.id)
  })

  return {
    organizations,
    activeOrganization,
    otherOrganizations,
    loading,
    error,
    fetchOrganizations,
    setActiveOrganization,
  }
}) 