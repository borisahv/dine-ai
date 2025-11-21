import { Project } from '../models/project'
import { BaseRepository } from './base-repository'

export interface ProjectRepository extends BaseRepository<Project> {
  create(model: Project): Promise<Project>
  findAllWithFormCount(): Promise<Project[]>
  findAllByOrganizationId(organizationId: string): Promise<Project[]>
  update(id: string, data: Partial<Project>): Promise<Project>
  findOneById(id: string): Promise<Project>
  delete(id: string): Promise<void>
}
