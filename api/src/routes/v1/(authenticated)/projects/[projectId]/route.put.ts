import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { DI_TYPES } from '../../../../../di-types'
import { UpdateProject } from '../../../../../domain/use-cases/project/update-project'
import { z } from 'zod'

type ParamsType = {
  projectId: string
}

export default class {
  constructor(
    @inject(DI_TYPES.UpdateProject) private updateProject: UpdateProject
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType }>, reply: FastifyReply) {
    console.log('Project update route - request body:', request.body)
    const schema = z.object({
      name: z.string(),
      description: z.string().optional(),
    })

    const body = schema.parse(request.body)
    console.log('Project update route - parsed body:', body)
    const project = await this.updateProject.call({
      id: request.params.projectId,
      name: body.name,
      description: body.description,
    })
    console.log('Project update route - updated project:', project)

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
      description: 'Update project',
      security: [
        {
          Bearer: [],
        }
      ],
      parameters: [
        {
          in: 'path',
          name: 'projectId',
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
              type: 'object',
              properties: {
                name: {
                  type: 'string',
                },
                description: {
                  type: 'string',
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
                $ref: '#/components/schemas/Project',
              }
            },
          },
        },
      },
    }
  }
} 