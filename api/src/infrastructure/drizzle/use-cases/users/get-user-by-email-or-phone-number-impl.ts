import { eq, or } from 'drizzle-orm'
import { injectable, inject } from 'inversify'
import { DI_TYPES } from '../../../../di-types'
import { Drizzle } from '../..'
import { User } from '../../../../domain/models/user'
import { usersTable } from '../../schema'
import { NotFound } from '../../../../domain/errors/not-found'
import { GetUserByEmailOrPhoneNumber } from '../../../../domain/use-cases/user/get-user-by-email-or-phone-number'

@injectable()
export class GetUserByEmailOrPhoneNumberImpl implements GetUserByEmailOrPhoneNumber {
  constructor(
    @inject(DI_TYPES.Drizzle) private drizzle: Drizzle,
  ) {}

  async call(emailOrPhoneNumber: string): Promise<User> {
    const user = await this.drizzle.query.usersTable.findFirst({ where: or(
      eq(usersTable.email, emailOrPhoneNumber),
      eq(usersTable.phoneNumber, emailOrPhoneNumber),
    ) })

    if (!user) throw new NotFound()

    return new User(user)
  }
}
