<template>
  <textarea
    :class="[
      'flex min-h-[80px] w-full rounded-md border border-gray-200 bg-white px-3 py-2 text-sm ring-offset-white placeholder:text-gray-500 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-purple-900 focus-visible:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-50',
      className
    ]"
    :value="modelValue ?? ''"
    @input="e => $emit('update:modelValue', (e.target as HTMLTextAreaElement).value || null)"
    v-bind="$attrs"
  />
</template>

<script setup lang="ts">
import { cn } from '@/lib/utils'

defineProps<{
  className?: string
  modelValue?: string | null
}>()

defineEmits<{
  (e: 'update:modelValue', value: string | null): void
}>()
</script> 