import { defineStore } from 'pinia'
import { ref } from 'vue'
import { useNuxtApp } from '#app'

export type Project = {
  id: string
  name: string
  description?: string | null
  updatedAt: string
  [key: string]: any
}

export const useProjectsStore = defineStore('projects', () => {
  const projects = ref<Project[]>([])
  const loading = ref(false)
  const error = ref<string | null>(null)

  async function fetchProjects(organizationId: string) {
    loading.value = true
    error.value = null
    try {
      const { $api } = useNuxtApp()
      const response = await $api.v1OrganizationsOrganizationIdProjectsGet(organizationId)
      projects.value = response.data || []
    } catch (e: any) {
      error.value = e.message || 'Erreur lors du chargement des projets'
    } finally {
      loading.value = false
    }
  }

  return {
    projects,
    loading,
    error,
    fetchProjects,
  }
}) 