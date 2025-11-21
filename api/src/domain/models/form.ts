import { Exclude, Expose } from 'class-transformer'
import { v7 } from 'uuid'
import { User } from './user'
import DTClass, { DTParsers } from 'ts-data-class'
import { parseDate, parseNullable, parseString, withDefault } from '../parsers'
import { Organization } from './organization'
import { Project } from './project'

export type FormFieldType = 'text' | 'number' | 'textarea' | 'select' | 'multiselect' | 'date' | 'checkbox' | 'radio' | 'email' | 'file' | 'signature'

export type ValidationRules = {
  minLength?: number
  maxLength?: number
  min?: number
  max?: number
  pattern?: string
  customValidation?: string
}

export type ConditionalLogic = {
  fieldId: string
  operator: 'equals' | 'notEquals' | 'contains' | 'greaterThan' | 'lessThan'
  value: string | number | boolean
}

export type Calculation = {
  formula: string
  dependsOn: string[]
}

export type FieldStyle = {
  width?: string
  height?: string
  color?: string
  backgroundColor?: string
  fontSize?: string
  customClass?: string
}

export type FormField = {
  id: string
  name: string
  type: FormFieldType
  mandatory: boolean
  options?: string[]
  validation?: ValidationRules
  description?: string
  placeholder?: string
  helpText?: string
  order: number
  section?: string
  isConditional: boolean
  conditionalLogic?: ConditionalLogic
  allowFileUpload: boolean
  allowedFileTypes?: string[]
  maxFileSize?: number
  isSignature: boolean
  calculation?: Calculation
  defaultValue?: string
  style?: FieldStyle
}

export type Form = {
  id: string
  name: string
  organizationId: string
  projectId: string
  fields: FormField[]
  createdAt: Date
  updatedAt: Date
}

@Exclude()
export class Form extends DTClass<Form> {
  @Expose({ groups: ['default'] })
  id!: string

  @Expose({ groups: ['default'] })
  name?: string | null

  @Expose({ groups: ['default'] })
  createdAt?: Date | null

  updatedAt?: Date | null
  createdBy?: User | null
  organization?: Organization | null
  project?: Project | null

  protected get parsers(): DTParsers<Form> {
    return {
      id: (value) => withDefault(parseString, value, v7()),
      name: (value) => parseNullable(parseString, value),
      createdAt: (value) => parseNullable(parseDate, value),
      updatedAt: (value) => parseNullable(parseDate, value),
      createdBy: (value) => parseNullable((value) => User.parse(value), value),
      organization: (value) => parseNullable((value) => Organization.parse(value), value),
      project: (value) => parseNullable((value) => Project.parse(value), value),
    }
  }
}
