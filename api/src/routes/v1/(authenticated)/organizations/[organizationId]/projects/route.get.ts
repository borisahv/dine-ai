import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { DI_TYPES } from '@di-types'
import { instanceToPlain } from 'class-transformer'
import { ProjectRepository } from '@domain/repositories/project-repository'
import { Project } from '@domain/models/project'

type ParamsType = {
  organizationId: string
}

export default class {
  constructor(
    @inject(DI_TYPES.ProjectRepository) private projectRepository: ProjectRepository
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType }>, reply: FastifyReply) {
    const projects = await this.projectRepository.findAllByOrganizationId(request.params.organizationId)
    const result = projects.map((project: Project) => ({
      id: project.id,
      name: project.name,
      description: project.description,
      createdAt: project.createdAt,
      organization: project.organization,
      formCount: project.formCount
    }))
    return reply.send(result)
  }

  get openapi() {
    return {
      description: 'Get projects by organization ID',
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
        200: {
          description: 'Successful response',
          content: {
            'application/json': {
              schema: {
                type: 'array',
                items: {
                  $ref: '#/components/schemas/Project',
                }
              }
            },
          },
        },
      },
    }
  }
} 