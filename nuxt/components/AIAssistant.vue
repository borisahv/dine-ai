<template>
  <div class="fixed bottom-6 right-6 z-50">
    <!-- Bouton principal de l'assistant -->
    <button
      @click="toggleAssistant"
      class="relative text-purple-900 bg-[radial-gradient(circle_at_50%_50%,_rgba(244,235,255,1)_0%,_rgba(235,244,250,1)_50%,_rgba(244,235,255,1)_100%)] hover:from-purple-700 hover:to-purple-800 p-4 rounded-full shadow-lg hover:shadow-xl transition-all duration-300 transform hover:scale-105"
      :class="{ 'rotate-45': isOpen }"
    >
      <Bot v-if="!isOpen" class="w-6 h-6" />
      <X v-else class="w-6 h-6" />
      
      <!-- Indicateur de pulsation -->
      <div v-if="!isOpen" class="absolute -top-1 -right-1 w-3 h-3 bg-green-400 rounded-full animate-pulse"></div>
    </button>

    <!-- Fenêtre de chat -->
    <div
      v-if="isOpen"
      class="absolute bottom-16 right-0 w-96 h-auto bg-white rounded-2xl shadow-2xl border border-gray-200 overflow-hidden transition-all duration-300"
    >
      <!-- Header -->
      <div class="bg-[radial-gradient(circle_at_50%_50%,_rgba(244,235,255,1)_0%,_rgba(235,244,250,1)_50%,_rgba(244,235,255,1)_100%)] hover:from-purple-700 hover:to-purple-800  text-purple-900 p-4">
        <div class="flex items-center justify-between">
          <div class="flex items-center gap-3">
            <div class="w-8 h-8 bg-white/20 rounded-full flex items-center justify-center">
              <Bot class="w-5 h-5" />
            </div>
            <div>
              <h3 class="font-semibold">Assistant IA</h3>
              <p class="text-xs text-green-700">En ligne • Prêt à vous aider</p>
            </div>
          </div>
          <button
            @click="toggleAssistant"
            class="text-white/80 hover:text-white transition-colors"
          >
            <X class="w-5 h-5" />
          </button>
        </div>
      </div>

      <!-- Zone de messages -->
      <div class="flex-1 p-4 overflow-y-auto h-[300px] bg-gray-50">
        <div v-for="message in messages" :key="message.id" class="mb-4">
          <!-- Message de l'assistant -->
          <div v-if="message.type === 'assistant'" class="flex gap-3">
            <div class="w-8 h-8 bg-purple-100 rounded-full flex items-center justify-center flex-shrink-0">
              <Bot class="w-4 h-4 text-purple-600" />
            </div>
            <div class="flex-1">
              <div class="bg-white rounded-2xl rounded-tl-md px-4 py-3 shadow-sm border border-gray-100">
                <p class="text-sm text-gray-800">{{ message.content }}</p>
              </div>
              <p class="text-xs text-gray-500 mt-1">{{ formatTime(message.timestamp) }}</p>
            </div>
          </div>

          <!-- Message de l'utilisateur -->
          <div v-else class="flex gap-3 justify-end">
            <div class="flex-1 max-w-[80%]">
              <div class="bg-purple-100 rounded-2xl rounded-tr-md px-4 py-3 shadow-sm">
                <p class="text-sm ">{{ message.content }}</p>
              </div>
              <p class="text-xs text-gray-500 mt-1 text-right">{{ formatTime(message.timestamp) }}</p>
            </div>
            <div class="w-8 h-8 bg-purple-600 rounded-full flex items-center justify-center flex-shrink-0">
              <User class="w-4 h-4 text-white" />
            </div>
          </div>
        </div>

        <!-- Indicateur de frappe -->
        <div v-if="isTyping" class="flex gap-3">
          <div class="w-8 h-8 bg-purple-100 rounded-full flex items-center justify-center flex-shrink-0">
            <Bot class="w-4 h-4 text-purple-600" />
          </div>
          <div class="bg-white rounded-2xl rounded-tl-md px-4 py-3 shadow-sm border border-gray-100">
            <div class="flex gap-1">
              <div class="w-2 h-2 bg-gray-400 rounded-full animate-bounce"></div>
              <div class="w-2 h-2 bg-gray-400 rounded-full animate-bounce" style="animation-delay: 0.1s"></div>
              <div class="w-2 h-2 bg-gray-400 rounded-full animate-bounce" style="animation-delay: 0.2s"></div>
            </div>
          </div>
        </div>
      </div>

      <!-- Zone de saisie -->
      <div class="p-3 border-t border-gray-200 bg-white">
        <div class="flex gap-2">
          <input
            v-model="newMessage"
            @keydown.enter="sendMessage"
            type="text"
            placeholder="Tapez votre message..."
            class="flex-1 px-4 py-2 border border-gray-200 rounded-full focus:outline-none focus:ring-2 focus:ring-gray-200 focus:border-transparent text-sm"
            :disabled="isTyping"
          />
          <button
            @click="sendMessage"
            :disabled="!newMessage.trim() || isTyping"
            class="px-4 py-2 bg-purple-900 text-white rounded-full hover:bg-purple-600 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
          >
            <Send class="w-4 h-4" />
          </button>
        </div>
        
        <!-- Suggestions rapides -->
        <div class="mt-2">
          <!-- Accordéon des suggestions -->
          <div class=" rounded-lg overflow-hidden">
            <!-- En-tête de l'accordéon -->
            <button
              @click="toggleSuggestions"
              class="w-full px-3 py-2 hover:bg-gray-100 transition-colors flex items-center justify-between text-sm font-medium text-gray-700"
            >
              <span>Suggestions rapides</span>
              <ChevronDown 
                class="w-4 h-4 transition-transform" 
                :class="{ 'rotate-180': showSuggestions }"
              />
            </button>
            
            <!-- Contenu de l'accordéon -->
            <div v-if="showSuggestions" class="bg-white border-t border-gray-200 font-medium">
              <!-- Catégorie : Création -->
              <div class="border-b border-gray-100 last:border-b-0">
            
                <div class="p-2 flex flex-wrap gap-1">
                  <button
                    v-for="suggestion in creationSuggestions"
                    :key="suggestion"
                    @click="sendQuickMessage(suggestion)"
                    :disabled="isTyping"
                    class="px-2 py-1 text-xs bg-purple-100 text-purple-700 rounded-full hover:bg-purple-200 disabled:opacity-50 transition-colors"
                  >
                    {{ suggestion }}
                  </button>
                </div>
              </div>
              
              <!-- Catégorie : Analyse -->
              <div class="border-b border-gray-100 last:border-b-0">
            
                <div class="p-2 flex flex-wrap gap-1">
                  <button
                    v-for="suggestion in analysisSuggestions"
                    :key="suggestion"
                    @click="sendQuickMessage(suggestion)"
                    :disabled="isTyping"
                    class="px-2 py-1 text-xs bg-blue-100 text-blue-700 rounded-full hover:bg-blue-200 disabled:opacity-50 transition-colors"
                  >
                    {{ suggestion }}
                  </button>
                </div>
              </div>
              
              <!-- Catégorie : Administration -->
              <div class="border-b border-gray-100 last:border-b-0">
            
                <div class="p-2 flex flex-wrap gap-1">
                  <button
                    v-for="suggestion in adminSuggestions"
                    :key="suggestion"
                    @click="sendQuickMessage(suggestion)"
                    :disabled="isTyping"
                    class="px-2 py-1 text-xs bg-green-100 text-green-700 rounded-full hover:bg-green-200 disabled:opacity-50 transition-colors"
                  >
                    {{ suggestion }}
                  </button>
                </div>
              </div>
              
              <!-- Catégorie : Support -->
              <div class="border-b border-gray-100 last:border-b-0">
              
                <div class="p-2 flex flex-wrap gap-1">
                  <button
                    v-for="suggestion in supportSuggestions"
                    :key="suggestion"
                    @click="sendQuickMessage(suggestion)"
                    :disabled="isTyping"
                    class="px-2 py-1 text-xs bg-orange-100 text-orange-700 rounded-full hover:bg-orange-200 disabled:opacity-50 transition-colors"
                  >
                    {{ suggestion }}
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { Bot, X, User, Send, ChevronDown } from 'lucide-vue-next'

