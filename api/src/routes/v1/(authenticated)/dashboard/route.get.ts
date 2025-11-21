import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { DI_TYPES } from '../../../../di-types'
import { Drizzle } from '../../../../infrastructure/drizzle'
import { formsTable, organizationsTable, projectsTable, responsesTable, userOrganizationRolesTable } from '../../../../infrastructure/drizzle/schema'
import { count, desc, eq, inArray } from 'drizzle-orm'

export default class {
  constructor(
    @inject(DI_TYPES.Drizzle) private drizzle: Drizzle,
  ) {}

  async call(request: FastifyRequest, reply: FastifyReply) {
    const userId = request.connectedUser.id
    console.log(`[Dashboard] Fetching stats for userId: ${userId}`)

    const orgRoles = await this.drizzle.select({ organizationId: userOrganizationRolesTable.organizationId }).from(userOrganizationRolesTable).where(eq(userOrganizationRolesTable.userId, userId))
    const orgIds = orgRoles.map(r => r.organizationId)
    console.log(`[Dashboard] Found organization IDs:`, orgIds)

    if (orgIds.length === 0) {
      console.log(`[Dashboard] No organizations found for user. Returning all zeros.`)
      return reply.send({ 
        organizationsCount: 0, 
        projectsCount: 0, 
        formsCount: 0, 
        responsesCount: 0,
        recentOrganizations: [],
        recentProjects: [],
      })
    }

    const organizationsCount = orgIds.length
    console.log(`[Dashboard] Organizations count: ${organizationsCount}`)

    const projectsCountResult = await this.drizzle.select({ count: count() }).from(projectsTable).where(inArray(projectsTable.organizationId, orgIds))
    const projectsCount = projectsCountResult[0].count
    console.log(`[Dashboard] Projects count: ${projectsCount}`)

    const projectsQuery = this.drizzle.select({ id: projectsTable.id }).from(projectsTable).where(inArray(projectsTable.organizationId, orgIds))

    const formsCountResult = await this.drizzle.select({ count: count() }).from(formsTable).where(inArray(formsTable.projectId, projectsQuery))
    const formsCount = formsCountResult[0].count
    console.log(`[Dashboard] Forms count: ${formsCount}`)

    const formsQuery = this.drizzle.select({ id: formsTable.id }).from(formsTable).where(inArray(formsTable.projectId, projectsQuery))

    let responsesCount = 0
    if (formsCount > 0) {
        const responsesCountResult = await this.drizzle.select({ count: count() }).from(responsesTable).where(inArray(responsesTable.formId, formsQuery))
        responsesCount = responsesCountResult[0].count
    }
    console.log(`[Dashboard] Responses count: ${responsesCount}`)

    // Get recent items
    const recentOrganizations = await this.drizzle.select({ id: organizationsTable.id, name: organizationsTable.name, createdAt: organizationsTable.createdAt }).from(organizationsTable).where(inArray(organizationsTable.id, orgIds)).orderBy(desc(organizationsTable.createdAt)).limit(5)
    const recentProjects = await this.drizzle.select({ id: projectsTable.id, name: projectsTable.name, createdAt: projectsTable.createdAt }).from(projectsTable).where(inArray(projectsTable.organizationId, orgIds)).orderBy(desc(projectsTable.createdAt)).limit(5)

    return reply.send({
      organizationsCount,
      projectsCount,
      formsCount,
      responsesCount,
      recentOrganizations,
      recentProjects,
    })
  }

  get openapi() {
    return {
      description: 'Get dashboard stats for the connected user',
      security: [
        {
          Bearer: [],
        },
      ],
      responses: {
        200: {
          description: 'Successful response',
          content: {
            'application/json': {
              schema: {
                type: 'object',
                properties: {
                  organizationsCount: { type: 'number' },
                  projectsCount: { type: 'number' },
                  formsCount: { type: 'number' },
                  responsesCount: { type: 'number' },
                  recentOrganizations: { type: 'array', items: { type: 'object' } },
                  recentProjects: { type: 'array', items: { type: 'object' } },
                },
              },
            },
          },
        },
      },
    }
  }
} 