import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { FormRepository } from '../../../../../../../../../../domain/repositories/form-repository'
import { DI_TYPES } from '../../../../../../../../../../di-types'
import { FormFieldType } from '../../../../../../../../../../domain/models/form'

type ParamsType = {
  organizationId: string
  projectId: string
  formId: string
}

type BodyType = {
  name: string
  description?: string
  fields: Array<{
    name: string
    mandatory: boolean
    type: FormFieldType
    options?: string[]
    description?: string
    placeholder?: string
    helpText?: string
    validation?: {
      minLength?: number
      maxLength?: number
      min?: number
      max?: number
      pattern?: string
      customValidation?: string
    }
    allowFileUpload?: boolean
    allowedFileTypes?: string[]
    maxFileSize?: number
    isSignature?: boolean
    calculation?: {
      formula: string
      dependencies: string[]
    }
    defaultValue?: string
    style?: {
      width?: string
      height?: string
      color?: string
      backgroundColor?: string
      fontSize?: string
      customClass?: string
    }
    section?: string
    order?: number
    isConditional?: boolean
    conditionalLogic?: {
      fieldId: string
      operator: string
      value: string
    }
  }>
}

export default class {
  constructor(
    @inject(DI_TYPES.FormRepository) private formRepository: FormRepository
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType, Body: BodyType }>, reply: FastifyReply) {
    // Récupérer le userId depuis la requête (ajouté par le middleware d'authentification)
    const userId = request.connectedUser.id
    if (!userId) {
      return reply.status(401).send({ error: 'User not authenticated' })
    }

    const result = await this.formRepository.bffWebUpdate(
      request.params.organizationId,
      request.params.projectId,
      request.params.formId,
      request.body.name,
      request.body.fields,
      userId,
      request.body.description
    )
    return reply.send(result)
  }

  get openapi() {
    return {
      description: 'Form update',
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
        {
          in: 'path',
          name: 'formId',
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
                },
                fields: {
                  type: 'array',
                  items: {
                    type: 'object',
                    properties: {
                      name: {
                        type: 'string'
                      },
                      mandatory: {
                        type: 'boolean'
                      },
                      type: {
                        type: 'string'
                      },
                      options: {
                        type: 'array',
                        items: {
                          type: 'string'
                        }
                      },
                      description: {
                        type: 'string'
                      },
                      placeholder: {
                        type: 'string'
                      },
                      helpText: {
                        type: 'string'
                      },
                      validation: {
                        type: 'object',
                        properties: {
                          minLength: {
                            type: 'integer'
                          },
                          maxLength: {
                            type: 'integer'
                          },
                          min: {
                            type: 'integer'
                          },
                          max: {
                            type: 'integer'
                          },
                          pattern: {
                            type: 'string'
                          },
                          customValidation: {
                            type: 'string'
                          }
                        }
                      },
                      allowFileUpload: {
                        type: 'boolean'
                      },
                      allowedFileTypes: {
                        type: 'array',
                        items: {
                          type: 'string'
                        }
                      },
                      maxFileSize: {
                        type: 'integer'
                      },
                      isSignature: {
                        type: 'boolean'
                      },
                      calculation: {
                        type: 'object',
                        properties: {
                          formula: {
                            type: 'string'
                          },
                          dependencies: {
                            type: 'array',
                            items: {
                              type: 'string'
                            }
                          }
                        }
                      },
                      defaultValue: {
                        type: 'string'
                      },
                      style: {
                        type: 'object',
                        properties: {
                          width: {
                            type: 'string'
                          },
                          height: {
                            type: 'string'
                          },
                          color: {
                            type: 'string'
                          },
                          backgroundColor: {
                            type: 'string'
                          },
                          fontSize: {
                            type: 'string'
                          },
                          customClass: {
                            type: 'string'
                          }
                        }
                      },
                      section: {
                        type: 'string'
                      },
                      order: {
                        type: 'integer'
                      },
                      isConditional: {
                        type: 'boolean'
                      },
                      conditionalLogic: {
                        type: 'object',
                        properties: {
                          fieldId: {
                            type: 'string'
                          },
                          operator: {
                            type: 'string'
                          },
                          value: {
                            type: 'string'
                          }
                        }
                      }
                    }
                  }
                }
              },
              required: ['name', 'fields'],
            },
          },
        },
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
                    type: 'string'
                  },
                  id: {
                    type: 'string'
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