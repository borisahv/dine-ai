<style scoped>
.layout-container {
  display: flex;
  height: 100vh;
  width: 100%;
}

.sidebar {
  flex-shrink: 0;
  position: fixed;
  height: 100%;
  transition: width 0.2s ease-in-out;
}

.main-content {
  flex-grow: 1;
  display: flex;
  flex-direction: column;
  padding: 20px;
  transition: margin-left 0.2s ease-in-out;
}

.page-content {
  flex-grow: 1;
  overflow-y: auto;
  margin-top: 50px;
}
</style>

<template>
  <div class="layout-container">
    <SidebarProvider>
      <AppSidebar 
        class="sidebar"
        :is-collapsed="sidebarCollapsed"
        @update:is-collapsed="sidebarCollapsed = $event"
      />
      <div 
        class="main-content"
        :style="{ marginLeft: sidebarCollapsed ? '-200px' : '0' }"
      >
        <Header :breadcrumbs="breadcrumbs"></Header>
        <div class="page-content">
          <slot></slot>
        </div>
        <Footer/>
      </div>
      
    </SidebarProvider>
    
    <!-- Assistant IA flottant -->
    <AIAssistant />
  </div>
</template>

<script lang="ts" setup>
import { ref, computed } from 'vue'
import { SidebarProvider } from '@/components/ui/sidebar'
import AppSidebar from '@/components/AppSidebar.vue'
import Footer from '@/components/Footer.vue'
import AIAssistant from '@/components/AIAssistant.vue'
import Header from '@/components/Header.vue'
import { useMenuStore } from '~/stores/menu'

const menuStore = useMenuStore()
const menus = computed(() => menuStore.menus)
const breadcrumbs = computed(() => menuStore.breadcrumbs)

const sidebarCollapsed = ref(false)
</script>
