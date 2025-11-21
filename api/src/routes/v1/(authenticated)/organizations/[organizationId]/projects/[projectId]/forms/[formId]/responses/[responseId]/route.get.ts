import { FastifyReply, FastifyRequest } from 'fastify'
import { GetResponseDetailsRepository } from '../../../../../../../../../../../domain/repositories/response/get-response-details-repository'
import { DI_TYPES } from '../../../../../../../../../../../di-types'
import { inject } from 'inversify'

type ParamsType = {
  organizationId: string
  projectId: string
  formId: string
  responseId: string
}

export default class {
  constructor(
    @inject(DI_TYPES.GetResponseDetailsRepository) private getResponseDetailsRepository: GetResponseDetailsRepository,
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType }>, reply: FastifyReply) {
    const result = await this.getResponseDetailsRepository
      .call(request.params)

    return reply.send(result)
  }

  get openapi() {
    return {
      description: 'Form details',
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
        {
          in: 'path',
          name: 'responseId',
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
                  createdAt: {
                    type: 'string',
                    format: 'date-time',
                  },
                  updatedAt: {
                    type: 'string',
                    format: 'date-time',
                  },
                  submittedBy: {
                    type: 'object',
                    properties: {
                      id: { type: 'string' },
                      firstName: { type: 'string' },
                      lastName: { type: 'string' },
                    },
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
                        intValues: {
                          type: 'array',
                          items: {
                            type: 'integer',
                          },
                        },
                        textValues: {
                          type: 'array',
                          items: {
                            type: 'string',
                          },
                        },
                      },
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
