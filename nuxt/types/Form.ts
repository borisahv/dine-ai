export type FormFieldType = 
  | 'text'
  | 'number'
  | 'textarea'
  | 'select'
  | 'date'
  | 'checkbox'
  | 'radio'
  | 'email'
  | 'file'
  | 'signature'

export interface ValidationRules {
  minLength?: number
  maxLength?: number
  min?: number
  max?: number
  pattern?: string
  customValidation?: string
}

export interface ConditionalLogic {
  fieldId: string
  operator: 'equals' | 'notEquals' | 'contains' | 'greaterThan' | 'lessThan'
  value: string | number
}

export interface Calculation {
  formula: string
  dependencies: string[]
}

export interface FieldStyle {
  width: string
  height: string
  color: string
  backgroundColor: string
  fontSize: string
  customClass: string
}

export interface FormFieldOption {
  id: string
  label: string
  value: string
}

export interface FormField {
  id: string
  name: string
  type: FormFieldType
  description: string
  placeholder: string
  helpText: string
  section: string
  order: number
  isMandatory: boolean
  isConditional: boolean
  conditionalLogic: ConditionalLogic
  validation: ValidationRules
  allowFileUpload: boolean
  allowedFileTypes: string[]
  maxFileSize: number
  isSignature: boolean
  calculation: Calculation
  defaultValue: string
  style: FieldStyle
  options?: FormFieldOption[]
  showAdvanced?: boolean
}

export interface Form {
  id: string
  name: string
  fields: FormField[]
  createdAt: string
  updatedAt: string
}

export interface CreateFormFieldApi {
  name: string
  type: FormFieldType
  mandatory: boolean
  options?: string[]
  description?: string
  placeholder?: string
  helpText?: string
  section?: string
  order?: number
  isConditional?: boolean
  conditionalLogic?: ConditionalLogic
  validation?: ValidationRules
  allowFileUpload?: boolean
  allowedFileTypes?: string[]
  maxFileSize?: number
  isSignature?: boolean
  calculation?: Calculation
  defaultValue?: string
  style?: FieldStyle
}

export interface CreateFormApi {
  name: string
  description?: string
  fields: CreateFormFieldApi[]
} 