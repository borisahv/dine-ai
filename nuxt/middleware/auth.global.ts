import { useAuthStore } from '~/stores/auth'

export default defineNuxtRouteMiddleware(async (to) => {
  // Liste des routes publiques accessibles sans authentification
  const publicRoutes = ['/login', '/register']

  // Si la route de destination est publique, on laisse passer
  if (publicRoutes.includes(to.path)) {
    return
  }

  // Si nous sommes côté client, le store Pinia a déjà été initialisé
  // On peut lui faire confiance pour savoir si l'utilisateur est connecté
  if (process.client) {
    const authStore = useAuthStore()
    // Si le store dit qu'on n'est pas authentifié, on redirige
    if (!authStore.isAuthenticated) {
      return navigateTo('/login', { replace: true })
    }
    return
  }
  
  // Si nous sommes côté serveur (lors du premier chargement/refresh)
  // On doit vérifier manuellement la présence du token
  const token = useCookie('token').value
  if (!token) {
    return navigateTo('/login', { replace: true })
  }

  // Si le token existe côté serveur, on essaie de récupérer le profil utilisateur
  // pour s'assurer que le token est valide.
  const authStore = useAuthStore()
  try {
    await authStore.fetchProfile()
  } catch (error) {
    console.error('Erreur de session (token invalide?), redirection vers login.', error)
    // On nettoie le cookie invalide
    useCookie('token').value = null
    return navigateTo('/login', { replace: true })
  }
}) 