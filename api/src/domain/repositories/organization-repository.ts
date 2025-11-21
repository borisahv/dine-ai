import { Organization } from '../models/organization'

export type BffMobileHomePageOrganizationsAndProjectsResultProject = {
  id: string
  name: string
}

export type MobileHomePageOrganizationsAndProjectsResult = {
  id: string
  name: string
  projects: BffMobileHomePageOrganizationsAndProjectsResultProject[]
}

export interface OrganizationRepository {
  create(model: Organization): Promise<Organization>
  findOneById(id: string): Promise<Organization>
  findAll(): Promise<Organization[]>

  // Mobile
  mobileHomePageOrganizationsAndProjects(): Promise<MobileHomePageOrganizationsAndProjectsResult[]>

  update(model: Organization): Promise<Organization>
  delete(id: string): Promise<void>
}
