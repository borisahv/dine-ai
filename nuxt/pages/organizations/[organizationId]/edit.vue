<template>
  <div class="container mx-auto py-10">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Modifier l'organisation</h1>
        <p class="text-gray-500">Modifiez les informations de votre organisation</p>
      </div>
      <Button 
        variant="outline" 
        class="rounded-full border-gray-200 hover:bg-gray-50"
        @click="navigateTo('/organizations')"
      >
        Retour
      </Button>
    </div>

    <div class="max-w-2xl mx-auto">
      <div class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm">
        <form @submit.prevent="submit" class="space-y-6">
          <div>
            <Label for="name">Nom de l'organisation</Label>
            <Input
              id="name"
              v-model="name"
              placeholder="Entrez le nom de l'organisation"
              class="mt-1 rounded-full"
            />
          </div>

          <div>
            <Label for="description">Description</Label>
            <Textarea
              id="description"
              v-model="description"
              placeholder="Entrez la description de l'organisation"
              class="mt-1 rounded-lg"
            />
          </div>

          <div class="flex justify-end gap-3">
            <Button
              type="button"
              variant="outline"
              class="rounded-full border-gray-200 hover:bg-gray-50"
              @click="navigateTo('/organizations')"
            >
              Annuler
            </Button>
            <Button
              type="submit"
              class="rounded-full bg-purple-900 hover:bg-purple-800 text-white"
              :disabled="isSubmitting"
            >
              <Loader2 v-if="isSubmitting" class="mr-2 h-4 w-4 animate-spin" />
              Enregistrer
            </Button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { Textarea } from '@/components/ui/textarea'
import { Loader2 } from 'lucide-vue-next'
import { useApi } from '~/composables/useApi'
import { useOrganizationsStore } from '~/stores/organizations'

const route = useRoute()
const router = useRouter()
const { organizationId } = route.params
const { get, put } = useApi()
const apiUrl = useRuntimeConfig().public.apiUrl
const organizationsStore = useOrganizationsStore()

const name = ref('')
const description = ref('')
const isSubmitting = ref(false)

onMounted(async () => {
  try {
    console.log('organizationId:', organizationId)
    const response = await get(`${apiUrl}/v1/web/organizations/${organizationId}`)
    console.log('API response:', response)
    const data = response.data as any
    if (data?.name !== undefined) {
      name.value = data.name ?? ''
      description.value = data.description ?? ''
    } else if (data?.data?.name !== undefined) {
      name.value = data.data.name ?? ''
      description.value = data.data.description ?? ''
    }
  } catch (error) {
    console.error('Error fetching organization:', error)
  }
})

function navigateTo(url: string) {
  router.push(url)
}

const submit = async () => {
  if (!name.value) return
  try {
    isSubmitting.value = true
    await put(`${apiUrl}/v1/web/organizations/${organizationId}`, {
      name: name.value,
      description: description.value,
    })
    await organizationsStore.fetchOrganizations()
    navigateTo('/organizations')
  } catch (error) {
    console.error('Error updating organization:', error)
  } finally {
    isSubmitting.value = false
  }
}
</script> 