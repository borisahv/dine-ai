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
    try {
      const project = await this.projectRepository.findOneById(request.params.projectId)
      
      if (!project) {
        return reply.status(404).send({ message: 'Project not found' })
      }

      // Vérifier que le projet appartient à l'organisation spécifiée
      if (!project.organization || project.organization.id !== request.params.organizationId) {
        return reply.status(403).send({ message: 'Project does not belong to the specified organization' })
      }

      await this.projectRepository.delete(request.params.projectId)
      return reply.status(204).send()
    } catch (error) {
      console.error('Error deleting project:', error)
      return reply.status(500).send({ message: 'Internal server error' })
    }
  }

  get openapi() {
    return {
      description: 'Delete project by ID',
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
        204: {
          description: 'Project deleted successfully',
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
        403: {
          description: 'Project does not belong to the specified organization',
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
        500: {
          description: 'Internal server error',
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