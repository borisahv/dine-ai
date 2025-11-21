import { defineStore } from 'pinia'

type State = {
  organization?: { id: string, name: string }
  project?: { id: string, name: string }
  form?: { id: string, name: string }
}

export const useMetadataStore = defineStore('metadata', () => {
  const organization = ref<State['organization']>()
  const project = ref<State['project']>()
  const form = ref<State['form']>()

  function setOrganization(value: State['organization']) {
    organization.value = value
  }

  function setProject(value: State['project']) {
    project.value = value
  }

  function setForm(value: State['form']) {
    form.value = value
  }

  return {
    organization,
    project,
    form,
    setOrganization,
    setProject,
    setForm
  }
})
