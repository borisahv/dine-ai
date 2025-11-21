import { defineStore } from 'pinia'

export type MenuItem = {
  title: string
  url: string
  icon?: string
  children?: MenuItem[]
  badge?: string
}

export type Menu = {
  title: string
  url: string
  icon?: string
  children?: MenuItem[]
  badge?: string
}

export type Breadcrumb = {
  title: string
  url?: string
}

type MenuState = {
  menus: Menu[]
  breadcrumbs: Breadcrumb[]
  currentOrganizationId?: string
  currentProjectId?: string
  currentFormId?: string
  isCollapsed: boolean
}

function getInitialSidebarCollapsed() {
  if (typeof window !== 'undefined') {
    return localStorage.getItem('sidebarCollapsed') === 'true';
  }
  return false;
}

export const useMenuStore = defineStore('menu', {
  state: (): MenuState => ({
    menus: [
      {
        title: 'Tableau de bord',
        url: '/',
        icon: 'lucide:home'
      },
      {
        title: 'Organisations',
        url: '/organizations',
        icon: 'lucide:building'
      },
      {
        title: 'Formulaires',
        url: '/forms',
        icon: 'lucide:file-text'
      },
      {
        title: 'Réponses',
        url: '/responses',
        icon: 'lucide:clipboard-list'
      },
      {
        title: 'Analyses',
        url: '/stats',
        icon: 'lucide:bar-chart-3'
      },
      {
        title: 'Rapports',
        url: '/reports',
        icon: 'lucide:file-bar-chart'
      },
      {
        title: 'Abonnements',
        url: '/subscriptions',
        icon: 'lucide:credit-card'
      },
      {
        title: 'Profil',
        url: '/profile',
        icon: 'lucide:user'
      },
      {
        title: 'Paramètres',
        url: '/settings',
        icon: 'lucide:settings'
      }
    ],
    breadcrumbs: [],
    currentOrganizationId: undefined,
    currentProjectId: undefined,
    currentFormId: undefined,
    isCollapsed: getInitialSidebarCollapsed()
  }),
  actions: {
    toggleCollapse() {
      this.isCollapsed = !this.isCollapsed
      if (typeof window !== 'undefined') {
        localStorage.setItem('sidebarCollapsed', this.isCollapsed ? 'true' : 'false')
      }
    },
    setCollapse(value: boolean) {
      this.isCollapsed = value
      if (typeof window !== 'undefined') {
        localStorage.setItem('sidebarCollapsed', value ? 'true' : 'false')
      }
    },
    setBaseMenu(this: any) {
      this.menus = [
        {
          title: 'Tableau de bord',
          url: '/',
          icon: 'lucide:home'
        },
        {
          title: 'Organisations',
          url: '/organizations',
          icon: 'lucide:building'
        },
        {
          title: 'Formulaires',
          url: '/forms',
          icon: 'lucide:file-text'
        },
        {
          title: 'Réponses',
          url: '/responses',
          icon: 'lucide:clipboard-list'
        },
        {
          title: 'Analyses',
          url: '/stats',
          icon: 'lucide:bar-chart-3'
        },
        {
          title: 'Rapports',
          url: '/reports',
          icon: 'lucide:file-bar-chart'
        },
        {
          title: 'Abonnements',
          url: '/subscriptions',
          icon: 'lucide:credit-card'
        },
        {
          title: 'Profil',
          url: '/profile',
          icon: 'lucide:user'
        },
        {
          title: 'Paramètres',
          url: '/settings',
          icon: 'lucide:settings'
        }
      ]
    },
    setOrganizationMenu(this: any, organizationId: string, organizationName: string) {
      this.currentOrganizationId = organizationId
      this.menus = [
        {
          title: 'Tableau de bord',
          url: '/',
          icon: 'lucide:home'
        },
        {
          title: 'Organisations',
          url: '/organizations',
          icon: 'lucide:building'
        },
        {
          title: organizationName,
          url: `/organizations/${organizationId}`,
          icon: 'lucide:building-2',
          children: [
            {
              title: 'Aperçu',
              url: `/organizations/${organizationId}/details`,
              icon: 'lucide:eye'
            },
            {
              title: 'Modifier',
              url: `/organizations/${organizationId}/edit`,
              icon: 'lucide:edit'
            },
            {
              title: 'Projets',
              url: `/organizations/${organizationId}/projects`,
              icon: 'lucide:folder'
            }
          ]
        },
        {
          title: 'Formulaires',
          url: '/forms',
          icon: 'lucide:file-text'
        },
        {
          title: 'Réponses',
          url: '/responses',
          icon: 'lucide:clipboard-list'
        },
        {
          title: 'Analyses',
          url: '/stats',
          icon: 'lucide:bar-chart-3'
        },
        {
          title: 'Rapports',
          url: '/reports',
          icon: 'lucide:file-bar-chart'
        },
        {
          title: 'Abonnements',
          url: '/subscriptions',
          icon: 'lucide:credit-card'
        },
        {
          title: 'Profil',
          url: '/profile',
          icon: 'lucide:user'
        },
        {
          title: 'Paramètres',
          url: '/settings',
          icon: 'lucide:settings'
        }
      ]
    },
    setProjectMenu(this: any, organizationId: string, organizationName: string, projectId: string, projectName: string) {
      this.currentOrganizationId = organizationId
      this.currentProjectId = projectId
      this.menus = [
        {
          title: 'Tableau de bord',
          url: '/',
          icon: 'lucide:home'
        },
        {
          title: 'Organisations',
          url: '/organizations',
          icon: 'lucide:building'
        },
        {
          title: organizationName,
          url: `/organizations/${organizationId}`,
          icon: 'lucide:building-2',
          children: [
            {
              title: 'Aperçu',
              url: `/organizations/${organizationId}`,
              icon: 'lucide:eye'
            },
            {
              title: 'Modifier',
              url: `/organizations/${organizationId}/edit`,
              icon: 'lucide:edit'
            },
            {
              title: 'Projets',
              url: `/organizations/${organizationId}/projects`,
              icon: 'lucide:folder'
            }
          ]
        },
        {
          title: projectName,
          url: `/organizations/${organizationId}/projects/${projectId}`,
          icon: 'lucide:folder-open',
          children: [
            {
              title: 'Aperçu',
              url: `/organizations/${organizationId}/projects/${projectId}/details`,
              icon: 'lucide:eye'
            },
            {
              title: 'Modifier',
              url: `/organizations/${organizationId}/projects/${projectId}/edit`,
              icon: 'lucide:edit'
            },
            {
              title: 'Formulaires',
              url: `/organizations/${organizationId}/projects/${projectId}/forms`,
              icon: 'lucide:file-text'
            }
          ]
        },
        {
          title: 'Formulaires',
          url: '/forms',
          icon: 'lucide:file-text'
        },
        {
          title: 'Réponses',
          url: '/responses',
          icon: 'lucide:clipboard-list'
        },
        {
          title: 'Analyses',
          url: '/stats',
          icon: 'lucide:bar-chart-3'
        },
        {
          title: 'Rapports',
          url: '/reports',
          icon: 'lucide:file-bar-chart'
        },
        {
          title: 'Abonnements',
          url: '/subscriptions',
          icon: 'lucide:credit-card'
        },
        {
          title: 'Profil',
          url: '/profile',
          icon: 'lucide:user'
        },
        {
          title: 'Paramètres',
          url: '/settings',
          icon: 'lucide:settings'
        }
      ]
    },
    setFormMenu(this: any, organizationId: string, organizationName: string, projectId: string, projectName: string, formId: string, formName: string) {
      this.currentOrganizationId = organizationId
      this.currentProjectId = projectId
      this.currentFormId = formId
      this.menus = [
        {
          title: 'Tableau de bord',
          url: '/',
          icon: 'lucide:home'
        },
        {
          title: 'Organisations',
          url: '/organizations',
          icon: 'lucide:building'
        },
        {
          title: organizationName,
          url: `/organizations/${organizationId}`,
          icon: 'lucide:building-2',
          children: [
            {
              title: 'Aperçu',
              url: `/organizations/${organizationId}/details`,
              icon: 'lucide:eye'
            },
            {
              title: 'Modifier',
              url: `/organizations/${organizationId}/edit`,
              icon: 'lucide:edit'
            },
            {
              title: 'Projets',
              url: `/organizations/${organizationId}/projects`,
              icon: 'lucide:folder'
            }
          ]
        },
        {
          title: projectName,
          url: `/organizations/${organizationId}/projects/${projectId}`,
          icon: 'lucide:folder-open',
          children: [
            {
              title: 'Aperçu',
              url: `/organizations/${organizationId}/projects/${projectId}/details`,
              icon: 'lucide:eye'
            },
            {
              title: 'Modifier',
              url: `/organizations/${organizationId}/projects/${projectId}/edit`,
              icon: 'lucide:edit'
            },
            {
              title: 'Formulaires',
              url: `/organizations/${organizationId}/projects/${projectId}/forms`,
              icon: 'lucide:file-text'
            }
          ]
        },
        {
          title: formName,
          url: `/organizations/${organizationId}/projects/${projectId}/forms/${formId}`,
          icon: 'lucide:file-text',
          children: [
            {
              title: 'Aperçu',
              url: `/organizations/${organizationId}/projects/${projectId}/forms/${formId}/details`,
              icon: 'lucide:eye'
            },
            {
              title: 'Modifier',
              url: `/organizations/${organizationId}/projects/${projectId}/forms/${formId}/edit`,
              icon: 'lucide:edit'
            },
            {
              title: 'Réponses',
              url: `/organizations/${organizationId}/projects/${projectId}/forms/${formId}/responses`,
              icon: 'lucide:clipboard-list'
            }
          ]
        },
        {
          title: 'Formulaires',
          url: '/forms',
          icon: 'lucide:file-text'
        },
        {
          title: 'Réponses',
          url: '/responses',
          icon: 'lucide:clipboard-list'
        },
        {
          title: 'Analyses',
          url: '/stats',
          icon: 'lucide:bar-chart-3'
        },
        {
          title: 'Rapports',
          url: '/reports',
          icon: 'lucide:file-bar-chart'
        },
        {
          title: 'Abonnements',
          url: '/subscriptions',
          icon: 'lucide:credit-card'
        },
        {
          title: 'Profil',
          url: '/profile',
          icon: 'lucide:user'
        },
        {
          title: 'Paramètres',
          url: '/settings',
          icon: 'lucide:settings'
        }
      ]
    },
    updateMenuFromRoute(this: any, route: any) {
      // Extract IDs from route path
      const path = route.path
      const pathParts = path.split('/').filter(Boolean)
      // Reset context
      this.clearContext()
      // Check for organization context
      if (pathParts[0] === 'organizations' && pathParts[1]) {
        const organizationId = pathParts[1]
        // TODO: Fetch organization name from API or store
        this.setOrganizationMenu(organizationId, 'Organization')
        // Check for project context
        if (pathParts[2] === 'projects' && pathParts[3]) {
          const projectId = pathParts[3]
          // TODO: Fetch project name from API or store
          this.setProjectMenu(organizationId, 'Organization', projectId, 'Project')
          // Check for form context
          if (pathParts[4] === 'forms' && pathParts[5]) {
            const formId = pathParts[5]
            // TODO: Fetch form name from API or store
            this.setFormMenu(organizationId, 'Organization', projectId, 'Project', formId, 'Form')
          }
        }
      }
    },
    setBreadcrumbs(this: any, breadcrumbs: Breadcrumb[]) {
      this.breadcrumbs = breadcrumbs
    },
    clearContext(this: any) {
      this.currentOrganizationId = undefined
      this.currentProjectId = undefined
      this.currentFormId = undefined
      this.setBaseMenu()
    }
  },
})
