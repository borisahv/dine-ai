import { inject, injectable } from 'inversify'
import { DI_TYPES } from '../../../di-types'
import { User } from '../../models/user'
import { Organization } from '../../models/organization'
import { Project } from '../../models/project'
import { ProjectRepository } from '../../repositories/project-repository'

export type CreateProjectParams = {
  name: string
  description?: string
  organization: Organization
  createdBy: User
}

export interface CreateProject {
  call(params: CreateProjectParams): Promise<Project>
}

@injectable()
export class CreateProjectImpl implements CreateProject {
  constructor(
    @inject(DI_TYPES.ProjectRepository)
    private projectRepository: ProjectRepository,
  ) {}

  async call(params: CreateProjectParams): Promise<Project> {
    console.log('CreateProjectImpl.call - params:', params)
    const now = new Date()
    const project = Project.parse({
      name: params.name,
      description: params.description === '' ? null : params.description,
      createdAt: now,
      updatedAt: now,
      createdBy: params.createdBy,
      organization: params.organization,
    })
    console.log('CreateProjectImpl.call - parsed project:', project)

    const createdProject = await this.projectRepository.create(project)
    console.log('CreateProjectImpl.call - created project:', createdProject)
    return createdProject
  }
}
