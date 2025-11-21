<template>
  <div class="space-y-6">
    <div class="space-y-4">
      <h1 class="text-2xl font-bold">{{ form.name }}</h1>

      <div v-for="section in sections" :key="section" class="space-y-4">
        <h2 v-if="section" class="text-xl font-semibold">{{ section }}</h2>

        <div v-for="field in getFieldsBySection(section)" :key="field.id" class="space-y-2">
          <div v-if="shouldShowField(field)">
            <Label :for="field.id">
              {{ field.name }}
              <span v-if="field.mandatory" class="text-red-500">*</span>
            </Label>

            <p v-if="field.description" class="text-sm text-gray-500">{{ field.description }}</p>

            <div :style="getFieldStyle(field)">
              <!-- Champ texte -->
              <Input
                v-if="field.type === 'text'"
                :id="field.id"
                v-model="formData[field.id]"
                :placeholder="field.placeholder"
                :required="field.mandatory"
                :minlength="field.validation?.minLength"
                :maxlength="field.validation?.maxLength"
                :pattern="field.validation?.pattern"
              />

              <!-- Champ nombre -->
              <Input
                v-else-if="field.type === 'number'"
                :id="field.id"
                type="number"
                v-model="formData[field.id]"
                :placeholder="field.placeholder"
                :required="field.mandatory"
                :min="field.validation?.min"
                :max="field.validation?.max"
              />

              <!-- Zone de texte -->
              <Textarea
                v-else-if="field.type === 'textarea'"
                :id="field.id"
                v-model="formData[field.id]"
                :placeholder="field.placeholder"
                :required="field.mandatory"
                :minlength="field.validation?.minLength"
                :maxlength="field.validation?.maxLength"
              />

              <!-- Liste déroulante -->
              <Select
                v-else-if="field.type === 'select'"
                v-model="formData[field.id]"
                :required="field.mandatory"
              >
                <SelectTrigger>
                  <SelectValue :placeholder="field.placeholder" />
                </SelectTrigger>
                <SelectContent>
                  <SelectItem
                    v-for="option in field.options"
                    :key="option"
                    :value="option"
                  >
                    {{ option }}
                  </SelectItem>
                </SelectContent>
              </Select>

              <!-- Date -->
              <Input
                v-else-if="field.type === 'date'"
                :id="field.id"
                type="date"
                v-model="formData[field.id]"
                :required="field.mandatory"
              />

              <!-- Case à cocher -->
              <div v-else-if="field.type === 'checkbox'" class="space-y-2">
                <div
                  v-for="option in field.options"
                  :key="option"
                  class="flex items-center space-x-2"
                >
                  <Checkbox
                    :id="`${field.id}-${option}`"
                    v-model="formData[field.id]"
                    :value="option"
                    :required="field.mandatory"
                  />
                  <Label :for="`${field.id}-${option}`">{{ option }}</Label>
                </div>
              </div>

              <!-- Boutons radio -->
              <div v-else-if="field.type === 'radio'" class="space-y-2">
                <div
                  v-for="option in field.options"
                  :key="option"
                  class="flex items-center space-x-2"
                >
                  <RadioGroup
                    v-model="formData[field.id]"
                    :required="field.mandatory"
                  >
                    <RadioGroupItem
                      :id="`${field.id}-${option}`"
                      :value="option"
                    />
                    <Label :for="`${field.id}-${option}`">{{ option }}</Label>
                  </RadioGroup>
                </div>
              </div>

              <!-- Email -->
              <Input
                v-else-if="field.type === 'email'"
                :id="field.id"
                type="email"
                v-model="formData[field.id]"
                :placeholder="field.placeholder"
                :required="field.mandatory"
                :pattern="field.validation?.pattern || '[a-z0-9._%+-]+@[a-z0-9.-]+\\.[a-z]{2,}$'"
              />

              <!-- Fichier -->
              <div v-else-if="field.type === 'file'" class="space-y-2">
                <Input
                  :id="field.id"
                  type="file"
                  @change="handleFileUpload($event, field)"
                  :required="field.mandatory"
                  :accept="field.allowedFileTypes?.join(',')"
                />
                <p v-if="field.maxFileSize" class="text-sm text-gray-500">
                  Taille maximale : {{ field.maxFileSize }} Mo
                </p>
              </div>

              <!-- Signature -->
              <div v-else-if="field.type === 'signature'" class="space-y-2">
                <div
                  ref="signaturePad"
                  class="border rounded-lg"
                  :style="{ height: '200px' }"
                ></div>
                <Button @click="clearSignature(field)">Effacer</Button>
              </div>
            </div>

            <p v-if="field.helpText" class="text-sm text-gray-500">{{ field.helpText }}</p>
          </div>
        </div>
      </div>

      <div class="flex justify-end">
        <Button @click="submit">Soumettre</Button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'
