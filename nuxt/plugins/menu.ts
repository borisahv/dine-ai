import { defineNuxtPlugin, useRoute } from '#app'
import { useMenuStore } from '~/stores/menu'
import type { Breadcrumb } from '~/stores/menu'

export default defineNuxtPlugin((nuxtApp: any) => {
  const menuStore = useMenuStore()

  // Update menu when route changes
  nuxtApp.hook('page:finish', () => {
    const route = useRoute()
    menuStore.updateMenuFromRoute(route)
  })

  // Update breadcrumbs based on route
  nuxtApp.hook('page:finish', () => {
    const route = useRoute()
    const breadcrumbs = generateBreadcrumbs(route)
    menuStore.setBreadcrumbs(breadcrumbs)
  })
})

function generateBreadcrumbs(route: any): Breadcrumb[] {
  const breadcrumbs: Breadcrumb[] = []

  const path = route.path
  const pathParts = path.split('/').filter(Boolean)


  // Other pages
  if (pathParts[0] === 'reports') {
    breadcrumbs.push({ title: 'Rapports' })
  } else if (pathParts[0] === 'profile') {
    breadcrumbs.push({ title: 'Profil' })
  } else if (pathParts[0] === 'settings') {
    breadcrumbs.push({ title: 'Paramètres' })
  } else if (pathParts[0] === 'subscriptions') {
    breadcrumbs.push({ title: 'Abonnements' })
  }

  return breadcrumbs
} 