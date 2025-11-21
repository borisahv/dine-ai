import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { DI_TYPES } from '../../../../di-types'
import { instanceToPlain } from 'class-transformer'
import { ProjectRepository } from '../../../../domain/repositories/project-repository'
import { Project } from '../../../../domain/models/project'

export default class {
  constructor(
    @inject(DI_TYPES.ProjectRepository) private projectRepository: ProjectRepository
  ) {}

  async call(request: FastifyRequest, reply: FastifyReply) {
    const projects = await this.projectRepository.findAllWithFormCount()
    const result = projects.map((project: Project) => ({
      id: project.id,
      name: project.name,
      createdAt: project.createdAt,
      organization: project.organization,
      formCount: project.formCount
    }))
    return reply.send(result)
  }

  get openapi() {
    return {
      description: 'Projects',
      security: [
        {
          Bearer: [],
        }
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
