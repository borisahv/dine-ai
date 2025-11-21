import { inject, injectable } from 'inversify'
import { DI_TYPES } from '../../../di-types'
import { Drizzle } from '..'
import { DbTransaction } from '../../../domain/services/db-transaction'

@injectable()
export class DbTransactionImpl implements DbTransaction {
  constructor(
    @inject(DI_TYPES.Drizzle) private drizzle: Drizzle,
  ) {}

  async call(callback: (tx: unknown) => Promise<void>): Promise<void> {
    await this.drizzle.transaction((tx) => callback(tx))
  }
}
