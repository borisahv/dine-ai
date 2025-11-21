import { inject, injectable } from 'inversify'
import { DI_TYPES } from '../../../di-types'
import { User } from '../../models/user'
import { Organization } from '../../models/organization'
import { OrganizationRepository } from '../../repositories/organization-repository'

export type CreateOrganizationParams = {
  name: string
  description?: string | null
  createdBy: User
}

export interface CreateOrganization {
  call(params: CreateOrganizationParams): Promise<Organization>
}

@injectable()
export class CreateOrganizationImpl implements CreateOrganization {
  constructor(
    @inject(DI_TYPES.OrganizationRepository)
    private organizationRepository: OrganizationRepository,
  ) {}

  async call(params: CreateOrganizationParams) {
    const now = new Date()
    const organization = Organization.parse({
      name: params.name,
      description: params.description ?? null,
      createdAt: now,
      updatedAt: now,
      createdBy: params.createdBy,
    })

    await this.organizationRepository.create(organization)
    return organization
  }
}
