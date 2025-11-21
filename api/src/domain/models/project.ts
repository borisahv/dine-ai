import { Exclude, Expose } from 'class-transformer'
import { v7 } from 'uuid'
import { User } from './user'
import DTClass, { DTParsers } from 'ts-data-class'
import { parseDate, parseNullable, parseString, withDefault } from '../parsers'
import { Organization } from './organization'

@Exclude()
export class Project extends DTClass<Project> {
  @Expose({ groups: ['default'] })
  id!: string

  @Expose({ groups: ['default'] })
  name?: string | null

  @Expose({ groups: ['default'] })
  description?: string | null

  @Expose({ groups: ['default'] })
  createdAt?: Date | null

  updatedAt?: Date | null
  createdBy?: User | null

  @Expose({ groups: ['default'] })
  organization?: Organization | null

  @Expose({ groups: ['default'] })
  formCount?: number | null

  protected get parsers(): DTParsers<Project> {
    return {
      id: (value) => withDefault(parseString, value, v7()),
      name: (value) => parseNullable(parseString, value),
      description: (value) => parseNullable(parseString, value),
      createdAt: (value) => parseNullable(parseDate, value),
      updatedAt: (value) => parseNullable(parseDate, value),
      createdBy: (value) => parseNullable(value => User.parse(value), value),
      organization: (value) => parseNullable(value => Organization.parse(value), value),
      formCount: (value) => parseNullable(value => Number(value), value),
    }
  }
}
