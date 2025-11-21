import { inject, injectable } from 'inversify';
import { Organization } from '../../../domain/models/organization'
import { DI_TYPES } from '../../../di-types'
import { Drizzle } from '..';
import { organizationsTable, projectsTable, userOrganizationRolesTable } from '../schema'
import { MobileHomePageOrganizationsAndProjectsResult, OrganizationRepository } from '../../../domain/repositories/organization-repository'
import { BaseRepositoryImpl } from './base-repository-impl'
import { User } from '../../../domain/models/user'
import { asc, eq, sql } from 'drizzle-orm';
import { NotFound } from '../../../domain/errors/not-found';
import { v4 as uuidv4 } from 'uuid'

@injectable()
export class OrganizationRepositoryImpl
  extends BaseRepositoryImpl<Organization, typeof organizationsTable>
  implements OrganizationRepository {

  constructor(
    @inject(DI_TYPES.Drizzle) drizzle: Drizzle,
  ) {
    super(drizzle, organizationsTable)
  }

  async create(model: Organization): Promise<Organization> {
    await super.create(model)
    await this.drizzle.insert(userOrganizationRolesTable).values({
      id: uuidv4(),
      userId: model.createdBy!.id,
      organizationId: model.id,
      role: 'admin',
      createdAt: new Date(),
      updatedAt: new Date(),
    })
    return model
  }

  async mobileHomePageOrganizationsAndProjects(userId: string): Promise<MobileHomePageOrganizationsAndProjectsResult[]> {
    // Récupérer les organisations où l'utilisateur a un rôle
    const orgRoles = await this.drizzle.select().from(userOrganizationRolesTable).where(eq(userOrganizationRolesTable.userId, userId))
    const orgIds = orgRoles.map(r => r.organizationId)
    if (orgIds.length === 0) return []
    const rows = await this.drizzle
      .select({
        organizationId: this.table.id,
        organizationName: this.table.name,
        projectId: projectsTable.id,
        projectName: projectsTable.name,
      })
      .from(this.table)
      .leftJoin(projectsTable, eq(this.table.id, projectsTable.organizationId))
      .where(orgIds.length > 0 ? (row) => orgIds.includes(row.organizationId) : undefined)
      .orderBy(asc(organizationsTable.name), asc(projectsTable.name))

    return rows.reduce((organizations, row) => {
      let organizationIndex = organizations.findIndex((organization) => organization.id === row.organizationId)

      if (organizationIndex === -1) {
        organizations.push({
          id: row.organizationId,
          name: row.organizationName,
          projects: [],
        })

        organizationIndex = organizations.length - 1
      }

      if (row.projectId) {
        organizations[organizationIndex].projects.push({
          id: row.projectId,
          name: row.projectName!,
        })
      }

      return organizations
    }, [] as MobileHomePageOrganizationsAndProjectsResult[])
  }

  async findOneById(id: string): Promise<Organization> {
    const rows = await this.drizzle
      .select()
      .from(organizationsTable)
      .where(eq(organizationsTable.id, id))

    if (!rows.length) {
      throw new NotFound('Organization not found')
    }

    // Compter les projets liés à cette organisation
    const projectCountResult = await this.drizzle
      .select({ count: sql<number>`cast(count(${projectsTable.id}) as int)` })
      .from(projectsTable)
      .where(eq(projectsTable.organizationId, id))

    const projectCount = projectCountResult[0]?.count ?? 0

    const org = new Organization({
      id: rows[0].id,
      createdAt: rows[0].createdAt,
      updatedAt: rows[0].updatedAt,
      name: rows[0].name,
      createdBy: new User({ id: rows[0].createdBy }),
      description: rows[0].description ?? null,
      projectCount: projectCount
    })
    return org
  }

  async update(model: Organization): Promise<Organization> {
    const updateData = {
      name: model.name!,
      description: model.description ?? null,
      updatedAt: new Date(),
    };

    console.log('OrganizationRepositoryImpl.update - id:', model.id);
    console.log('OrganizationRepositoryImpl.update - updateData:', updateData);

    const query = this.drizzle
      .update(organizationsTable)
      .set(updateData)
      .where(eq(organizationsTable.id, model.id))
      .returning();

    const sql = query.toSQL();
    console.log('OrganizationRepositoryImpl.update - SQL query:', sql.sql);
    console.log('OrganizationRepositoryImpl.update - SQL params:', sql.params);

    const updateResult = await query;
    console.log('OrganizationRepositoryImpl.update - updateResult:', updateResult);

    if (!updateResult.length) {
      throw new NotFound('Organization not found');
    }

    const result = this.dbToModel(updateResult[0]);
    console.log('OrganizationRepositoryImpl.update - final result:', result);

    return result;
  }

  async delete(id: string): Promise<void> {
    await this.drizzle
      .delete(organizationsTable)
      .where(eq(organizationsTable.id, id))
  }

  protected modelToDb(organization: Organization): typeof organizationsTable.$inferInsert {
    return {
      id: organization.id,
      createdAt: organization.createdAt!,
      updatedAt: organization.updatedAt!,
      name: organization.name!,
      createdBy: organization.createdBy!.id,
      description: organization.description ?? null,
    }
  }

  protected dbToModel(row: typeof organizationsTable.$inferSelect): Organization {
    return new Organization({
      id: row.id,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      name: row.name,
      createdBy: new User({ id: row.createdBy }),
      description: row.description ?? null,
    })
  }
}
