// Nouveau fichier : route.patch.ts dans le dossier me/
import { FastifyReply, FastifyRequest } from 'fastify'
import { usersTable } from '../../../../../infrastructure/drizzle/schema'
import { eq } from 'drizzle-orm'
import { getDependency } from '../../../../../di'
import { DI_TYPES } from '../../../../../di-types'
import type { Drizzle } from '../../../../../infrastructure/drizzle'
import { compare, hash } from 'bcrypt'

export default class {
  async call(request: FastifyRequest, reply: FastifyReply) {
    const user = request.connectedUser
    const drizzle = getDependency(DI_TYPES.Drizzle) as Drizzle
    const { oldPassword, newPassword } = request.body as any

    if (!oldPassword || !newPassword) {
      return reply.status(400).send({ error: 'Ancien et nouveau mot de passe requis.' })
    }

    // Récupérer l'utilisateur en base pour avoir le hash du mot de passe
    const [dbUser] = await drizzle.select().from(usersTable).where(eq(usersTable.id, user.id))
    if (!dbUser) {
      return reply.status(404).send({ error: 'Utilisateur introuvable.' })
    }

    const passwordMatch = await compare(oldPassword, dbUser.password)
    if (!passwordMatch) {
      return reply.status(400).send({ error: 'Ancien mot de passe incorrect.' })
    }

    const hashed = await hash(newPassword, 10)
    await drizzle.update(usersTable)
      .set({ password: hashed })
      .where(eq(usersTable.id, user.id))

    return reply.send({ success: true })
  }

  get openapi() {
    return {
      description: 'Change user password',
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
                oldPassword: { type: 'string' },
                newPassword: { type: 'string' },
              },
              required: ['oldPassword', 'newPassword'],
            },
          },
        },
      },
      responses: {
        200: {
          description: 'Password changed',
          content: {
            'application/json': {
              schema: {
                type: 'object',
                properties: {
                  success: { type: 'boolean' },
                },
              },
            },
          },
        },
      },
    }
  }
}
