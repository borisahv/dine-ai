// Nouveau fichier : route.patch.ts dans le dossier me/
import { FastifyReply, FastifyRequest } from 'fastify'
import { usersTable } from '../../../../../infrastructure/drizzle/schema'
import { eq } from 'drizzle-orm'
import { getDependency } from '../../../../../di'
import { DI_TYPES } from '../../../../../di-types'
import type { Drizzle } from '../../../../../infrastructure/drizzle'

export default class {
  async call(request: FastifyRequest, reply: FastifyReply) {
    const user = request.connectedUser
    const drizzle = getDependency(DI_TYPES.Drizzle) as Drizzle
    const { firstName, lastName, email, phoneNumber } = request.body as any

    if (!firstName || !lastName || !email) {
      return reply.status(400).send({ error: 'Tous les champs obligatoires doivent être remplis.' })
    }

    await drizzle.update(usersTable)
      .set({
        firstName: firstName || '',
        lastName: lastName || '',
        email: email || '',
        phoneNumber: phoneNumber || '',
      })
      .where(eq(usersTable.id, user.id))

    return reply.send({
      success: true,
      user: {
        firstName,
        lastName,
        email,
        phoneNumber,
        createdAt: user.createdAt,
      }
    })
  }

  get openapi() {
    return {
      description: 'Update current user profile',
      security: [
        {
          Bearer: [],
        },
      ],
      requestBody: {
        content: {
          'application/json': {
            schema: {
              type: 'object',
              properties: {
                firstName: { type: 'string' },
                lastName: { type: 'string' },
                email: { type: 'string' },
                phoneNumber: { type: 'string' },
              },
              required: ['firstName', 'lastName', 'email'],
            },
          },
        },
      },
      responses: {
        200: {
          description: 'Profile updated',
          content: {
            'application/json': {
              schema: {
                type: 'object',
                properties: {
                  success: { type: 'boolean' },
                  user: {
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
        },
      },
    }
  }
}
