<template>
  <div class="flex items-center justify-center w-full h-full fixed">
    <!-- Conteneur divisé en deux colonnes -->
    <div class="grid grid-cols-2 w-full h-full">
      <!-- Premier bloc, prend 50% de la largeur -->
      <div class="bg-[#F4EBFF] bg-[radial-gradient(circle_at_50%_50%,_rgba(244,235,255,1)_0%,_rgba(235,244,250,1)_50%,_rgba(244,235,255,1)_100%)] w-full h-full flex flex-col items-center justify-center">
        <!-- Contenu du premier bloc -->
        <div class="flex flex-col items-center gap-4">
          <img src="~/public/logo_officiel.png" alt="Dine.io Logo" class="h-10 w-auto object-contain" />
        </div>
        <div class="mt-10 w-50">
          <p class="w-[570px] text-gray-700 font-medium text-center">
            Dine.ai est la solution de gestion intelligente et efficace pour les entreprises.
            <br>Elle centralise vos données, optimise vos processus et améliore la collaboration entre les membres de l'équipe.
            <br>Grâce à son interface moderne, son assistant IA intégré et ses fonctionnalités avancées, vous gagnez du temps, suivez vos performances en temps réel et prenez des décisions éclairées.
          </p>
          <p class="mt-20 text-sm small text-center text-gray-500">
            &copy; 2025 | dine.ai. Tous droits reservés
          </p>
        </div>
      </div>

      <!-- Deuxième bloc, prend 50% de la largeur -->
      <div class="flex items-center justify-center">
        <slot></slot>
      </div>
    </div>
  </div>

</template>

<script setup lang="ts">
</script>
