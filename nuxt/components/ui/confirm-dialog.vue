<template>
  <div v-if="modelValue" class="fixed inset-0 z-50 flex items-center justify-center">
    <div class="fixed inset-0 bg-black/80" @click="$emit('update:modelValue', false)"></div>
    <div class="relative z-50 w-full max-w-lg rounded-lg bg-background p-6 shadow-lg">
      <h2 class="text-lg font-semibold">{{ title }}</h2>
      <p class="mt-2 text-sm text-muted-foreground">
        {{ description }}
      </p>
      <div class="mt-6 flex justify-end gap-2">
        <Button variant="outline" @click="$emit('update:modelValue', false)" :disabled="loading">
          {{ cancelText }}
        </Button>
        <Button variant="destructive" @click="$emit('confirm')" :disabled="loading">
          <Loader2 v-if="loading" class="mr-2 h-4 w-4 animate-spin" />
          {{ confirmText }}
        </Button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { Button } from './button'
import { Loader2 } from 'lucide-vue-next'

defineProps<{
  modelValue: boolean
  title: string
  description: string
  confirmText?: string
  cancelText?: string
  loading?: boolean
}>()

defineEmits<{
  'update:modelValue': [value: boolean]
  'confirm': []
}>()
</script> 