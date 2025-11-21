import { FormFieldType } from "../models/form"

export type FormRepositoryCreateParams = {
  id: string
  organizationId: string
  projectId: string
  name: string
  description?: string
  createdAt: Date
  updatedAt: Date
  createdBy: string
}

export type BffWebFindByProjectResult = {
  id: string
  name: string
  createdAt: Date
  updatedAt: Date
  createdBy: string
  user: {
    firstName: string
    lastName: string
  } | null
}

export type MobileFindAllResult = {
  id: string
  name: string
}

export type BffWebFindOneResult = {
  id: string
  name: string
  description?: string
  fields: {
    id: string
    name: string
    type: FormFieldType
    mandatory: boolean
    options?: string[]
    description?: string
    placeholder?: string
    helpText?: string
    validation?: string
    defaultValue?: string
    order?: number
    section?: string
    isConditional?: boolean
    conditionalLogic?: string
    allowFileUpload?: boolean
    allowedFileTypes?: string[]
    maxFileSize?: number
    isSignature?: boolean
    calculation?: string
    style?: string
  }[]
}

export type BffWebCreateResult = {
  id: string
  name: string
  description?: string
  fields: {
    id: string
    name: string
    type: FormFieldType
    mandatory: boolean
    options?: string[]
  }[]
}

export type BffWebUpdateResult = {
  id: string
  name: string
  description?: string
  fields: {
    id: string
    name: string
    type: FormFieldType
    mandatory: boolean
    options?: string[]
    description?: string
    placeholder?: string
    helpText?: string
    validation?: string
    defaultValue?: string
    order?: number
    section?: string
    isConditional?: boolean
    conditionalLogic?: string
    allowFileUpload?: boolean
    allowedFileTypes?: string[]
    maxFileSize?: number
    isSignature?: boolean
    calculation?: string
    style?: string
  }[]
}

export interface FormRepository {
  create(params: FormRepositoryCreateParams, tx?: unknown): Promise<void>
  update(params: FormRepositoryCreateParams, tx?: unknown): Promise<void>
  delete(organizationId: string, projectId: string, formId: string, tx?: unknown): Promise<void>
  deleteFields(formId: string, tx?: unknown): Promise<void>

  // Web
  bffWebFindAllByProject(organizationId: string, projectId: string): Promise<BffWebFindByProjectResult[]>
  bffWebFindOne(organizationId: string, projectId: string, formId: string): Promise<BffWebFindOneResult>
  bffWebCreate(organizationId: string, projectId: string, name: string, fields: Array<{ name: string, mandatory: boolean, type: FormFieldType, options?: string[] }>, userId: string, description?: string): Promise<BffWebCreateResult>
  bffWebUpdate(organizationId: string, projectId: string, formId: string, name: string, fields: Array<{ 
    name: string, 
    mandatory: boolean, 
    type: FormFieldType, 
    options?: string[]
    description?: string
    placeholder?: string
    helpText?: string
    validation?: {
      minLength?: number
      maxLength?: number
      min?: number
      max?: number
      pattern?: string
      customValidation?: string
    }
    allowFileUpload?: boolean
    allowedFileTypes?: string[]
    maxFileSize?: number
    isSignature?: boolean
    calculation?: {
      formula: string
      dependencies: string[]
    }
    defaultValue?: string
    style?: {
      width?: string
      height?: string
      color?: string
      backgroundColor?: string
      fontSize?: string
      customClass?: string
    }
    section?: string
    order?: number
    isConditional?: boolean
    conditionalLogic?: {
      fieldId: string
      operator: string
      value: string
    }
  }>, userId: string, description?: string): Promise<BffWebUpdateResult>
  bffWebDelete(organizationId: string, projectId: string, formId: string): Promise<void>
  bffWebFindById(organizationId: string, projectId: string, formId: string): Promise<BffWebFindOneResult>

  // Mobile
  mobileFindAll(organizationId: string, projectId: string): Promise<MobileFindAllResult[]>
}
