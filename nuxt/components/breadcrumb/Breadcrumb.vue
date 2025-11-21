<template>
  <Breadcrumb class="hidden md:flex bg-white rounded-xl px-6 py-3 shadow-sm border border-gray-100 items-center">
    <BreadcrumbList>
      <BreadcrumbItem>
        <BreadcrumbLink as-child>
          <NuxtLink to="/" class="flex items-center gap-1 text-gray-500 hover:text-purple-900 transition">
            <HomeIcon class="h-5 w-5" />
            <span class="sr-only">Accueil</span>
          </NuxtLink>
        </BreadcrumbLink>
      </BreadcrumbItem>
      <template v-for="menu in breadcrumbs" :key="menu.title">
        <BreadcrumbSeparator />
        <BreadcrumbItem>
          <template v-if="menu.title && menu.title.trim()">
            <BreadcrumbLink v-if="menu.url" as-child>
              <NuxtLink :to="menu.url" class="transition-colors text-gray-700 hover:text-purple-900 font-medium">
                {{ menu.title }}
              </NuxtLink>
            </BreadcrumbLink>
            <BreadcrumbPage v-else class="font-semibold text-purple-900">
              {{ menu.title }}
            </BreadcrumbPage>
          </template>
          <template v-else>
            <span class="inline-block w-16 h-4 bg-gray-100 rounded animate-pulse"></span>
          </template>
        </BreadcrumbItem>
      </template>
    </BreadcrumbList>
  </Breadcrumb>
</template>

<script lang="ts" setup>
import { HomeIcon } from 'lucide-vue-next'
import {
  Breadcrumb,
  BreadcrumbItem,
  BreadcrumbLink,
  BreadcrumbList,
  BreadcrumbPage,
  BreadcrumbSeparator,
} from '@/components/ui/breadcrumb'
import type { Breadcrumb as BreadcrumbMenu } from '~/stores/menu'

defineProps<{ breadcrumbs: BreadcrumbMenu[] }>()
</script> 