interface Message {
  id: number
  type: 'user' | 'assistant'
  content: string
  timestamp: Date
}

const isOpen = ref(false)
const newMessage = ref('')
const isTyping = ref(false)
const showSuggestions = ref(false)
const messages = ref<Message[]>([
  {
    id: 1,
    type: 'assistant',
    content: 'Bonjour ! Je suis votre assistant IA. Comment puis-je vous aider aujourd\'hui ?',
    timestamp: new Date()
  }
])

// Suggestions organisées par catégories
const creationSuggestions = ref([
  'Comment créer un formulaire ?',
  'Créer un projet',
  'Gérer mes organisations'
])

const analysisSuggestions = ref([
  'Voir mes statistiques',
  'Comment analyser les réponses ?',
  'Exporter mes données'
])

const adminSuggestions = ref([
  'Gérer les permissions',
  'Optimiser mes formulaires',
  'Sécurité des données',
  'Notifications'
])

const supportSuggestions = ref([
  'Aide technique',
  'Utilisation mobile',
  'Support'
])

const toggleAssistant = () => {
  isOpen.value = !isOpen.value
}

const sendMessage = async () => {
  if (!newMessage.value.trim() || isTyping.value) return

  const userMessage: Message = {
    id: Date.now(),
    type: 'user',
    content: newMessage.value,
    timestamp: new Date()
  }

  messages.value.push(userMessage)
  const userInput = newMessage.value
  newMessage.value = ''
  isTyping.value = true

  // Simuler une réponse de l'IA
  setTimeout(() => {
    const aiResponse: Message = {
      id: Date.now() + 1,
      type: 'assistant',
      content: generateAIResponse(userInput),
      timestamp: new Date()
    }
    messages.value.push(aiResponse)
    isTyping.value = false
  }, 1500)
}

