import { hash } from 'bcrypt'
import { FastifyReply, FastifyRequest } from 'fastify'

export default class {
  async call(request: FastifyRequest, reply: FastifyReply) {
    const password = await hash('first@admin.com', 10)
    return reply.send({ p: password })
  }

  get openapi() {
    return {
      description: 'Register a new user',
      security: [],
      requestBody: {
        content: {
          'application/json': {
            schema: {
              type: 'object',
              properties: {
                email: { type: 'string', format: 'email' },
                phoneNumber: { type: 'string' },
                password: { type: 'string' },
                firstName: { type: 'string' },
                lastName: { type: 'string' },
              },
              required: ['email', 'password', 'firstName', 'lastName'],
            },
          },
        },
      },
      responses: {
        201: {
          description: 'User created successfully',
          content: {
            'application/json': {
              schema: {
                type: 'object',
                properties: {
                  id: { type: 'string', format: 'uuid' },
                },
              },
            },
          },
        },
        400: {
          description: 'Invalid input',
        },
      },
    }
  }
}
