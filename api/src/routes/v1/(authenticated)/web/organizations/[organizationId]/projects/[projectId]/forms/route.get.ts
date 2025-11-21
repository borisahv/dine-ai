import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { FormRepository } from '../../../../../../../../../domain/repositories/form-repository'
import { DI_TYPES } from '../../../../../../../../../di-types'

type ParamsType = {
  organizationId: string
  projectId: string
}

export default class {
  constructor(
    @inject(DI_TYPES.FormRepository) private formRepository: FormRepository
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType }>, reply: FastifyReply) {
    const result = await this.formRepository.bffWebFindAllByProject(request.params.organizationId, request.params.projectId)
    return reply.send(result)
  }

  get openapi() {
    return {
      description: 'Form list',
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
        {
          in: 'path',
          name: 'projectId',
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
                type: 'array',
                items: {
                  type: 'object',
                  properties: {
                    name: {
                      type: 'string'
                    },
                    id: {
                      type: 'string'
                    },
                  },
                },
              }
            },
          },
        },
      },
    }
  }
} 