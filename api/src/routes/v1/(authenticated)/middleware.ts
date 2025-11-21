import { FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { JwtPayload, verify } from 'jsonwebtoken'
import { DI_TYPES } from '../../../di-types'
import { Unauthorized } from '../../../domain/errors/unauthorized'
import { GetUserById } from '../../../domain/use-cases/user/get-user-by-id'

export default class {
  constructor(
    @inject(DI_TYPES.JwtSecret) private jwtSecret: string,
    @inject(DI_TYPES.GetUserById) private getUserById: GetUserById,
  ) {}

  async call(request: FastifyRequest) {
    const authorization = request.headers.authorization
    if (!authorization) throw new Unauthorized()
      
    const token = authorization.split('Bearer ')[1] ?? null
    if (!token) throw new Unauthorized()

    const payload = verify(token, this.jwtSecret) as JwtPayload

    try {
      request.connectedUser = await this.getUserById.call(payload.userId)
    } catch (error) {
      console.error(error)
      throw new Unauthorized()
    }
  }
}
