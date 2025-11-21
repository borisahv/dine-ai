import { inject, injectable } from 'inversify'
import { DI_TYPES } from '../../../di-types'
import { Drizzle, DrizzleTransaction } from '..'
import { responsesTable } from '../schema'
import { ResponseRepository, ResponseRepositoryCreateParam } from '../../../domain/repositories/response-repository'

@injectable()
export class ResponseRepositoryImpl implements ResponseRepository {
  constructor(
    @inject(DI_TYPES.Drizzle) private drizzle: Drizzle,
  ) {}

  async create(response: ResponseRepositoryCreateParam, tx?: DrizzleTransaction): Promise<void> {
    const db = tx ?? this.drizzle
    const values: typeof responsesTable.$inferInsert = response

    await db.insert(responsesTable).values(values)
  }
}
