import { inject, injectable, LazyServiceIdentifier } from 'inversify';
import { DI_TYPES } from '../../../di-types'
import { Drizzle } from '..';
import { projectsTable } from '../schema'
import { BaseRepositoryImpl } from './base-repository-impl'
import { User } from '../../../domain/models/user'
import { ProjectRepository } from '../../../domain/repositories/project-repository'
import { Project } from '../../../domain/models/project'
import { Organization } from '../../../domain/models/organization';
import { sql, eq } from 'drizzle-orm'
import { NotFound } from '../../../domain/errors/not-found'

@injectable()
export class ProjectRepositoryImpl
  extends BaseRepositoryImpl<Project, typeof projectsTable>
  implements ProjectRepository {

  constructor(
    @inject(new LazyServiceIdentifier(() => DI_TYPES.Drizzle)) protected readonly db: Drizzle
  ) {
    super(db, projectsTable)
  }

  protected modelToDb(project: Project): typeof projectsTable.$inferInsert {
    console.log('ProjectRepositoryImpl.modelToDb - project:', project)
    const result = {
      id: project.id,
      createdAt: project.createdAt!,
      updatedAt: project.updatedAt!,
      name: project.name!,
      description: project.description,
      createdBy: project.createdBy!.id,
      organizationId: project.organization!.id,
    }
    console.log('ProjectRepositoryImpl.modelToDb - result:', result)
    return result
  }

  protected dbToModel(row: typeof projectsTable.$inferSelect): Project {
    console.log('ProjectRepositoryImpl.dbToModel - row:', row)
    const result = new Project({
      id: row.id,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      name: row.name,
      description: row.description,
      createdBy: new User({ id: row.createdBy }),
      organization: new Organization({ id: row.organizationId }),
    })
    console.log('ProjectRepositoryImpl.dbToModel - result:', result)
    return result
  }

  async findOneById(id: string): Promise<Project> {
    console.log('ProjectRepositoryImpl.findOneById - id:', id)
    const rows = await this.db
      .select()
      .from(projectsTable)
      .where(eq(projectsTable.id, id))

    console.log('ProjectRepositoryImpl.findOneById - rows:', rows)

    if (!rows.length) {
      throw new NotFound('Project not found')
    }

    // Compter les formulaires liés à ce projet
    const formsTable = (await import('../schema')).formsTable
    const formCountResult = await this.db
      .select({ count: sql<number>`cast(count(${formsTable.id}) as int)` })
      .from(formsTable)
      .where(eq(formsTable.projectId, id))

    const formCount = formCountResult[0]?.count ?? 0

    const result = new Project({
      id: rows[0].id,
      createdAt: rows[0].createdAt,
      updatedAt: rows[0].updatedAt,
      name: rows[0].name,
      description: rows[0].description,
      createdBy: new User({ id: rows[0].createdBy }),
      organization: new Organization({ id: rows[0].organizationId }),
      formCount: formCount
    })
    console.log('ProjectRepositoryImpl.findOneById - result:', result)
    return result
  }

  async findAllWithFormCount(): Promise<Project[]> {
    const projects = await this.db
      .select({
        id: projectsTable.id,
        name: projectsTable.name,
        createdAt: projectsTable.createdAt,
        updatedAt: projectsTable.updatedAt,
        createdBy: projectsTable.createdBy,
        organizationId: projectsTable.organizationId,
        description: projectsTable.description,
      })
      .from(projectsTable)

    // Pour chaque projet, compter les formulaires associés
    const formsTable = (await import('../schema')).formsTable
    const formCounts = await this.db
      .select({
        projectId: formsTable.projectId,
        count: sql<number>`COUNT(${formsTable.id})`,
      })
      .from(formsTable)
      .groupBy(formsTable.projectId)

    const formCountMap = new Map(formCounts.map((fc: { projectId: string; count: number }) => [fc.projectId, Number(fc.count)]))

    return projects.map((row: typeof projectsTable.$inferSelect) => {
      const project = new Project({
        id: row.id,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        name: row.name,
        description: row.description,
        createdBy: new User({ id: row.createdBy }),
        organization: new Organization({ id: row.organizationId }),
        formCount: formCountMap.get(row.id) || 0
      })
      return project
    })
  }

  async findAllByOrganizationId(organizationId: string): Promise<Project[]> {
    const projects = await this.db
      .select({
        id: projectsTable.id,
        name: projectsTable.name,
        createdAt: projectsTable.createdAt,
        updatedAt: projectsTable.updatedAt,
        createdBy: projectsTable.createdBy,
        organizationId: projectsTable.organizationId,
        description: projectsTable.description,
      })
      .from(projectsTable)
      .where(eq(projectsTable.organizationId, organizationId))

    // Pour chaque projet, compter les formulaires associés
    const formsTable = (await import('../schema')).formsTable
    const formCounts = await this.db
      .select({
        projectId: formsTable.projectId,
        count: sql<number>`COUNT(${formsTable.id})`,
      })
      .from(formsTable)
      .groupBy(formsTable.projectId)

    const formCountMap = new Map(formCounts.map((fc: { projectId: string; count: number }) => [fc.projectId, Number(fc.count)]))

    return projects.map((row: typeof projectsTable.$inferSelect) => {
      const project = new Project({
        id: row.id,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        name: row.name,
        description: row.description,
        createdBy: new User({ id: row.createdBy }),
        organization: new Organization({ id: row.organizationId }),
        formCount: formCountMap.get(row.id) || 0
      })
      return project
    })
  }

  async update(id: string, data: Partial<Project>): Promise<Project> {
    console.log('ProjectRepositoryImpl.update - id:', id)
    console.log('ProjectRepositoryImpl.update - data:', data)
    console.log('ProjectRepositoryImpl.update - data.description type:', typeof data.description)
    console.log('ProjectRepositoryImpl.update - data.description value:', data.description)

    const updateData: Partial<typeof projectsTable.$inferInsert> = {}
    
    if (data.name !== undefined && data.name !== null) {
      updateData.name = data.name
    }
    if (data.description !== undefined) {
      console.log('ProjectRepositoryImpl.update - setting description:', data.description)
      updateData.description = data.description
    }
    if (data.updatedAt !== undefined && data.updatedAt !== null) {
      updateData.updatedAt = data.updatedAt
    }

    console.log('ProjectRepositoryImpl.update - updateData:', updateData)

    // Log the SQL query that will be executed
    const query = this.db
      .update(projectsTable)
      .set(updateData)
      .where(eq(projectsTable.id, id))
      .returning()
    
    const sql = query.toSQL()
    console.log('ProjectRepositoryImpl.update - SQL query:', sql.sql)
    console.log('ProjectRepositoryImpl.update - SQL params:', sql.params)

    const updateResult = await query
    console.log('ProjectRepositoryImpl.update - updateResult:', updateResult)

    if (!updateResult.length) {
      throw new NotFound('Project not found')
    }

    const result = this.dbToModel(updateResult[0])
    console.log('ProjectRepositoryImpl.update - final result:', result)

    return result
  }

  async delete(id: string): Promise<void> {
    await this.db
      .delete(projectsTable)
      .where(eq(projectsTable.id, id))
  }
}
