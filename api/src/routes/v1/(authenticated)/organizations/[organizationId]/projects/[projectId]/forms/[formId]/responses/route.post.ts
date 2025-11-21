import { FastifyReply, FastifyRequest } from 'fastify'
import { z } from 'zod'
import { inject } from 'inversify'
import { DI_TYPES } from '../../../../../../../../../../di-types'
import { SaveResponse, SaveResponseParam } from '../../../../../../../../../../domain/use-cases/response/save-response'

type ParamsType = {
  organizationId: string
  projectId: string
  formId: string
}

export default class {
  constructor(
    @inject(DI_TYPES.SaveResponse) private saveResponse: SaveResponse,
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType }>, reply: FastifyReply) {
    const schema = z.object({
      organizationId: z.string(),
      projectId: z.string(),
      formId: z.string(),
      fields: z.array(z.object({
        id: z.string(),
        intValues: z.array(z.number()).nullable(),
        textValues: z.array(z.string()).nullable(),
        fileValues: z.array(z.object({
          name: z.string(),
          type: z.string(),
          size: z.number(),
          path: z.string()
        })).nullable()
      }))
    })

    const body = schema.parse({
      ...request.params,
      fields: request.body,
    })

    const params: SaveResponseParam = {
      ...body,
      submittedBy: request.connectedUser.id,
      responseId: null,
    }

    const result = await this.saveResponse.call(params)
    return reply.send({ id: result.id })
  }

  get openapi() {
    return {
      description: 'Add a response',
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
      requestBody: {
        content: {
          'application/json': {
            schema: {
              type: 'array',
              items: {
                type: 'object',
                properties: {
                  id: {
                    type: 'string'
                  },
                  intValues: {
                    type: 'array',
                    items: {
                      type: 'integer',
                    }
                  },
                  textValues: {
                    type: 'array',
                    items: {
                      type: 'string',
                    }
                  },
                  fileValues: {
                    type: 'array',
                    items: {
                      type: 'object',
                      properties: {
                        name: {
                          type: 'string'
                        },
                        type: {
                          type: 'string'
                        },
                        size: {
                          type: 'integer'
                        },
                        path: {
                          type: 'string'
                        }
                      }
                    }
                  },
                },
              },
            }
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
                  id: {
                    type: 'string',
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
