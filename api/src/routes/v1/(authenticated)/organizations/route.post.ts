import { instanceToPlain } from 'class-transformer'
import { FastifyReply, FastifyRequest } from 'fastify'
import { z } from 'zod'
import { inject } from 'inversify'
import { DI_TYPES } from '../../../../di-types'
import { CreateOrganization, CreateOrganizationParams } from '../../../../domain/use-cases/organization/create-organization'

export default class {
  constructor(
    @inject(DI_TYPES.CreateOrganization) private createOrganization: CreateOrganization,
  ) {}

  async call(request: FastifyRequest, reply: FastifyReply) {
    const schema = z.object({
      name: z.string(),
      description: z.string().optional().nullable(),
    })
    const { name, description } = schema.parse(request.body)

    const params: CreateOrganizationParams = {
      name,
      description: description ?? null,
      createdBy: request.connectedUser,
    }

    const organization = await this.createOrganization.call(params)
    const result = instanceToPlain(organization, { groups: ['default'] })

    return reply.send(result)
  }

  get openapi() {
    return {
      description: 'Create organization',
      security: [
        {
          Bearer: [],
        }
      ],
      requestBody: {
        content: {
          'application/json': {
            schema: {
              type: 'object',
              properties: {
                name: {
                  type: 'string',
                },
                description: {
                  type: 'string',
                  nullable: true,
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
                $ref: '#/components/schemas/Organization',
              }
            },
          },
        },
      },
    }
  }
}
