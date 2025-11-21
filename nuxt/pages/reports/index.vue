<template>
  <div class="container mx-auto py-10">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Rapports</h1>
        <p class="text-gray-500">Générez et consultez des rapports détaillés</p>
      </div>
      <Button 
        variant="outline" 
        class="bg-purple-900 hover:bg-purple-800 text-white rounded-full px-6"
        @click="generateNewReport"
      >
        <Plus class="mr-2 h-4 w-4" />
        Nouveau rapport
      </Button>
    </div>

    <!-- Report Types Grid -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
      <div class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm cursor-pointer hover:shadow-md transition-shadow" @click="selectReportType('response')">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-600">Analyse des réponses</p>
            <p class="text-2xl font-bold text-gray-900">{{ reportStats.responseCount }}</p>
          </div>
          <div class="p-2 bg-blue-100 rounded-lg">
            <ClipboardList class="h-6 w-6 text-blue-600" />
          </div>
        </div>
      </div>

      <div class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm cursor-pointer hover:shadow-md transition-shadow" @click="selectReportType('form')">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-600">Performance des formulaires</p>
            <p class="text-2xl font-bold text-gray-900">{{ reportStats.formCount }}</p>
          </div>
          <div class="p-2 bg-green-100 rounded-lg">
            <FileText class="h-6 w-6 text-green-600" />
          </div>
        </div>
      </div>

      <div class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm cursor-pointer hover:shadow-md transition-shadow" @click="selectReportType('organization')">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-600">Résumé des organisations</p>
            <p class="text-2xl font-bold text-gray-900">{{ reportStats.organizationCount }}</p>
          </div>
          <div class="p-2 bg-purple-100 rounded-lg">
            <Building class="h-6 w-6 text-purple-600" />
          </div>
        </div>
      </div>

      <div class="bg-white rounded-xl border border-gray-200 p-6 shadow-sm cursor-pointer hover:shadow-md transition-shadow" @click="selectReportType('trend')">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-600">Analyse des tendances</p>
            <p class="text-2xl font-bold text-gray-900">{{ reportStats.trendCount }}</p>
          </div>
          <div class="p-2 bg-orange-100 rounded-lg">
            <TrendingUp class="h-6 w-6 text-orange-600" />
          </div>
        </div>
      </div>
    </div>

    <!-- Recent Reports Table -->
    <div class="rounded-xl border border-gray-200 bg-white shadow-sm">
      <div class="p-6 border-b border-gray-200">
        <h2 class="text-lg font-semibold text-gray-900">Rapports récents</h2>
        <p class="text-sm text-gray-500 mt-1">Vos rapports générés récemment</p>
      </div>
      <Table>
        <TableHeader>
          <TableRow class="bg-gray-50">
            <TableHead class="text-gray-600">Nom du rapport</TableHead>
            <TableHead class="text-gray-600">Type</TableHead>
            <TableHead class="text-gray-600">Généré le</TableHead>
            <TableHead class="text-gray-600">Statut</TableHead>
            <TableHead class="text-right text-gray-600">Actions</TableHead>
          </TableRow>
        </TableHeader>
        <TableBody>
          <TableRow v-for="report in recentReports" :key="report.id" class="hover:bg-gray-50">
            <TableCell class="text-gray-600">
              <div>
                <p class="font-medium text-gray-900">{{ report.name }}</p>
                <p class="text-sm text-gray-500">{{ report.description }}</p>
              </div>
            </TableCell>
            <TableCell class="text-gray-600">
              <span class="px-2 py-1 text-xs bg-blue-100 text-blue-800 rounded-full">{{ report.type }}</span>
            </TableCell>
            <TableCell class="text-gray-600">{{ formatDate(report.generatedAt) }}</TableCell>
            <TableCell class="text-gray-600">
              <span class="px-2 py-1 text-xs bg-green-100 text-green-800 rounded-full">{{ report.status }}</span>
            </TableCell>
            <TableCell class="text-right">
              <div class="flex justify-end gap-2">
                <Button
                  variant="ghost"
                  size="icon"
                  class="rounded-full hover:bg-purple-50 hover:text-purple-900"
                  @click="downloadReport(report)">
                  <Download class="h-4 w-4" />
                </Button>
                <Button
                  variant="ghost"
                  size="icon"
                  class="rounded-full hover:bg-red-50 hover:text-red-600"
                  @click="deleteReport(report)">
                  <Trash2 class="h-4 w-4" />
                </Button>
              </div>
            </TableCell>
          </TableRow>
        </TableBody>
      </Table>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { Button } from '@/components/ui/button'
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table'
import { Plus, ClipboardList, FileText, Building, TrendingUp, Download, Trash2 } from 'lucide-vue-next'

definePageMeta({
  layout: 'default'
})

const reportStats = ref({
  responseCount: 2347,
  formCount: 128,
  organizationCount: 12,
  trendCount: 45
})

const recentReports = ref([
  {
    id: 1,
    name: 'Analyse Q1 des réponses',
    description: 'Analyse complète des réponses du premier trimestre',
    type: 'response',
    generatedAt: new Date('2024-01-15'),
    status: 'Terminé'
  },
  {
    id: 2,
    name: 'Rapport performance formulaires',
    description: 'Métriques de performance pour tous les formulaires',
    type: 'form',
    generatedAt: new Date('2024-01-10'),
    status: 'Terminé'
  },
  {
    id: 3,
    name: 'Résumé des organisations',
    description: 'Résumé de toutes les organisations',
    type: 'organization',
    generatedAt: new Date('2024-01-05'),
    status: 'Terminé'
  }
])

function selectReportType(type: string) {
  console.log('Type de rapport sélectionné:', type)
  // TODO: Implémenter la génération de rapport
}

function generateNewReport() {
  console.log('Génération d\'un nouveau rapport')
  // TODO: Implémenter la génération de rapport
}

function downloadReport(report: any) {
  console.log('Téléchargement du rapport:', report.name)
  // TODO: Implémenter le téléchargement
}

function deleteReport(report: any) {
  console.log('Suppression du rapport:', report.name)
  const index = recentReports.value.findIndex(r => r.id === report.id)
  if (index > -1) {
    recentReports.value.splice(index, 1)
  }
}

function formatDate(date: Date) {
  return new Intl.DateTimeFormat('fr-FR', {
    year: 'numeric',
    month: 'short',
    day: 'numeric'
  }).format(date)
}
</script> 