const sendQuickMessage = (suggestion: string) => {
  newMessage.value = suggestion
  sendMessage()
}

const generateAIResponse = (userInput: string): string => {
  const responses = {
    'formulaire': 'Pour créer un formulaire, allez dans "Projets" > sélectionnez un projet > cliquez sur "Nouveau formulaire". Vous pourrez alors ajouter des champs (texte, nombre, date, choix multiples, échelle) et configurer votre formulaire avec validation, logique conditionnelle, et design personnalisé.',
    'organisation': 'Pour gérer vos organisations, utilisez le menu déroulant en haut à gauche du sidebar. Vous pouvez créer, modifier, supprimer des organisations et gérer les membres avec différents niveaux de permissions (Admin, Éditeur, Lecteur, Invité).',
    'statistique': 'Vos statistiques sont disponibles dans la section "Rapports". Vous y trouverez des graphiques interactifs, analyses de tendances, taux de réponse, temps de remplissage, et export de données pour vos présentations et rapports.',
    'aide': 'Je peux vous aider avec la création de formulaires, la gestion d\'organisations, l\'analyse de données, l\'export, les permissions, l\'optimisation, la sécurité, et bien plus encore. Que souhaitez-vous savoir ?',
    'analyser': 'Pour analyser les réponses, allez dans "Rapports" > sélectionnez votre formulaire. Vous verrez des graphiques, filtres par date, comparaisons temporelles, analyses de corrélation, et pourrez exporter les données en CSV/Excel/PDF.',
    'exporter': 'Pour exporter vos données, allez dans "Rapports" > sélectionnez votre formulaire > cliquez sur "Exporter". Formats disponibles : CSV, Excel, PDF. Vous pouvez aussi programmer des exports automatiques et des rapports récurrents.',
    'permission': 'Les permissions se gèrent dans "Organisations" > "Membres". Rôles disponibles : Admin (tout), Éditeur (formulaires + réponses), Lecteur (lecture seule), Invité (réponses limitées). Chaque rôle a des droits spécifiques.',
    'optimiser': 'Pour optimiser vos formulaires : utilisez des questions courtes et claires, ajoutez des validations appropriées, testez sur mobile, utilisez la logique conditionnelle, analysez les taux d\'abandon, et A/B testez vos questions.',
    'projet': 'Pour créer un projet, allez dans "Organisations" > sélectionnez une organisation > "Nouveau projet". Les projets vous permettent d\'organiser vos formulaires par thématique, client, ou campagne. Vous pouvez aussi dupliquer des projets existants.',
    'réponse': 'Les réponses sont accessibles dans "Réponses" ou via les rapports. Vous pouvez filtrer par date, question, utilisateur, et exporter les données. Les notifications vous alertent des nouvelles réponses en temps réel.',
    'mobile': 'Dine.io est entièrement responsive ! Vos formulaires s\'adaptent automatiquement aux mobiles et tablettes. Testez toujours sur mobile avant de publier. L\'interface tactile est optimisée pour une expérience utilisateur parfaite.',
    'sécurité': 'Vos données sont sécurisées avec chiffrement SSL, sauvegardes automatiques quotidiennes, et conformité RGPD. Seuls les membres autorisés peuvent accéder aux données. Nous respectons les standards de sécurité les plus élevés.',
    'notification': 'Les notifications vous alertent des nouvelles réponses, mentions, et mises à jour importantes. Configurez vos préférences dans "Paramètres" > "Notifications". Vous pouvez recevoir des alertes par email, push, ou dans l\'app.',
    'abonnement': 'Vos abonnements sont gérés dans la section "Abonnements". Vous pouvez voir votre utilisation, factures, et planifier des mises à niveau. Contactez le support pour des questions sur votre plan.',
    'support': 'Pour le support technique, vous pouvez utiliser cet assistant, consulter la documentation, ou contacter notre équipe. Nous répondons généralement sous 24h. Votre satisfaction est notre priorité.',
    'default': 'Je comprends votre question. Pouvez-vous me donner plus de détails pour que je puisse mieux vous aider ? Vous pouvez aussi utiliser les suggestions rapides ci-dessous ou me poser une question spécifique.'
  }

  const input = userInput.toLowerCase()
  
  // Recherche par mots-clés améliorée
  if (input.includes('formulaire') || input.includes('créer') || input.includes('nouveau')) return responses.formulaire
  if (input.includes('organisation') || input.includes('gérer') || input.includes('équipe')) return responses.organisation
  if (input.includes('statistique') || input.includes('rapport') || input.includes('graphique') || input.includes('analyse')) return responses.statistique
  if (input.includes('analyser') || input.includes('analyse') || input.includes('donnée')) return responses.analyser
  if (input.includes('exporter') || input.includes('export') || input.includes('télécharger')) return responses.exporter
  if (input.includes('permission') || input.includes('rôle') || input.includes('membre') || input.includes('accès')) return responses.permission
  if (input.includes('optimiser') || input.includes('améliorer') || input.includes('performance')) return responses.optimiser
  if (input.includes('projet')) return responses.projet
  if (input.includes('réponse') || input.includes('donnée') || input.includes('résultat')) return responses.réponse
  if (input.includes('mobile') || input.includes('responsive') || input.includes('téléphone')) return responses.mobile
  if (input.includes('sécurité') || input.includes('rgpd') || input.includes('protection')) return responses.sécurité
  if (input.includes('notification') || input.includes('alerte') || input.includes('email')) return responses.notification
  if (input.includes('abonnement') || input.includes('facture') || input.includes('plan')) return responses.abonnement
  if (input.includes('support') || input.includes('aide') || input.includes('contact')) return responses.support
  if (input.includes('comment') || input.includes('comment faire')) return responses.aide
  
  return responses.default
}

const formatTime = (timestamp: Date): string => {
  return timestamp.toLocaleTimeString('fr-FR', { 
    hour: '2-digit', 
    minute: '2-digit' 
  })
}

const toggleSuggestions = () => {
  showSuggestions.value = !showSuggestions.value
}
</script> 