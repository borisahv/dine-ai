import { inject } from 'inversify'
import { FastifyReply, FastifyRequest } from 'fastify'
import { z } from 'zod'
import { Login } from '../../../domain/use-cases/auth/login'
import { DI_TYPES } from '../../../di-types'

export default class {
  constructor(
    @inject(DI_TYPES.Login) private login: Login,
  ) {}

  async call(request: FastifyRequest, reply: FastifyReply) {
    const schema = z.object({
      email: z.string().email(),
      password: z.string(),
    })
    const { email, password } = schema.parse(request.body)

    const token = await this.login.call(email, password)
    return reply.send({ token })
  }

  get openapi() {
    return {
      description: 'Login',
      security: [],
      requestBody: {
        content: {
          'application/json': {
            schema: {
              type: 'object',
              properties: {
                email: {
                  type: 'string',
                },
                password: {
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
                type: 'object',
                properties: {
                  token: {
                    type: 'string',
                  },
                },
              }
            },
          },
        },
        400: {
          description: 'Bad Request',
          content: {
            'application/json': {
              schema: {
                $ref: '#/components/schemas/Errors',
              },
            },
          },
        },
        401: {
          description: 'Unauthorized',
          content: {
            'application/json': {
              schema: {
                $ref: '#/components/schemas/Errors',
              }
            },
          },
        },
      },
    }
  }
} 