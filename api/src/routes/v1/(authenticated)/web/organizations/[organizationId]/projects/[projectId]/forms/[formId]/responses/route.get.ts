import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { DI_TYPES } from '../../../../../../../../../../../di-types'
import { GetResponsesForMobileResponseListPage } from '../../../../../../../../../../../domain/use-cases/response/get-responses-for-mobile-response-list-page'

type ParamsType = {
  organizationId: string
  projectId: string
  formId: string
}

export default class {
  constructor(
    @inject(DI_TYPES.GetResponsesForMobileResponseListPage) private getResponsesForMobileResponseListPage: GetResponsesForMobileResponseListPage
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType}>, reply: FastifyReply) {
    const result = await this.getResponsesForMobileResponseListPage.call(request.params)
    return reply.send(result)
  }

  get openapi() {
    return {
      description: 'Get responses',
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
                type: 'array',
                items: {
                  type: 'object',
                  properties: {
                    id: { type: 'string' },
                    submittedBy: {
                      type: 'object',
                      properties: {
                        id: { type: 'string' },
                        firstName: { type: 'string' },
                        lastName: { type: 'string' },
                      },
                    },
                    createdAt: { type: 'string', format: 'date-time', },
                    updatedAt: { type: 'string', format: 'date-time', },
                  },
                }
              }
            },
          },
        },
      },
    }
  }
} 