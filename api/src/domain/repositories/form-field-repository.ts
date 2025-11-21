import { FormFieldType } from '../models/form'

export type FormFieldRepositoryCreateParams = {
  id: string
  createdAt: Date
  updatedAt: Date
  organizationId: string
  projectId: string
  formId: string
  name: string
  type: FormFieldType
  mandatory: boolean
  options?: string[] | null
  createdBy: string
  description?: string
  placeholder?: string
  helpText?: string
  section?: string
  order?: number
  isConditional?: boolean
  conditionalLogic?: any
  validation?: any
  allowFileUpload?: boolean
  allowedFileTypes?: string[]
  maxFileSize?: number
  isSignature?: boolean
  calculation?: any
  defaultValue?: string
  style?: any
}

export interface FormFieldRepository {
  create(fields: FormFieldRepositoryCreateParams[], tx?: unknown): Promise<void>
  deleteByFormId(formId: string, tx?: unknown): Promise<void>
}
