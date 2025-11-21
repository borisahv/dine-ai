import { Container } from 'inversify'
import { DI_TYPES } from '../../di-types'
import { OrganizationRepository } from '../../domain/repositories/organization-repository'
import { OrganizationRepositoryImpl } from '../drizzle/repositories/organization-repository-impl'

const container = new Container()

container.bind<OrganizationRepository>(DI_TYPES.OrganizationRepository).to(OrganizationRepositoryImpl)

export { container } 