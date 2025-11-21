import { FastifyReply, FastifyRequest } from 'fastify'
import { inject } from 'inversify'
import { FormRepository } from '../../../../../../../../../../domain/repositories/form-repository'
import { DI_TYPES } from '../../../../../../../../../../di-types'

type ParamsType = {
  organizationId: string
  projectId: string
  formId: string
}

export default class {
  constructor(
    @inject(DI_TYPES.FormRepository) private formRepository: FormRepository
  ) {}

  async call(request: FastifyRequest<{ Params: ParamsType }>, reply: FastifyReply) {
    await this.formRepository.bffWebDelete(request.params.organizationId, request.params.projectId, request.params.formId)
    return reply.status(204).send()
  }

  get openapi() {
    return {
      description: 'Form deletion',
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
      responses: {
        204: {
          description: 'Form deleted successfully',
        },
      },
    }
  }
} 