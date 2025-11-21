import { Drizzle } from '..';
import { BaseRepository } from '../../../domain/repositories/base-repository'
import { InferInsertModel, InferSelectModel, Table } from 'drizzle-orm'

export abstract class BaseRepositoryImpl<M, T extends Table> implements BaseRepository<M> {
  constructor(
    protected drizzle: Drizzle,
    protected table: T,
  ) {}

  // eslint-disable-next-line @typescript-eslint/no-unused-vars
  protected modelToDb(model: M): InferInsertModel<T> {
    throw new Error('Method not implemented.')
  }

  // eslint-disable-next-line @typescript-eslint/no-unused-vars
  protected dbToModel(row: InferSelectModel<T>): M {
    throw new Error('Method not implemented.')
  }

  async findAll(): Promise<M[]> {
    const rows = await this.drizzle
      .select()
      .from(this.table)

    return rows.map(row => this.dbToModel(row))
  }

  async create(model: M): Promise<M> {
    await this.drizzle.insert(this.table).values(this.modelToDb(model))
    return model
  }
}
