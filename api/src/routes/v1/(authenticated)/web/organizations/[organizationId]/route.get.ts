import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { OrganizationRepository } from '../../../../../../domain/repositories/organization-repository'
import { DI_TYPES } from '../../../../../../di-types'

// Params de la route
// /v1/web/organizations/:organizationId
//
type ParamsType = {
  organizationId: string
}

export default class {
  constructor(
    @inject(DI_TYPES.OrganizationRepository) private organizationRepository: OrganizationRepository
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType }>, reply: FastifyReply) {
    try {
      const organization = await this.organizationRepository.findOneById(request.params.organizationId)
      return reply.send(organization)
    } catch (e: any) {
      if (e?.message === 'Organization not found') {
        return reply.status(404).send({ error: 'Organization not found' })
      }
      return reply.status(500).send({ error: 'Internal server error' })
    }
  }

  get openapi() {
    return {
      description: 'Get organization by id',
      security: [
        {
          Bearer: [],
        }
      ],
      parameters: [
        {
          in: 'path',
          name: 'organizationId',
          schema: {
            type: 'string'
          },
          required: true,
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
                  id: { type: 'string' },
                  name: { type: 'string' },
                  createdAt: { type: 'string', format: 'date-time' },
                  updatedAt: { type: 'string', format: 'date-time' },
                  createdBy: { type: 'object', properties: { id: { type: 'string' } } },
                },
              },
            },
          },
        },
        404: {
          description: 'Organization not found',
        },
      },
    }
  }
} 