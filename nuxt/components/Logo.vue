<template>
  <div class="flex items-center">
    <!-- Logo officiel -->
    <img src="~/public/logo_officiel.png" alt="Dine.io Logo" class="h-8 w-auto object-contain flex-shrink-0" />
  </div>
</template>

<script setup lang="ts">
// Composant Logo pour Dine.io utilisant le logo officiel
</script>

<style scoped>
/* Animation subtile au survol */
.logo:hover img {
  transform: scale(1.05);
  transition: transform 0.2s ease-in-out;
}
</style> 