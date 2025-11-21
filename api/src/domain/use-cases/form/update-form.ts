import { inject, injectable } from 'inversify'
import { DI_TYPES } from '../../../di-types'
import { FormRepository } from '../../repositories/form-repository'
import { FormFieldRepository } from '../../repositories/form-field-repository'
import { DbTransaction } from '../../services/db-transaction'
import { FormFieldType } from '../../models/form'

export type UpdateFormFieldParams = {
  name: string
  type: FormFieldType
  mandatory: boolean
  options?: string[] | null
}

export type UpdateFormParams = {
  organizationId: string
  projectId: string
  formId: string
  name: string
  fields: UpdateFormFieldParams[]
}

@injectable()
export class UpdateForm {
  constructor(
    @inject(DI_TYPES.FormRepository) private formRepository: FormRepository,
    @inject(DI_TYPES.FormFieldRepository) private formFieldRepository: FormFieldRepository,
    @inject(DI_TYPES.DbTransaction) private dbTransaction: DbTransaction,
  ) {}

  async call(params: UpdateFormParams) {
    try {
      console.log('UpdateForm.call - params:', params)
      const now = new Date()

      await this.dbTransaction.call(async (tx) => {
        console.log('UpdateForm.call - updating form in transaction')
        // Mettre à jour le formulaire
        await this.formRepository.update({
          id: params.formId,
          name: params.name,
          organizationId: params.organizationId,
          projectId: params.projectId,
          createdAt: now,
          updatedAt: now,
        }, tx)

        console.log('UpdateForm.call - deleting existing fields')
        // Supprimer les champs existants
        await this.formFieldRepository.deleteByFormId(params.formId, tx)

        console.log('UpdateForm.call - creating new fields')
        // Créer les nouveaux champs
        const fields = params.fields.map(field => {
          console.log('UpdateForm.call - processing field:', field)
          return {
            id: crypto.randomUUID(),
            createdAt: now,
            updatedAt: now,
            organizationId: params.organizationId,
            projectId: params.projectId,
            formId: params.formId,
            name: field.name,
            type: field.type,
            mandatory: field.mandatory,
            options: field.options || null,
          }
        })
        console.log('UpdateForm.call - created fields:', fields)
        await this.formFieldRepository.create(fields, tx)
      })

      return { id: params.formId }
    } catch (error) {
      console.error('UpdateForm.call - error:', error)
      throw error
    }
  }
} 