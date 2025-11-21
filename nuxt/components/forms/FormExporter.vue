<template>
  <div class="space-y-4">
    <div class="flex items-center gap-4">
      <Button @click="exportToCsv">Exporter en CSV</Button>
      <Button @click="exportToPdf">Exporter en PDF</Button>
    </div>

    <div v-if="error" class="text-red-500">
      {{ error }}
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { FormField } from '~/types/Form'
import { jsPDF } from 'jspdf'
import 'jspdf-autotable'

const props = defineProps<{
  form: {
    id: string
    name: string
    fields: FormField[]
  }
  responses: Array<{
    id: string
    submittedBy: {
      id: string
      firstName: string
      lastName: string
    }
    createdAt: string
    fields: Array<{
      id: string
      name: string
      type: string
      intValues: number[] | null
      textValues: string[] | null
    }>
  }>
}>()

const error = ref<string | null>(null)

// Exporter en CSV
function exportToCsv() {
  try {
    error.value = null

    // Préparer les en-têtes
    const headers = [
      'ID',
      'Soumis par',
      'Date de soumission',
      ...props.form.fields.map(field => field.name)
    ]

    // Préparer les données
    const rows = props.responses.map(response => {
      const fieldValues = props.form.fields.map(field => {
        const responseField = response.fields.find(f => f.id === field.id)
        if (!responseField) return ''

        if (responseField.intValues) {
          return responseField.intValues.join(', ')
        }
        if (responseField.textValues) {
          return responseField.textValues.join(', ')
        }
        return ''
      })

      return [
        response.id,
        `${response.submittedBy.firstName} ${response.submittedBy.lastName}`,
        new Date(response.createdAt).toLocaleString(),
        ...fieldValues
      ]
    })

    // Créer le contenu CSV
    const csvContent = [
      headers.join(','),
      ...rows.map(row => row.join(','))
    ].join('\n')

    // Créer et télécharger le fichier
    const blob = new Blob([csvContent], { type: 'text/csv;charset=utf-8;' })
    const link = document.createElement('a')
    const url = URL.createObjectURL(blob)
    link.setAttribute('href', url)
    link.setAttribute('download', `${props.form.name}_responses.csv`)
    link.style.visibility = 'hidden'
    document.body.appendChild(link)
    link.click()
    document.body.removeChild(link)
  } catch (err) {
    console.error('Erreur lors de l\'export CSV:', err)
    error.value = 'Erreur lors de l\'export CSV'
  }
}

// Exporter en PDF
function exportToPdf() {
  try {
    error.value = null

    // Créer le document PDF
    const doc = new jsPDF()

    // Ajouter le titre
    doc.setFontSize(20)
    doc.text(props.form.name, 14, 15)

    // Ajouter la date d'export
    doc.setFontSize(10)
    doc.text(`Exporté le ${new Date().toLocaleString()}`, 14, 25)

    // Préparer les données pour le tableau
    const tableData = props.responses.map(response => {
      const fieldValues = props.form.fields.map(field => {
        const responseField = response.fields.find(f => f.id === field.id)
        if (!responseField) return ''

        if (responseField.intValues) {
          return responseField.intValues.join(', ')
        }
        if (responseField.textValues) {
          return responseField.textValues.join(', ')
        }
        return ''
      })

      return [
        response.id,
        `${response.submittedBy.firstName} ${response.submittedBy.lastName}`,
        new Date(response.createdAt).toLocaleString(),
        ...fieldValues
      ]
    })

    // Ajouter le tableau
    doc.autoTable({
      head: [['ID', 'Soumis par', 'Date de soumission', ...props.form.fields.map(field => field.name)]],
      body: tableData,
      startY: 30,
      theme: 'grid',
      styles: {
        fontSize: 8,
        cellPadding: 2
      },
      headStyles: {
        fillColor: [66, 139, 202],
        textColor: 255
      }
    })

    // Sauvegarder le PDF
    doc.save(`${props.form.name}_responses.pdf`)
  } catch (err) {
    console.error('Erreur lors de l\'export PDF:', err)
    error.value = 'Erreur lors de l\'export PDF'
  }
}
</script> 