import { FastifyReply, FastifyRequest } from 'fastify'
import { z } from 'zod'
import { hash } from 'bcrypt'
import { v4 as uuidv4 } from 'uuid'
import { sign } from 'jsonwebtoken'
import { DI_TYPES } from '../../../di-types'
import { inject } from 'inversify'
import type { Drizzle } from '../../../infrastructure/drizzle'
import { usersTable, organizationsTable, userOrganizationRolesTable } from '../../../infrastructure/drizzle/schema'
import { eq, or } from 'drizzle-orm'

export default class {
  constructor(
    @inject(DI_TYPES.JwtSecret) private jwtSecret: string,
    @inject(DI_TYPES.Drizzle) private db: Drizzle,
  ) {}

  async call(request: FastifyRequest, reply: FastifyReply) {
    const schema = z.object({
      email: z.string().email(),
      phoneNumber: z.string().optional(),
      password: z.string().min(6),
      firstName: z.string().min(1),
      lastName: z.string().min(1),
    })
    const { email, phoneNumber, password, firstName, lastName } = schema.parse(request.body)

    // Vérifier unicité email/phone
    const orConditions = [eq(usersTable.email, email)]
    if (phoneNumber) {
      orConditions.push(eq(usersTable.phoneNumber, phoneNumber))
    }
    const existing = await this.db.select().from(usersTable).where(
      or(...orConditions)
    )
    if (existing.length > 0) {
      return reply.status(400).send({ error: 'Email ou téléphone déjà utilisé.' })
    }

    const hashedPassword = await hash(password, 10)
    const now = new Date()
    const id = uuidv4()
    await this.db.insert(usersTable).values({
      id,
      createdAt: now,
      updatedAt: now,
      email,
      phoneNumber: phoneNumber ?? null,
      password: hashedPassword,
      firstName,
      lastName,
    })

    // Création d'une organisation pour le nouvel utilisateur
    const orgId = uuidv4()
    const orgName = `${firstName} ${lastName} Organization`
    await this.db.insert(organizationsTable).values({
      id: orgId,
      createdAt: now,
      updatedAt: now,
      name: orgName,
      createdBy: id,
      description: null,
      active: true,
    })

    // Ajout du rôle admin dans user_organization_roles
    await this.db.insert(userOrganizationRolesTable).values({
      id: uuidv4(),
      userId: id,
      organizationId: orgId,
      role: 'admin',
      createdAt: now,
      updatedAt: now,
    })

    // Générer un JWT comme pour le login
    const token = sign({ userId: id }, this.jwtSecret, { expiresIn: '30d' })
    return reply.send({ token })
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
                email: { type: 'string' },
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
        200: {
          description: 'User registered',
          content: {
            'application/json': {
              schema: {
                type: 'object',
                properties: {
                  token: { type: 'string' },
                },
              },
            },
          },
        },
        400: {
          description: 'Email or phone already used',
           content: {
            'application/json': {
              schema: {
                $ref: '#/components/schemas/Errors',
              },
            },
          },
        },
      },
    }
  }
} 