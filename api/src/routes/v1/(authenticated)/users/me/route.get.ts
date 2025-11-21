import { FastifyReply, FastifyRequest } from 'fastify'

export default class {
  async call(request: FastifyRequest, reply: FastifyReply) {
    const user = request.connectedUser
    return reply.send({
      firstName: user.firstName,
      lastName: user.lastName,
      email: user.email,
      phoneNumber: user.phoneNumber,
      createdAt: user.createdAt,
    })
  }

  get openapi() {
    return {
      description: 'Get current user profile',
      security: [
        {
          Bearer: [],
        },
      ],
      responses: {
        200: {
          description: 'Successful response',
          content: {
            'application/json': {
              schema: {
                type: 'object',
                properties: {
                  firstName: { type: 'string' },
                  lastName: { type: 'string' },
                  email: { type: 'string' },
                  phoneNumber: { type: 'string' },
                  createdAt: { type: 'string', format: 'date-time' },
                },
              },
            },
          },
        },
      },
    }
  }
} 