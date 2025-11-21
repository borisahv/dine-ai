import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { DI_TYPES } from '../../../../di-types'
import { Drizzle } from '../../../../infrastructure/drizzle'
import { organizationsTable, projectsTable, formsTable, responsesTable, userOrganizationRolesTable } from '../../../../infrastructure/drizzle/schema'
import { count, eq, inArray } from 'drizzle-orm'

export default class {
  constructor(
    @inject(DI_TYPES.Drizzle) private drizzle: Drizzle,
  ) {}

  async call(request: FastifyRequest, reply: FastifyReply) {
    const userId = request.user.userId

    // Récupérer les organisations de l'utilisateur
    const orgRoles = await this.drizzle.select().from(userOrganizationRolesTable).where(eq(userOrganizationRolesTable.userId, userId))
    const orgIds = orgRoles.map(r => r.organizationId)
    const organizations = orgIds.length > 0
      ? await this.drizzle.select().from(organizationsTable).where(inArray(organizationsTable.id, orgIds))
      : []

    // Récupérer les projets liés à ces organisations
    const projects = orgIds.length > 0
      ? await this.drizzle.select().from(projectsTable).where(inArray(projectsTable.organizationId, orgIds))
      : []
    const projectIds = projects.map(p => p.id)

    // Récupérer les forms liés à ces projets
    const forms = projectIds.length > 0
      ? await this.drizzle.select().from(formsTable).where(inArray(formsTable.projectId, projectIds))
      : []

    return reply.send({
      organizations,
      projects,
      forms,
    })
  }

  get openapi() {
    return {
      description: 'Get dashboard data for the connected user',
      security: [
        {
          Bearer: [],
        }
      ],
      responses: {
        200: {
          description: 'Successful response',
          content: {
            'application/json': {
              schema: {
                type: 'object',
                properties: {
                  organizations: { type: 'array', items: { type: 'object' } },
                  projects: { type: 'array', items: { type: 'object' } },
                  forms: { type: 'array', items: { type: 'object' } },
                },
              }
            },
          },
        },
      },
    }
  }
} 