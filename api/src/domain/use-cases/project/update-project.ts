import { inject, injectable } from 'inversify'
import { DI_TYPES } from '../../../di-types'
import { ProjectRepository } from '../../repositories/project-repository'
import { Project } from '../../models/project'

export type UpdateProjectParams = {
  id: string
  name: string
  description?: string
}

@injectable()
export class UpdateProject {
  constructor(
    @inject(DI_TYPES.ProjectRepository) private projectRepository: ProjectRepository,
  ) {}

  async call(params: UpdateProjectParams): Promise<Project> {
    console.log('UpdateProject.call - params:', params)
    console.log('UpdateProject.call - description type:', typeof params.description)
    console.log('UpdateProject.call - description value:', params.description)
    console.log('UpdateProject.call - description length:', params.description?.length)
    
    const project = await this.projectRepository.update(params.id, {
      name: params.name,
      description: params.description === '' ? null : params.description,
      updatedAt: new Date(),
    })
    console.log('UpdateProject.call - updated project:', project)
    console.log('UpdateProject.call - updated project description:', project.description)
    console.log('UpdateProject.call - updated project description type:', typeof project.description)
    return project
  }
} 