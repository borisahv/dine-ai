import { defineStore } from 'pinia';
import { useNuxtApp } from '#app';
import { useRouter } from 'vue-router';
import type { User } from '@/types/User';

export const useAuthStore = defineStore('auth', {
  state: () => ({
    user: null as User | null,
  }),
  actions: {
    setUser(user: User) {
      this.user = user;
    },
    clearUser() {
      this.user = null;
    },
    async fetchProfile() {
      const { $api } = useNuxtApp()
      const response = await $api.v1ProfileGet()
      if (!response.data.id || !response.data.firstName || !response.data.lastName) {
        throw new Error('Invalid user data received from server')
      }
      this.setUser({
        id: response.data.id,
        email: response.data.email ?? null,
        phoneNumber: response.data.phoneNumber ?? null,
        firstName: response.data.firstName,
        lastName: response.data.lastName,
      })
    },
    async login(email: string, password: string) {
      const { $api } = useNuxtApp()
      const response = await $api.v1LoginPost({ email, password })
      if (!response.data.token) {
        throw new Error('No token received from server')
      }
      localStorage.setItem('token', response.data.token)
      await this.fetchProfile()
      return navigateTo('/')
    },
    logout() {
      this.clearUser();
      localStorage.removeItem('token');
      return navigateTo('/login');
    },
    async register(form: { firstName: string; lastName: string; email: string; password: string; phoneNumber?: string; role?: string }) {
      const { $api } = useNuxtApp()
      // DEBUG
      console.log('DEBUG $api:', $api)
      console.log('DEBUG typeof $api.v1RegisterPost:', typeof $api.v1RegisterPost)
      console.log('DEBUG $api keys:', Object.keys($api))
      try {
        console.log('IS FUNCTION:', typeof $api.v1RegisterPost === 'function')
        console.log('PROTOTYPE:', Object.getPrototypeOf($api))
        console.log('PROTOTYPE KEYS:', Object.getOwnPropertyNames(Object.getPrototypeOf($api)))
        const response = await $api.v1RegisterPost({
          firstName: form.firstName,
          lastName: form.lastName,
          email: form.email,
          password: form.password,
          phoneNumber: form.phoneNumber,
          role: form.role,
        })
        if (!response.data.token) {
          throw new Error('Aucun token reçu du serveur')
        }
        localStorage.setItem('token', response.data.token)
        await this.fetchProfile()
      } catch (err: any) {
        if (err.response?.data?.error) {
          throw new Error(err.response.data.error)
        }
        throw err
      }
    },
  },
  getters: {
    isAuthenticated: (state: { user: User | null }): boolean => !!state.user,
    fullName: (state: { user: User | null }): string | null => {
      if (state.user) {
        return `${state.user.firstName} ${state.user.lastName}`;
      }
      return null;
    },
  },
});
