<template>
  <div class="container mx-auto py-10">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Abonnements</h1>
        <p class="text-gray-500">Gérez votre abonnement et vos factures</p>
      </div>
      <Button 
        variant="outline" 
        class="rounded-full border-gray-200 hover:bg-gray-50"
        @click="navigateTo('/')"
      >
        Retour
      </Button>
    </div>

    <!-- Plan actuel -->
    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6 mb-8">
      <div class="lg:col-span-2">
        <Card>
          <CardHeader>
            <CardTitle class="flex items-center gap-2">
              <CreditCard class="h-5 w-5" />
              Plan actuel
            </CardTitle>
            <CardDescription>
              Détails de votre abonnement en cours
            </CardDescription>
          </CardHeader>
          <CardContent>
            <div class="space-y-4">
              <div class="flex items-center justify-between p-4 bg-purple-50 rounded-lg">
                <div>
                  <h3 class="font-semibold text-purple-900">Plan Pro</h3>
                  <p class="text-sm text-purple-700">€29.99/mois</p>
                </div>
                <Badge variant="secondary" class="bg-purple-100 text-purple-800">
                  Actif
                </Badge>
              </div>
              
              <div class="grid grid-cols-2 gap-4 text-sm">
                <div>
                  <p class="text-gray-600">Prochain paiement</p>
                  <p class="font-medium">15 janvier 2025</p>
                </div>
                <div>
                  <p class="text-gray-600">Méthode de paiement</p>
                  <p class="font-medium">Carte Visa ****1234</p>
                </div>
                <div>
                  <p class="text-gray-600">Organisations</p>
                  <p class="font-medium">Illimitées</p>
                </div>
                <div>
                  <p class="text-gray-600">Formulaires</p>
                  <p class="font-medium">Illimités</p>
                </div>
              </div>
            </div>
          </CardContent>
          <CardFooter class="flex gap-2">
            <Button variant="outline" size="sm" class="rounded-full border-gray-300 hover:bg-gray-50">
              <CreditCard class="h-4 w-4 mr-2" />
              Modifier le paiement
            </Button>
            <Button variant="outline" size="sm" class="rounded-full border-gray-300 hover:bg-gray-50">
              <Download class="h-4 w-4 mr-2" />
              Télécharger facture
            </Button>
          </CardFooter>
        </Card>
      </div>

      <!-- Actions rapides -->
      <div class="space-y-4">
        <Card>
          <CardHeader>
            <CardTitle class="text-lg">Actions</CardTitle>
          </CardHeader>
          <CardContent class="space-y-3">
            <Button variant="outline" class="w-full justify-start rounded-full border-gray-300 hover:bg-gray-50">
              <Settings class="h-4 w-4 mr-2" />
              Gérer l'abonnement
            </Button>
            <Button variant="outline" class="w-full justify-start rounded-full border-gray-300 hover:bg-gray-50">
              <FileText class="h-4 w-4 mr-2" />
              Historique des factures
            </Button>
            <Button variant="outline" class="w-full justify-start rounded-full border-gray-300 hover:bg-gray-50">
              <HelpCircle class="h-4 w-4 mr-2" />
              Support
            </Button>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle class="text-lg">Utilisation</CardTitle>
          </CardHeader>
          <CardContent class="space-y-4">
            <div>
              <div class="flex justify-between text-sm mb-1">
                <span>Organisations</span>
                <span>3/∞</span>
              </div>
              <div class="w-full bg-gray-200 rounded-full h-2">
                <div class="bg-purple-600 h-2 rounded-full" style="width: 30%"></div>
              </div>
            </div>
            <div>
              <div class="flex justify-between text-sm mb-1">
                <span>Formulaires</span>
                <span>12/∞</span>
              </div>
              <div class="w-full bg-gray-200 rounded-full h-2">
                <div class="bg-purple-600 h-2 rounded-full" style="width: 15%"></div>
              </div>
            </div>
            <div>
              <div class="flex justify-between text-sm mb-1">
                <span>Réponses</span>
                <span>1,247/∞</span>
              </div>
              <div class="w-full bg-gray-200 rounded-full h-2">
                <div class="bg-purple-600 h-2 rounded-full" style="width: 8%"></div>
              </div>
            </div>
          </CardContent>
        </Card>
      </div>
    </div>

    <!-- Plans disponibles -->
    <Card>
      <CardHeader>
        <CardTitle>Plans disponibles</CardTitle>
        <CardDescription>
          Comparez les différents plans et choisissez celui qui vous convient
        </CardDescription>
      </CardHeader>
      <CardContent>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
          <!-- Plan Gratuit -->
          <div class="border rounded-lg p-6 hover:shadow-md transition-shadow">
            <div class="text-center mb-4">
              <h3 class="text-xl font-semibold">Gratuit</h3>
              <p class="text-3xl font-bold text-gray-900">€0</p>
              <p class="text-gray-600">/mois</p>
            </div>
            <ul class="space-y-2 mb-6">
              <li class="flex items-center text-sm">
                <Check class="h-4 w-4 text-green-500 mr-2" />
                1 organisation
              </li>
              <li class="flex items-center text-sm">
                <Check class="h-4 w-4 text-green-500 mr-2" />
                5 formulaires
              </li>
              <li class="flex items-center text-sm">
                <Check class="h-4 w-4 text-green-500 mr-2" />
                100 réponses/mois
              </li>
              <li class="flex items-center text-sm">
                <X class="h-4 w-4 text-gray-400 mr-2" />
                Support prioritaire
              </li>
            </ul>
            <Button variant="outline" class="w-full rounded-full border-gray-300 hover:bg-gray-50" disabled>
              Plan actuel
            </Button>
          </div>

          <!-- Plan Pro -->
          <div class="border-2 border-purple-500 rounded-lg p-6 bg-purple-50 hover:shadow-md transition-shadow">
            <div class="text-center mb-4">
              <h3 class="text-xl font-semibold">Pro</h3>
              <p class="text-3xl font-bold text-purple-900">€29.99</p>
              <p class="text-gray-600">/mois</p>
            </div>
            <ul class="space-y-2 mb-6">
              <li class="flex items-center text-sm">
                <Check class="h-4 w-4 text-green-500 mr-2" />
                Organisations illimitées
              </li>
              <li class="flex items-center text-sm">
                <Check class="h-4 w-4 text-green-500 mr-2" />
                Formulaires illimités
              </li>
              <li class="flex items-center text-sm">
                <Check class="h-4 w-4 text-green-500 mr-2" />
                Réponses illimitées
              </li>
              <li class="flex items-center text-sm">
                <Check class="h-4 w-4 text-green-500 mr-2" />
                Support prioritaire
              </li>
              <li class="flex items-center text-sm">
                <Check class="h-4 w-4 text-green-500 mr-2" />
                Export avancé
              </li>
            </ul>
            <Button class="w-full bg-purple-600 rounded-full hover:bg-purple-700">
              Plan actuel
            </Button>
          </div>

          <!-- Plan Enterprise -->
          <div class="border rounded-lg p-6 hover:shadow-md transition-shadow">
            <div class="text-center mb-4">
              <h3 class="text-xl font-semibold">Enterprise</h3>
              <p class="text-3xl font-bold text-gray-900">€99.99</p>
              <p class="text-gray-600">/mois</p>
            </div>
            <ul class="space-y-2 mb-6">
              <li class="flex items-center text-sm">
                <Check class="h-4 w-4 text-green-500 mr-2" />
                Tout du plan Pro
              </li>
              <li class="flex items-center text-sm">
                <Check class="h-4 w-4 text-green-500 mr-2" />
                API personnalisée
              </li>
              <li class="flex items-center text-sm">
                <Check class="h-4 w-4 text-green-500 mr-2" />
                Support dédié
              </li>
              <li class="flex items-center text-sm">
                <Check class="h-4 w-4 text-green-500 mr-2" />
                Intégrations avancées
              </li>
              <li class="flex items-center text-sm">
                <Check class="h-4 w-4 text-green-500 mr-2" />
                SLA garanti
              </li>
            </ul>
            <Button variant="outline" class="w-full rounded-full border-gray-300 hover:bg-gray-50">
              Contacter les ventes
            </Button>
          </div>
        </div>
      </CardContent>
    </Card>

    <!-- Historique des factures -->
    <Card class="mt-8">
      <CardHeader>
        <CardTitle>Historique des factures</CardTitle>
        <CardDescription>
          Consultez vos factures précédentes
        </CardDescription>
      </CardHeader>
      <CardContent>
        <div class="space-y-4">
          <div v-for="invoice in invoices" :key="invoice.id" class="flex items-center justify-between p-4 border rounded-lg">
            <div class="flex items-center gap-4">
              <div class="p-2 bg-gray-100 rounded-lg">
                <Receipt class="h-5 w-5 text-gray-600" />
              </div>
              <div>
                <p class="font-medium">{{ invoice.description }}</p>
                <p class="text-sm text-gray-600">{{ invoice.date }}</p>
              </div>
            </div>
            <div class="flex items-center gap-4">
              <span class="font-semibold">{{ invoice.amount }}</span>
              <Button variant="outline" size="sm" class="rounded-full border-gray-300 hover:bg-gray-50">
                <Download class="h-4 w-4 mr-2" />
                Télécharger
              </Button>
            </div>
          </div>
        </div>
      </CardContent>
    </Card>
  </div>
</template>

<script setup lang="ts">
import { Card, CardContent, CardDescription, CardFooter, CardHeader, CardTitle } from '@/components/ui/card'
import { Button } from '@/components/ui/button'
import { Badge } from '@/components/ui/badge'
import { 
  CreditCard, 
  Settings, 
  FileText, 
  HelpCircle, 
  Download, 
  Check, 
  X, 
  Receipt 
} from 'lucide-vue-next'

// Données dummy pour les factures
const invoices = ref([
  {
    id: 1,
    description: 'Plan Pro - Janvier 2025',
    date: '15 janvier 2025',
    amount: '€29.99'
  },
  {
    id: 2,
    description: 'Plan Pro - Décembre 2024',
    date: '15 décembre 2024',
    amount: '€29.99'
  },
  {
    id: 3,
    description: 'Plan Pro - Novembre 2024',
    date: '15 novembre 2024',
    amount: '€29.99'
  },
  {
    id: 4,
    description: 'Plan Pro - Octobre 2024',
    date: '15 octobre 2024',
    amount: '€29.99'
  }
])
</script> 