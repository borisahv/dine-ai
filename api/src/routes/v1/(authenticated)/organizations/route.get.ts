import { FastifyReply, FastifyRequest } from 'fastify'
import { OrganizationRepository } from '../../../../domain/repositories/organization-repository'
import { inject } from 'inversify'
import { DI_TYPES } from '../../../../di-types'
import { organizationsTable, projectsTable, userOrganizationRolesTable } from '../../../../infrastructure/drizzle/schema'
import { Drizzle } from '../../../../infrastructure/drizzle'
import { eq, inArray, sql } from 'drizzle-orm'
import { count } from 'drizzle-orm/pg-core'

export default class {
  constructor(
    @inject(DI_TYPES.OrganizationRepository) private organizationRepository: OrganizationRepository,
    @inject(DI_TYPES.Drizzle) private drizzle: Drizzle,
  ) {}

  async call(request: FastifyRequest, reply: FastifyReply) {
    const userId = request.connectedUser.id;

    // Récupérer les IDs des organisations auxquelles l'utilisateur a accès
    const userOrgs = await this.drizzle
      .select({ organizationId: userOrganizationRolesTable.organizationId })
      .from(userOrganizationRolesTable)
      .where(eq(userOrganizationRolesTable.userId, userId));

    const orgIds = userOrgs.map(o => o.organizationId);

    if (orgIds.length === 0) {
      return reply.send([]);
    }

    // Étape 1: Récupérer les organisations
    const orgs = await this.drizzle
      .select()
      .from(organizationsTable)
      .where(inArray(organizationsTable.id, orgIds));

    // Étape 2: Compter les projets pour ces organisations
    const projectCountsResult = await this.drizzle
      .select({
        organizationId: projectsTable.organizationId,
        count: sql<number>`cast(count(${projectsTable.id}) as int)`,
      })
      .from(projectsTable)
      .where(inArray(projectsTable.organizationId, orgIds))
      .groupBy(projectsTable.organizationId);
    
    // Créer une map pour un accès facile aux comptes
    const projectCountMap = projectCountsResult.reduce((acc, item) => {
      if (item.organizationId) {
        acc[item.organizationId] = item.count;
      }
      return acc;
    }, {} as Record<string, number>);

    // Étape 3: Combiner les résultats
    const finalResult = orgs.map(org => ({
      ...org,
      projectCount: projectCountMap[org.id] || 0,
    }));

    return reply.send(finalResult);
  }

  get openapi() {
    return {
      description: 'Organizations',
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
                type: 'array',
                items: {
                  $ref: '#/components/schemas/Organization',
                }
              }
            },
          },
        },
      },
    }
  }
}
