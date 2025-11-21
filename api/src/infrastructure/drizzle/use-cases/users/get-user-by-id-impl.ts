import { eq } from 'drizzle-orm'
import { injectable, inject } from 'inversify'
import { DI_TYPES } from '../../../../di-types'
import { Drizzle } from '../..'
import { User } from '../../../../domain/models/user'
import { usersTable } from '../../schema'
import { NotFound } from '../../../../domain/errors/not-found'
import { GetUserById } from '../../../../domain/use-cases/user/get-user-by-id'

@injectable()
export class GetUserByIdImpl implements GetUserById {
  constructor(
    @inject(DI_TYPES.Drizzle) private drizzle: Drizzle,
  ) {}

  async call(id: string): Promise<User> {
    const user = await this.drizzle.query.usersTable.findFirst({ where: eq(usersTable.id, id) })
    if (!user) throw new NotFound()

    return User.parse(user)
  }
}
