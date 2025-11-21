import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { FormRepository } from '../../../../../../../../../../domain/repositories/form-repository'
import { DI_TYPES } from '../../../../../../../../../../di-types'

type ParamsType = {
  organizationId: string
  projectId: string
  formId: string
}

export default class {
  constructor(
    @inject(DI_TYPES.FormRepository) private formRepository: FormRepository
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType }>, reply: FastifyReply) {
    const result = await this.formRepository.bffWebFindById(
      request.params.organizationId,
      request.params.projectId,
      request.params.formId
    )
    return reply.send(result)
  }

  get openapi() {
    return {
      description: 'Get form details',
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
        {
          in: 'path',
          name: 'formId',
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
                  name: {
                    type: 'string'
                  },
                  id: {
                    type: 'string'
                  },
                  fields: {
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
                        type: {
                          type: 'string'
                        },
                        mandatory: {
                          type: 'boolean'
                        },
                        options: {
                          type: 'array',
                          items: {
                            type: 'string'
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
} 