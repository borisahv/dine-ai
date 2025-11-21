import { inject, injectable } from 'inversify'
import { DI_TYPES } from '../../../di-types'
import { FormRepository } from '../../repositories/form-repository'
import { DbTransactionImpl } from '../../../infrastructure/drizzle/services/db-transaction-impl'

export interface DeleteFormInput {
  organizationId: string
  projectId: string
  formId: string
}

export interface DeleteForm {
  call(input: DeleteFormInput): Promise<void>
}

@injectable()
export class DeleteFormImpl implements DeleteForm {
  constructor(
    @inject(DI_TYPES.FormRepository)
    private formRepository: FormRepository,
    @inject(DI_TYPES.DbTransaction)
    private dbTransaction: DbTransactionImpl,
  ) {}

  async call(input: DeleteFormInput): Promise<void> {
    await this.dbTransaction.call(async (tx: unknown) => {
      // Supprimer d'abord les champs du formulaire
      await this.formRepository.deleteFields(input.formId, tx)
      // Puis supprimer le formulaire
      await this.formRepository.delete(input.organizationId, input.projectId, input.formId, tx)
    })
  }
} 