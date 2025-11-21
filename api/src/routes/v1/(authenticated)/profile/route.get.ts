import { FastifyReply, FastifyRequest } from 'fastify'

export default class {
  async call(request: FastifyRequest, reply: FastifyReply) {
    const result = {
      id: request.connectedUser.id,
      email: request.connectedUser.email,
      phoneNumber: request.connectedUser.phoneNumber,
      firstName: request.connectedUser.firstName,
      lastName: request.connectedUser.lastName,
    }

    return reply.send(result)
  }

  get openapi() {
    return {
      description: 'Get connected user',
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
                type: 'object',
                properties: {
                  id: {
                    type: 'string',
                  },
                  email: {
                    type: 'string',
                    nullable: true,
                  },
                  phoneNumber: {
                    type: 'string',
                    nullable: true,
                  },
                  firstName: {
                    type: 'string',
                  },
                  lastName: {
                    type: 'string',
                  },
                }
              }
            },
          },
        },
      },
    }
  }
}
