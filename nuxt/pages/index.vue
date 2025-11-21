<template>
  <div class="space-y-8">
    <div class="p-8 rounded-xl bg-[radial-gradient(circle_at_50%_50%,_rgba(244,235,255,1)_0%,_rgba(235,244,250,1)_50%,_rgba(244,235,255,1)_100%)]">
      <h1 class="text-3xl font-bold text-gray-900">Bienvenue sur votre tableau de bord</h1>
      <p class="text-gray-600 mt-2">Voici un aperçu de l'activité sur votre plateforme.</p>
    </div>

    <div v-if="loading" class="text-center py-8">
      <span>Chargement des données...</span>
    </div>

    <div v-else>
      <!-- Stat Cards -->
      <div class="grid gap-6 md:grid-cols-2 lg:grid-cols-4">
        <Card>
          <CardHeader class="flex flex-row items-center justify-between space-y-0 pb-2">
            <CardTitle class="text-lg font-medium">
              Organisations
            </CardTitle>
            <Building2 class="h-7 w-7 text-purple-800 " />
          </CardHeader>
          <CardContent>
            <div class="text-4xl font-bold">{{ organizationsCount }}</div>
            <p class="text-sm text-muted-foreground">
              Total des organisations créées
            </p>
          </CardContent>
        </Card>
        <Card>
          <CardHeader class="flex flex-row items-center justify-between space-y-0 pb-2">
            <CardTitle class="text-lg font-medium">
              Projets
            </CardTitle>
            <FolderKanban class="h-7 w-7 text-purple-800" />
          </CardHeader>
          <CardContent>
            <div class="text-4xl font-bold">{{ projectsCount }}</div>
            <p class="text-sm text-muted-foreground">
              Total des projets créés
            </p>
          </CardContent>
        </Card>
        <Card>
          <CardHeader class="flex flex-row items-center justify-between space-y-0 pb-2">
            <CardTitle class="text-lg font-medium">
              Formulaires
            </CardTitle>
            <ClipboardList class="h-7 w-7 text-purple-800" />
          </CardHeader>
          <CardContent>
            <div class="text-4xl font-bold">{{ formsCount }}</div>
            <p class="text-sm text-muted-foreground">
              Total des formulaires créés
            </p>
          </CardContent>
        </Card>
        <Card>
          <CardHeader class="flex flex-row items-center justify-between space-y-0 pb-2">
            <CardTitle class="text-lg font-medium">
              Réponses
            </CardTitle>
            <MessageSquareText class="h-7 w-7 text-purple-800" />
          </CardHeader>
          <CardContent>
            <div class="text-4xl font-bold">{{ responsesCount }}</div>
            <p class="text-sm text-muted-foreground">
              Total des réponses collectées
            </p>
          </CardContent>
        </Card>
      </div>

      <!-- Recent Activity -->
      <div class="grid gap-6 md:grid-cols-2 mt-6">
        <Card>
          <CardHeader>
            <CardTitle>Organisations Récentes</CardTitle>
          </CardHeader>
          <CardContent>
            <div v-if="recentOrganizations.length === 0" class="text-sm text-muted-foreground">Aucune organisation récente.</div>
            <Table v-else>
              <TableHeader>
                <TableRow>
                  <TableHead>Nom</TableHead>
                  <TableHead class="text-right">Date de création</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                <TableRow v-for="org in recentOrganizations" :key="org.id">
                  <TableCell class="font-medium">{{ org.name }}</TableCell>
                  <TableCell class="text-right">{{ new Date(org.createdAt).toLocaleDateString() }}</TableCell>
                </TableRow>
              </TableBody>
            </Table>
          </CardContent>
        </Card>
        <Card>
          <CardHeader>
            <CardTitle>Projets Récents</CardTitle>
          </CardHeader>
          <CardContent>
            <div v-if="recentProjects.length === 0" class="text-sm text-muted-foreground">Aucun projet récent.</div>
            <Table v-else>
              <TableHeader>
                <TableRow>
                  <TableHead>Nom</TableHead>
                  <TableHead class="text-right">Date de création</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                <TableRow v-for="project in recentProjects" :key="project.id">
                  <TableCell class="font-medium">{{ project.name }}</TableCell>
                  <TableCell class="text-right">{{ new Date(project.createdAt).toLocaleDateString() }}</TableCell>
                </TableRow>
              </TableBody>
            </Table>
          </CardContent>
        </Card>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card'
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table'
import { useApi } from '@/composables/useApi'
import { Building2, FolderKanban, ClipboardList, MessageSquareText, PlusCircle, Eye } from 'lucide-vue-next'

const organizationsCount = ref(0)
const projectsCount = ref(0)
const formsCount = ref(0)
const responsesCount = ref(0)
const recentOrganizations = ref<any[]>([])
const recentProjects = ref<any[]>([])
const loading = ref(true)

const { get } = useApi()

type Organization = {
  id: string;
  name: string;
  createdAt: string;
}

type Project = {
  id: string;
  name: string;
  createdAt: string;
}

type DashboardStats = {
  organizationsCount: number;
  projectsCount: number;
  formsCount: number;
  responsesCount: number;
  recentOrganizations: Organization[];
  recentProjects: Project[];
}

onMounted(async () => {
  loading.value = true
  const res = await get<DashboardStats>('/v1/dashboard')
  if (res.data) {
    organizationsCount.value = res.data.organizationsCount
    projectsCount.value = res.data.projectsCount
    formsCount.value = res.data.formsCount
    responsesCount.value = res.data.responsesCount
    recentOrganizations.value = res.data.recentOrganizations || []
    recentProjects.value = res.data.recentProjects || []
  }
  loading.value = false
})
</script>
