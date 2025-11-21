<template>
  <div class="container mx-auto p-6 max-w-4xl">
    <div class="mb-8">
      <h1 class="text-3xl font-bold text-gray-900 mb-2">Test du Calcul Automatique</h1>
      <p class="text-gray-600">Démonstration du système de calcul automatique dans les formulaires</p>
    </div>

    <!-- Exemple de formulaire avec calculs -->
    <div class="bg-white rounded-lg shadow-sm border p-6 mb-8">
      <h2 class="text-xl font-semibold text-gray-900 mb-4">Exemple: Calcul de devis</h2>
      
      <FormWithCalculator
        :form="sampleForm"
        :show-debug="true"
        @submit="handleFormSubmit"
      />
    </div>

    <!-- Instructions -->
    <div class="bg-blue-50 rounded-lg p-6">
      <h3 class="text-lg font-semibold text-blue-900 mb-3">Comment ça marche :</h3>
      <div class="space-y-2 text-blue-800">
        <div class="flex items-start gap-2">
          <div class="w-2 h-2 bg-blue-500 rounded-full mt-2 flex-shrink-0"></div>
          <p>Saisissez une <strong>quantité</strong> et un <strong>prix unitaire</strong></p>
        </div>
        <div class="flex items-start gap-2">
          <div class="w-2 h-2 bg-blue-500 rounded-full mt-2 flex-shrink-0"></div>
          <p>Le <strong>montant HT</strong> se calcule automatiquement (quantité × prix unitaire)</p>
        </div>
        <div class="flex items-start gap-2">
          <div class="w-2 h-2 bg-blue-500 rounded-full mt-2 flex-shrink-0"></div>
          <p>La <strong>TVA</strong> se calcule automatiquement (montant HT × 20%)</p>
        </div>
        <div class="flex items-start gap-2">
          <div class="w-2 h-2 bg-blue-500 rounded-full mt-2 flex-shrink-0"></div>
          <p>Le <strong>total TTC</strong> se calcule automatiquement (montant HT + TVA)</p>
        </div>
      </div>
    </div>

    <!-- Résultats -->
    <div v-if="lastSubmission" class="bg-green-50 rounded-lg p-6 mt-6">
      <h3 class="text-lg font-semibold text-green-900 mb-3">Dernière soumission :</h3>
      <pre class="text-sm text-green-800 bg-green-100 p-3 rounded overflow-auto">{{ JSON.stringify(lastSubmission, null, 2) }}</pre>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'

const lastSubmission = ref(null)

// Formulaire d'exemple avec calculs automatiques
const sampleForm = ref({
  id: 'test-form',
  name: 'Devis de test',
  description: 'Formulaire de démonstration avec calculs automatiques',
  fields: [
    {
      id: 'quantite',
      name: 'Quantité',
      type: 'number',
      mandatory: true,
      description: 'Nombre d\'articles',
      placeholder: 'Ex: 5'
    },
    {
      id: 'prix_unitaire',
      name: 'Prix unitaire (€)',
      type: 'number',
      mandatory: true,
      description: 'Prix par article',
      placeholder: 'Ex: 10.50'
    },
    {
      id: 'montant_ht',
      name: 'Montant HT (€)',
      type: 'number',
      mandatory: false,
      description: 'Montant hors taxes (calculé automatiquement)',
      calculation: {
        formula: 'quantite * prix_unitaire',
        dependencies: ['quantite', 'prix_unitaire']
      }
    },
    {
      id: 'tva',
      name: 'TVA (€)',
      type: 'number',
      mandatory: false,
      description: 'Taxe sur la valeur ajoutée (calculée automatiquement)',
      calculation: {
        formula: 'montant_ht * 0.2',
        dependencies: ['montant_ht']
      }
    },
    {
      id: 'total_ttc',
      name: 'Total TTC (€)',
      type: 'number',
      mandatory: false,
      description: 'Total toutes taxes comprises (calculé automatiquement)',
      calculation: {
        formula: 'montant_ht + tva',
        dependencies: ['montant_ht', 'tva']
      }
    }
  ]
})

const handleFormSubmit = (data: any) => {
  console.log('Formulaire soumis:', data)
  lastSubmission.value = data
}
</script> 