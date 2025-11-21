import { inject, injectable } from 'inversify'
import { DI_TYPES } from '../../../di-types'
import { ResponseRepository, ResponseRepositoryCreateParam } from '../../repositories/response-repository'
import { ResponseValueRepository, ResponseValueRepositoryCreateParam } from '../../repositories/response-value-repository'
import { DbTransaction } from '../../services/db-transaction'
import { v7 } from 'uuid'

export type SaveResponseParam = {
  organizationId: string
  projectId: string
  formId: string
  submittedBy: string
  responseId: string|null
  fields: {
    id: string
    intValues: number[]|null
    textValues: string[]|null
    fileValues: {
      name: string
      type: string
      size: number
      path: string
    }[]|null
  }[]
}

export type SaveResponseResult = {
  id: string
}

export interface SaveResponse {
  call(param: SaveResponseParam): Promise<SaveResponseResult>
}

@injectable()
export class SaveResponseImpl implements SaveResponse {
  constructor(
    @inject(DI_TYPES.DbTransaction) private tx: DbTransaction,
    @inject(DI_TYPES.ResponseRepository) private responseRepository: ResponseRepository,
    @inject(DI_TYPES.ResponseValueRepository) private responseValueRepository: ResponseValueRepository,
  ) {}

  async call(param: SaveResponseParam): Promise<SaveResponseResult> {
    const now = new Date()
    const response: ResponseRepositoryCreateParam = {
      id: v7(),
      createdAt: now,
      updatedAt: now,
      organizationId: param.organizationId,
      projectId: param.projectId,
      formId: param.formId,
      submittedBy: param.submittedBy,
    }

    const values: ResponseValueRepositoryCreateParam[] = param.fields.map((value) => ({
      id: v7(),
      createdAt: now,
      updatedAt: now,
      organizationId: param.organizationId,
      projectId: param.projectId,
      formId: param.formId,
      responseId: response.id,
      fieldId: value.id,
      submittedBy: param.submittedBy,
      intValues: value.intValues,
      textValues: value.textValues,
      fileValues: value.fileValues
    }))

    await this.tx.call(async (tx) => {
      await this.responseRepository.create(response, tx)
      await this.responseValueRepository.create(values, tx)
    })

    return { id: response.id }
  }
}
