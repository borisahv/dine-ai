import { ref } from 'vue'

interface ApiError {
  message: string
  status?: number
}

interface ApiResponse<T> {
  data: T | null
  error: ApiError | null
  loading: boolean
}

export function useApi() {
  const loading = ref(false)
  const error = ref<ApiError | null>(null)
  const config = useRuntimeConfig()
  const apiUrl = config.public.apiUrl

  async function fetch<T>(
    url: string,
    options: RequestInit = {}
  ): Promise<ApiResponse<T>> {
    loading.value = true
    error.value = null
    const fullUrl = new URL(url, apiUrl).toString()

    try {
      const token = localStorage.getItem('token')
      console.log('Token récupéré:', token ? `${token.substring(0, 20)}...` : 'null')
      
      const headers = new Headers({
        'Authorization': token ? `Bearer ${token}` : '',
        ...(options.headers as Record<string, string> || {}),
      })

      console.log('Headers envoyés:', Object.fromEntries(headers.entries()))

      // Ne pas ajouter Content-Type pour les requêtes DELETE
      if (options.method !== 'DELETE') {
        headers.set('Content-Type', 'application/json')
      }

      const response = await window.fetch(fullUrl, {
        ...options,
        headers,
      })

      console.log('Status de la réponse:', response.status)
      console.log('Headers de la réponse:', Object.fromEntries(response.headers.entries()))

      if (!response.ok) {
        const errorText = await response.text()
        console.error('Erreur HTTP:', response.status, errorText)
        throw new Error(`HTTP error! status: ${response.status}, message: ${errorText}`)
      }

      const data = await response.json()
      return { data, error: null, loading: false }
    } catch (e) {
      const apiError: ApiError = {
        message: e instanceof Error ? e.message : 'Une erreur est survenue',
        status: e instanceof Response ? e.status : undefined,
      }
      error.value = apiError
      return { data: null, error: apiError, loading: false }
    } finally {
      loading.value = false
    }
  }

  async function get<T>(url: string, options: RequestInit = {}): Promise<ApiResponse<T>> {
    return fetch<T>(url, { ...options, method: 'GET' })
  }

  async function post<T>(url: string, body: any, options: RequestInit = {}): Promise<ApiResponse<T>> {
    return fetch<T>(url, {
      ...options,
      method: 'POST',
      body: JSON.stringify(body),
    })
  }

  async function put<T>(url: string, body: any, options: RequestInit = {}): Promise<ApiResponse<T>> {
    return fetch<T>(url, {
      ...options,
      method: 'PUT',
      body: JSON.stringify(body),
    })
  }

  async function patch<T>(url: string, body: any, options: RequestInit = {}): Promise<ApiResponse<T>> {
    return fetch<T>(url, {
      ...options,
      method: 'PATCH',
      body: JSON.stringify(body),
    })
  }

  async function del<T>(url: string, options: RequestInit = {}): Promise<ApiResponse<T>> {
    return fetch<T>(url, { 
      ...options, 
      method: 'DELETE',
    })
  }

  return {
    loading,
    error,
    get,
    post,
    put,
    patch,
    delete: del,
  }
} 