import SignaturePad from 'signature_pad'
import { FormField } from '~/types/Form'

const props = defineProps<{
  form: {
    id: string
    name: string
    fields: FormField[]
  }
}>()

const emit = defineEmits<{
  (e: 'submit', data: Record<string, any>): void
}>()

const formData = ref<Record<string, any>>({})
const signaturePads = ref<Record<string, SignaturePad>>({})

// Calculer les sections uniques
const sections = computed(() => {
  const uniqueSections = new Set(props.form.fields.map(field => field.section || ''))
  return Array.from(uniqueSections)
})

// Obtenir les champs par section
function getFieldsBySection(section: string) {
  return props.form.fields.filter(field => (field.section || '') === section)
}

// Vérifier si un champ doit être affiché (logique conditionnelle)
function shouldShowField(field: FormField) {
  if (!field.isConditional || !field.conditionalLogic) {
    return true
  }

  const { fieldId, operator, value } = field.conditionalLogic
  const dependentValue = formData.value[fieldId]

  switch (operator) {
    case 'equals':
      return dependentValue === value
    case 'notEquals':
      return dependentValue !== value
    case 'contains':
      return String(dependentValue).includes(String(value))
    case 'greaterThan':
      return Number(dependentValue) > Number(value)
    case 'lessThan':
      return Number(dependentValue) < Number(value)
    default:
      return true
  }
}

// Gérer le style personnalisé des champs
function getFieldStyle(field: FormField) {
  return {
    width: field.style?.width || '100%',
    height: field.style?.height,
    color: field.style?.color,
    backgroundColor: field.style?.backgroundColor,
    fontSize: field.style?.fontSize,
  }
}

// Gérer l'upload de fichier
async function handleFileUpload(event: Event, field: FormField) {
  const input = event.target as HTMLInputElement
  if (!input.files?.length) return

  const file = input.files[0]
  
  // Vérifier la taille du fichier
  if (field.maxFileSize && file.size > field.maxFileSize * 1024 * 1024) {
    alert(`Le fichier est trop volumineux. Taille maximale : ${field.maxFileSize} Mo`)
    return
  }

  // Vérifier le type de fichier
  if (field.allowedFileTypes && !field.allowedFileTypes.includes(file.type)) {
    alert(`Type de fichier non autorisé. Types acceptés : ${field.allowedFileTypes.join(', ')}`)
    return
  }

  // Stocker le fichier avec ses métadonnées
  formData.value[field.id] = {
    name: file.name,
    type: file.type,
    size: file.size,
    file: file // Garder une référence au fichier pour l'upload
  }
}

// Gérer la signature
onMounted(() => {
  props.form.fields.forEach(field => {
    if (field.type === 'signature') {
      const canvas = document.createElement('canvas')
      canvas.width = 300
      canvas.height = 200
      const signaturePad = new SignaturePad(canvas)
      signaturePads.value[field.id] = signaturePad
      formData.value[field.id] = signaturePad.toDataURL()
    }
  })
})

function clearSignature(field: FormField) {
  const signaturePad = signaturePads.value[field.id]
  if (signaturePad) {
    signaturePad.clear()
    formData.value[field.id] = signaturePad.toDataURL()
  }
}

// Initialiser les valeurs par défaut
watch(() => props.form.fields, (fields) => {
  fields.forEach(field => {
    if (field.defaultValue !== undefined) {
      formData.value[field.id] = field.defaultValue
    }
  })
}, { immediate: true })

// Soumettre le formulaire
function submit() {
  const formattedData = props.form.fields.map(field => {
    const value = formData.value[field.id]
    return {
      id: field.id,
      type: field.type,
      intValues: field.type === 'number' ? [Number(value)] : null,
      textValues: ['text', 'textarea', 'select', 'date', 'email'].includes(field.type) ? [String(value)] : null,
      fileValues: field.type === 'file' ? [value] : null
    }
  })

  emit('submit', formattedData)
}
</script> 