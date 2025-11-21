import { inject, injectable } from 'inversify'
import { DI_TYPES } from '../../../di-types'
import { FormRepository, FormRepositoryCreateParams } from '../../repositories/form-repository'
import { v7 } from 'uuid'
import { FormFieldType } from '../../models/form'
import { FormFieldRepository, FormFieldRepositoryCreateParams } from '../../repositories/form-field-repository'
import { DbTransaction } from '../../services/db-transaction'

export type CreateFormFieldParams = {
  name: string
  type: FormFieldType
  mandatory: boolean
  options?: string[] | null
  createdBy: string
}

export type CreateFormParams = {
  organizationId: string
  projectId: string
  name: string
  createdBy: string
  description?: string
  fields: CreateFormFieldParams[]
}

export type CreateFormResult = {
  id: string
}

export interface CreateForm {
  call(params: CreateFormParams): Promise<CreateFormResult>
}

@injectable()
export class CreateFormImpl implements CreateForm {
  constructor(
    @inject(DI_TYPES.FormRepository)
    private formRepository: FormRepository,
    @inject(DI_TYPES.FormFieldRepository)
    private formFieldRepository: FormFieldRepository,
    @inject(DI_TYPES.DbTransaction)
    private transaction: DbTransaction,
  ) {}

  async call(params: CreateFormParams) {
    try {
      console.log('CreateFormImpl.call - params:', params)
      const now = new Date()
      const form: FormRepositoryCreateParams = {
        id: v7(),
        name: params.name,
        description: params.description,
        createdAt: now,
        updatedAt: now,
        organizationId: params.organizationId,
        projectId: params.projectId,
        createdBy: params.createdBy,
      }
      console.log('CreateFormImpl.call - form:', form)

      const fields: FormFieldRepositoryCreateParams[] = []

      for (const fieldParam of params.fields) {
        console.log('CreateFormImpl.call - processing field:', fieldParam)
        const field: FormFieldRepositoryCreateParams = {
          id: v7(),
          name: fieldParam.name,
          createdAt: now,
          updatedAt: now,
          organizationId: params.organizationId,
          projectId: params.projectId,
          formId: form.id,
          type: fieldParam.type,
          mandatory: fieldParam.mandatory,
          options: fieldParam.options || null,
          createdBy: fieldParam.createdBy,
          description: (fieldParam as any).description,
          placeholder: (fieldParam as any).placeholder,
          helpText: (fieldParam as any).helpText,
          section: (fieldParam as any).section,
          order: (fieldParam as any).order,
          isConditional: (fieldParam as any).isConditional,
          conditionalLogic: (fieldParam as any).conditionalLogic,
          validation: (fieldParam as any).validation,
          allowFileUpload: (fieldParam as any).allowFileUpload,
          allowedFileTypes: (fieldParam as any).allowedFileTypes,
          maxFileSize: (fieldParam as any).maxFileSize,
          isSignature: (fieldParam as any).isSignature,
          calculation: (fieldParam as any).calculation,
          defaultValue: (fieldParam as any).defaultValue,
          style: (fieldParam as any).style
        }
        console.log('CreateFormImpl.call - created field:', field)
        fields.push(field)
      }

      await this.transaction.call(async (tx) => {
        console.log('CreateFormImpl.call - creating form in transaction')
        await this.formRepository.create(form, tx)
        console.log('CreateFormImpl.call - creating fields in transaction')
        await this.formFieldRepository.create(fields, tx)
      })

      return { id: form.id }
    } catch (error) {
      console.error('CreateFormImpl.call - error:', error)
      throw error
    }
  }
}
