import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { OrganizationRepository } from '../../../../../domain/repositories/organization-repository'
import { DI_TYPES } from '../../../../../di-types'

export default class {
  constructor(
    @inject(DI_TYPES.OrganizationRepository) private organizationRepository: OrganizationRepository
  ) {}

  async call(request: FastifyRequest, reply: FastifyReply) {
    const userId = request.connectedUser.id
    const organizations = await this.organizationRepository
      .mobileHomePageOrganizationsAndProjects(userId);

    return reply.send({ organizations })
  }

  get openapi() {
    return {
      description: 'Mobile home page',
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
                  organizations: {
                    type: 'array',
                    items: {
                      type: 'object',
                      properties: {
                        id: {
                          type: 'string'
                        },
                        name: {
                          type: 'string'
                        },
                        projects: {
                          type: 'array',
                          items: {
                            type: 'object',
                            properties: {
                              id: {
                                type: 'string'
                              },
                              name: {
                                type: 'string'
                              },
                            },
                          }
                        },
                      },
                    }
                  },
                },
              },
            },
          },
        },
      },
    }
  }
} 