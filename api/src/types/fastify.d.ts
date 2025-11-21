import { User } from '../domain/models/user'

declare module 'fastify' {
  interface FastifyRequest {
    connectedUser: User
  }
} 