import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { OrganizationRepository } from '../../../../../../domain/repositories/organization-repository'
import { DI_TYPES } from '../../../../../../di-types'
import { Organization } from '../../../../../../domain/models/organization'

// Params de la route
// /v1/web/organizations/:organizationId
//
type ParamsType = {
  organizationId: string
}

type BodyType = {
  name: string
  description?: string | null
}

export default class {
  constructor(
    @inject(DI_TYPES.OrganizationRepository) private organizationRepository: OrganizationRepository
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType, Body: BodyType }>, reply: FastifyReply) {
    try {
      console.log('ROUTE PUT ORGANIZATION - BODY:', request.body)
      const oldOrg = await this.organizationRepository.findOneById(request.params.organizationId)
      const updatedOrg = new Organization({
        ...oldOrg,
        name: request.body.name,
        description: request.body.description ?? null,
        updatedAt: new Date(),
      })
      const updated = await this.organizationRepository.update(updatedOrg)
      return reply.send(updated)
    } catch (e: any) {
      console.error('ROUTE PUT ORGANIZATION - ERROR:', e, e?.stack)
      if (e?.message === 'Organization not found') {
        return reply.status(404).send({ error: 'Organization not found' })
      }
      return reply.status(500).send({ error: 'Internal server error' })
    }
  }

  get openapi() {
    return {
      description: 'Update organization by id',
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
      requestBody: {
        required: true,
        content: {
          'application/json': {
            schema: {
              type: 'object',
              properties: {
                name: { type: 'string' },
                description: { type: 'string' },
              },
              required: ['name'],
            },
          },
        },
      },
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
                  description: { type: 'string' },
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