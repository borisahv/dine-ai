import { Exclude, Expose } from 'class-transformer'
import DTClass, { DTParsers } from 'ts-data-class'
import { v7 } from 'uuid'
import { parseNullable, parseString, withDefault, parseDate } from '../parsers'

@Exclude()
export class User extends DTClass<User> {
  @Expose({ groups: ['default'] })
  id!: string

  @Expose({ groups: ['default'] })
  email?: string | null

  @Expose({ groups: ['default'] })
  phoneNumber?: string | null

  password?: string | null

  @Expose({ groups: ['default'] })
  firstName?: string | null

  @Expose({ groups: ['default'] })
  lastName?: string | null

  @Expose({ groups: ['default'] })
  createdAt?: Date | null

  protected get parsers(): DTParsers<User> {
    return {
      id: (value) => withDefault(parseString, value, v7()),
      email: (value) => parseNullable(parseString, value),
      password: (value) => parseNullable(parseString, value),
      phoneNumber: (value) => parseNullable(parseString, value),
      firstName: (value) => parseNullable(parseString, value),
      lastName: (value) => parseNullable(parseString, value),
      createdAt: (value) => parseNullable(parseDate, value),
      defaultRole: (value) => parseNullable(parseString, value),
    }
  }
}
