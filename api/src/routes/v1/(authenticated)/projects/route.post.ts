import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { DI_TYPES } from '../../../../di-types'
import { CreateProject } from '../../../../domain/use-cases/project/create-project'
import { z } from 'zod'

export default class {
  constructor(
    @inject(DI_TYPES.CreateProject) private createProject: CreateProject
  ) {}

  async call(request: FastifyRequest, reply: FastifyReply) {
    const schema = z.object({
      name: z.string(),
      description: z.string().optional(),
      organizationId: z.string(),
    })

    const body = schema.parse(request.body)
    const project = await this.createProject.call({
      name: body.name,
      description: body.description,
      organization: { id: body.organizationId },
      createdBy: request.user,
    })

    return reply.send({
      id: project.id,
      name: project.name,
      description: project.description,
      createdAt: project.createdAt,
      organization: project.organization,
      formCount: project.formCount
    })
  }

  get openapi() {
    return {
      description: 'Create project',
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
                },
                organizationId: {
                  type: 'string',
                },
              },
              required: ['name', 'organizationId'],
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
                $ref: '#/components/schemas/Project',
              }
            },
          },
        },
      },
    }
  }
} 