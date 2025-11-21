import { ref, watch, computed } from 'vue'

export interface CalculationField {
  id: string
  formula: string
  dependencies: string[]
}

export interface FormData {
  [key: string]: any
}

export function useFormCalculator() {
  const formData = ref<FormData>({})
  const calculationFields = ref<CalculationField[]>([])
  const calculatedValues = ref<FormData>({})

  // Fonction pour évaluer une formule
  const evaluateFormula = (formula: string, data: FormData): number => {
    try {
      // Remplacer les références de champs par leurs valeurs
      let processedFormula = formula
      
      // Remplacer les références comme "field_A" par les vraies valeurs
      Object.keys(data).forEach(fieldId => {
        const value = data[fieldId]
        if (value !== undefined && value !== null && value !== '') {
          // Convertir en nombre si possible
          const numValue = Number(value)
          if (!isNaN(numValue)) {
            processedFormula = processedFormula.replace(
              new RegExp(`\\b${fieldId}\\b`, 'g'), 
              numValue.toString()
            )
          }
        }
      })

      // Évaluer la formule
      const result = eval(processedFormula)
      return isNaN(result) ? 0 : result
    } catch (error) {
      console.error('Erreur dans le calcul:', error)
      return 0
    }
  }

  // Fonction pour exécuter tous les calculs
  const executeCalculations = () => {
    calculationFields.value.forEach(field => {
      const result = evaluateFormula(field.formula, formData.value)
      calculatedValues.value[field.id] = result
    })
  }

  // Watcher pour détecter les changements et recalculer
  watch(formData, () => {
    executeCalculations()
  }, { deep: true })

  // Fonction pour initialiser les champs de calcul
  const setCalculationFields = (fields: CalculationField[]) => {
    calculationFields.value = fields
    executeCalculations()
  }

  // Fonction pour mettre à jour une valeur
  const updateValue = (fieldId: string, value: any) => {
    formData.value[fieldId] = value
  }

  // Fonction pour obtenir une valeur calculée
  const getCalculatedValue = (fieldId: string) => {
    return calculatedValues.value[fieldId] || 0
  }

  // Fonction pour vérifier si un champ est calculé
  const isCalculatedField = (fieldId: string) => {
    return calculationFields.value.some(field => field.id === fieldId)
  }

  return {
    formData,
    calculatedValues,
    setCalculationFields,
    updateValue,
    getCalculatedValue,
    isCalculatedField,
    executeCalculations
  }
} 