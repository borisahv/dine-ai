import { injectable } from 'inversify'
import { FastifyRequest, FastifyReply } from 'fastify'
import { z } from 'zod'
import { CreateForm } from '@domain/use-cases/form/create-form'
import { FormFieldType } from '@domain/models/form'
import { container } from '../../../../../../../../../di'
import { DI_TYPES } from '../../../../../../../../../di-types'
import { User } from '@domain/models/user'

type Params = {
  organizationId: string
  projectId: string
}

type Body = {
  name: string
  description?: string
  fields: Array<{
    name: string
    type: FormFieldType
    mandatory: boolean
    options?: string[]
  }>
}

interface RequestWithUser extends FastifyRequest<{
  Params: Params
  Body: Body
}> {
  connectedUser: User
}

@injectable()
export default class {
  constructor() {
    this.method = 'POST'
    this.url = '/v1/web/organizations/:organizationId/projects/:projectId/forms'
    this.schema = {
      params: z.object({
        organizationId: z.string(),
        projectId: z.string(),
      }),
      body: z.object({
        name: z.string(),
        description: z.string().optional(),
        fields: z.array(
          z.object({
            name: z.string(),
            type: z.enum(['text', 'number', 'date', 'textarea', 'email', 'select', 'multiselect', 'radio', 'checkbox', 'file', 'signature']),
            mandatory: z.boolean(),
            options: z.array(z.string()).optional(),
          })
        ),
      }),
    }
    this.openapi = {
      tags: ['Forms'],
      summary: 'Create a new form',
      description: 'Create a new form in the specified project',
      params: {
        type: 'object',
        properties: {
          organizationId: {
            type: 'string',
            description: 'The ID of the organization',
          },
          projectId: {
            type: 'string',
            description: 'The ID of the project',
          },
        },
        required: ['organizationId', 'projectId'],
      },
      body: {
        type: 'object',
        properties: {
          name: {
            type: 'string',
            description: 'The name of the form',
          },
          description: {
            type: 'string',
            description: 'The description of the form',
          },
          fields: {
            type: 'array',
            items: {
              type: 'object',
              properties: {
                name: {
                  type: 'string',
                  description: 'The name of the field',
                },
                type: {
                  type: 'string',
                  enum: ['text', 'number', 'date', 'textarea', 'email', 'select', 'multiselect', 'radio', 'checkbox', 'file', 'signature'],
                  description: 'The type of the field',
                },
                mandatory: {
                  type: 'boolean',
                  description: 'Whether the field is mandatory',
                },
                options: {
                  type: 'array',
                  items: {
                    type: 'string',
                  },
                  description: 'The options for select, multiselect, radio, and checkbox fields',
                },
              },
              required: ['name', 'type', 'mandatory'],
            },
            description: 'The fields of the form',
          },
        },
        required: ['name', 'fields'],
      },
      responses: {
        200: {
          description: 'Successful response',
          content: {
            'application/json': {
              schema: {
                type: 'object',
                properties: {
                  name: {
                    type: 'string',
                  },
                  id: {
                    type: 'string',
                  },
                  fields: {
                    type: 'array',
                    items: {
                      type: 'object',
                      properties: {
                        id: {
                          type: 'string',
                        },
                        name: {
                          type: 'string',
                        },
                        type: {
                          type: 'string',
                        },
                        mandatory: {
                          type: 'boolean',
                        },
                        options: {
                          type: 'array',
                          items: {
                            type: 'string',
                          },
                        },
                      },
                    },
                  },
                },
              },
            },
          },
        },
      },
    }
  }

  method: string
  url: string
  schema: any
  openapi: any

  async call(
    request: RequestWithUser,
    reply: FastifyReply
  ) {
    const createForm = container.get<CreateForm>(DI_TYPES.CreateForm)
    const result = await createForm.call({
      organizationId: request.params.organizationId,
      projectId: request.params.projectId,
      name: request.body.name,
      description: request.body.description,
      fields: request.body.fields.map(field => ({
        ...field,
        createdBy: request.connectedUser.id
      })),
      createdBy: request.connectedUser.id,
    })
    reply.send(result)
  }
} 