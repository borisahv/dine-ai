import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { DI_TYPES } from '@di-types'
import { ProjectRepository } from '@domain/repositories/project-repository'

type ParamsType = {
  organizationId: string
  projectId: string
}

export default class {
  constructor(
    @inject(DI_TYPES.ProjectRepository) private projectRepository: ProjectRepository
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType }>, reply: FastifyReply) {
    const project = await this.projectRepository.findOneById(request.params.projectId)
    if (!project) {
      return reply.status(404).send({ message: 'Project not found' })
    }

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
      description: 'Get project by ID',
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
                $ref: '#/components/schemas/Project',
              }
            },
          },
        },
        404: {
          description: 'Project not found',
          content: {
            'application/json': {
              schema: {
                type: 'object',
                properties: {
                  message: {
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