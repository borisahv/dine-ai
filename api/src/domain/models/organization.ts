import { Exclude, Expose } from 'class-transformer'
import { v7 } from 'uuid'
import { User } from './user'
import DTClass, { DTParsers } from 'ts-data-class'
import { parseDate, parseNullable, parseString, withDefault } from '../parsers'

@Exclude()
export class Organization extends DTClass<Organization> {
  @Expose({ groups: ['default'] })
  id!: string

  @Expose({ groups: ['default'] })
  name?: string | null

  @Expose({ groups: ['default'] })
  createdAt?: Date | null

  updatedAt?: Date | null
  createdBy?: User | null

  @Expose({ groups: ['default'] })
  description?: string | null

  @Expose({ groups: ['default'] })
  projectCount?: number | null

  protected get parsers(): DTParsers<Organization> {
    return {
      id: (value) => withDefault(parseString, value, v7()),
      name: (value) => parseNullable(parseString, value),
      createdAt: (value) => parseNullable(parseDate, value),
      updatedAt: (value) => parseNullable(parseDate, value),
      createdBy: (value) => parseNullable((value) => User.parse(value), value),
      description: (value) => parseNullable(parseString, value),
      projectCount: (value) => value !== undefined ? Number(value) : null,
    }
  }
}
