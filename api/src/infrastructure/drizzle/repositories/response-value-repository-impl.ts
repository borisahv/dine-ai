import { inject, injectable } from 'inversify'
import { DI_TYPES } from '../../../di-types'
import { Drizzle, DrizzleTransaction } from '..'
import { responseValuesTable } from '../schema'
import { ResponseValueRepository, ResponseValueRepositoryCreateParam } from '../../../domain/repositories/response-value-repository'

@injectable()
export class ResponseValueRepositoryImpl implements ResponseValueRepository {
  constructor(
    @inject(DI_TYPES.Drizzle) private drizzle: Drizzle,
  ) {}

  async create(params: ResponseValueRepositoryCreateParam[], tx?: DrizzleTransaction): Promise<void> {
    const db = tx ?? this.drizzle
    const values: typeof responseValuesTable.$inferInsert[] = params

    await db.insert(responseValuesTable).values(values)
  }
}
