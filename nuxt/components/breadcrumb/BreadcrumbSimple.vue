<template>
  <nav class="flex" aria-label="Breadcrumb">
    <ol class="flex items-center space-x-2">
      <li v-for="(breadcrumb, index) in breadcrumbs" :key="index" class="flex items-center">
        <template v-if="index > 0">
          <Icon name="lucide:chevron-right" class="w-4 h-4 text-gray-400 mx-2" />
        </template>
        
        <NuxtLink
          v-if="breadcrumb.url && index < breadcrumbs.length - 1"
          :to="breadcrumb.url"
          class="text-sm font-medium text-gray-500 hover:text-gray-700 transition-colors"
        >
          {{ breadcrumb.title }}
        </NuxtLink>
        
        <span
          v-else
          class="text-sm font-medium text-gray-900"
        >
          {{ breadcrumb.title }}
        </span>
      </li>
    </ol>
  </nav>
</template>

<script setup lang="ts">
import { useMenuStore } from '@/stores/menu'
import { computed } from 'vue'

const menuStore = useMenuStore()

const breadcrumbs = computed(() => menuStore.breadcrumbs)
</script> 