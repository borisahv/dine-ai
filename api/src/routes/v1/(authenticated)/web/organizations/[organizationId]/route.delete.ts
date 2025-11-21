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
      // Vérifie que l'organisation existe
      await this.organizationRepository.findOneById(request.params.organizationId)
      // Supprime l'organisation
      await this.organizationRepository.delete(request.params.organizationId)
      return reply.status(204).send()
    } catch (e: any) {
      if (e?.message === 'Organization not found') {
        return reply.status(404).send({ error: 'Organization not found' })
      }
      return reply.status(500).send({ error: 'Internal server error' })
    }
  }

  get openapi() {
    return {
      description: 'Delete organization by id',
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
        204: {
          description: 'Organization deleted',
        },
        404: {
          description: 'Organization not found',
        },
      },
    }
  }
} 