import { instanceToPlain } from 'class-transformer'
import { FastifyReply, FastifyRequest } from 'fastify'
import { z } from 'zod'
import { inject } from 'inversify'
import { DI_TYPES } from '../../../../../../di-types'
import { CreateProject, CreateProjectParams } from '../../../../../../domain/use-cases/project/create-project'
import { OrganizationRepository } from '../../../../../../domain/repositories/organization-repository'
import { ProjectRepository } from '../../../../../../domain/repositories/project-repository'

type ParamsType = {
  organizationId: string
}

type BodyType = {
  name: string
  description?: string
}

export default class {
  constructor(
    @inject(DI_TYPES.OrganizationRepository) private organizationRepository: OrganizationRepository,
    @inject(DI_TYPES.CreateProject) private createProject: CreateProject,
    @inject(DI_TYPES.ProjectRepository) private projectRepository: ProjectRepository
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType, Body: BodyType }>, reply: FastifyReply) {
    const schema = z.object({
      name: z.string(),
      description: z.string().optional(),
      organizationId: z.string(),
    })

    const body = schema.parse({ 
      ...request.body as object, 
      organizationId: request.params.organizationId 
    })
    const params: CreateProjectParams = {
      name: body.name,
      description: body.description,
      organization: await this.organizationRepository.findOneById(body.organizationId),
      createdBy: request.connectedUser,
    }

    const organization = await this.createProject.call(params)
    const result = instanceToPlain(organization, { groups: ['default'] })

    return reply.send(result)
  }

  get openapi() {
    return {
      description: 'Create project',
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
