import { inject, injectable } from 'inversify'
import { DI_TYPES } from '../../../di-types'
import { compare } from 'bcrypt'
import { sign } from 'jsonwebtoken'
import { Unauthorized } from '../../errors/unauthorized'
import { User } from '../../models/user'
import { NotFound } from '../../errors/not-found'
import { GetUserByEmailOrPhoneNumber } from '../user/get-user-by-email-or-phone-number'

@injectable()
export class Login {
  constructor(
    @inject(DI_TYPES.GetUserByEmailOrPhoneNumber)
    private getUserByEmailOrPhoneNumber: GetUserByEmailOrPhoneNumber,
    @inject(DI_TYPES.JwtSecret) private jwtSecret: string,
  ) {}

  async call(emailOrPhoneNumber: string, password: string): Promise<string> {
    let user: User
    try {
      user = await this.getUserByEmailOrPhoneNumber.call(emailOrPhoneNumber)
    } catch (error) {
      if (error instanceof NotFound) {
        throw new Unauthorized('User not found')
      }

      throw error
    }

    const ok = await compare(password, user.password!)
    if (!ok) {
      throw new Unauthorized('Incorrect password')
    }

    const payload = { userId: user.id}

    return sign(payload, this.jwtSecret, { expiresIn: '30 day'})
  }
}
