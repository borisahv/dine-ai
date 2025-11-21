import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { DI_TYPES } from '@di-types'
import { ProjectRepository } from '@domain/repositories/project-repository'
import { Project } from '@domain/models/project'

type ParamsType = {
  organizationId: string
  projectId: string
}

type BodyType = {
  name: string
  description?: string
}

export default class {
  constructor(
    @inject(DI_TYPES.ProjectRepository) private projectRepository: ProjectRepository
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType, Body: BodyType }>, reply: FastifyReply) {
    try {
      console.log('Request body:', request.body)
      console.log('Request params:', request.params)

      const project = await this.projectRepository.findOneById(request.params.projectId)
      console.log('Found project:', project)
      
      if (!project) {
        return reply.status(404).send({ message: 'Project not found' })
      }

      // Vérifier que le projet appartient à l'organisation spécifiée
      if (!project.organization || project.organization.id !== request.params.organizationId) {
        return reply.status(403).send({ message: 'You do not have access to this project' })
      }

      console.log('Updating project with data:', {
        name: request.body.name,
        description: request.body.description,
        updatedAt: new Date()
      })

      const updatedProject = await this.projectRepository.update(request.params.projectId, {
        name: request.body.name,
        description: request.body.description,
        updatedAt: new Date()
      })
      console.log('Updated project:', updatedProject)

      // Récupérer le projet mis à jour avec le formCount
      const projects = await this.projectRepository.findAllWithFormCount()
      const finalProject = projects.find(p => p.id === updatedProject.id)
      console.log('Final project with form count:', finalProject)
      
      if (!finalProject) {
        return reply.status(500).send({ message: 'Error retrieving updated project' })
      }

      const response = {
        id: finalProject.id,
        name: finalProject.name,
        description: finalProject.description,
        createdAt: finalProject.createdAt,
        organization: finalProject.organization,
        formCount: finalProject.formCount
      }
      console.log('Sending response:', response)

      return reply.send(response)
    } catch (error) {
      console.error('Error updating project:', error)
      return reply.status(500).send({ message: 'Internal server error' })
    }
  }

  get openapi() {
    return {
      description: 'Update project by ID',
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
      requestBody: {
        required: true,
        content: {
          'application/json': {
            schema: {
              type: 'object',
              properties: {
                name: {
                  type: 'string'
                },
                description: {
                  type: 'string'
                }
              },
              required: ['name']
            }
          }
        }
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
          description: 'You do not have access to this project',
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