import Fastify, { FastifyReply, FastifyRequest } from 'fastify'
import { getDependency } from '../../di'
import { buildRoutes } from './build-routes'
import { Unauthorized } from '../../domain/errors/unauthorized'
import { ZodError } from 'zod'
import swagger, { FastifyDynamicSwaggerOptions } from '@fastify/swagger'
import swaggerUi from '@fastify/swagger-ui'
import cors from '@fastify/cors'
import dotenv from 'dotenv';
import path from 'path';

dotenv.config({ path: path.resolve(__dirname, '../../../.env') });

export const fastify = Fastify({
  logger: true,
  bodyLimit: 1024 * 1024, // 1MB
})

fastify.decorateRequest('connectedUser')
fastify.decorateRequest('container', null)

fastify.setErrorHandler((error, request, reply) => {
  if (error instanceof Unauthorized) {
    return reply.status(401).send([
      {
        message: error.message,
      }
    ])
  }

  if (error instanceof ZodError) {
    const errors = error.errors.map((error) => ({
      path: error.path.join('.'),
      message: error.message,
    }))

    return reply.status(400).send(errors)
  }

  throw error
})

export async function startHttpServer() {
  const paths: Record<string, Record<string, unknown>> = {}

  for (const { method, path, handler, middlewares } of await buildRoutes()) {
    const controller = getDependency(handler)

    if (!controller.openapi || typeof controller.openapi !== 'object') {
      console.error(`❌ CRITICAL: OpenAPI definition is missing or invalid for ${method.toUpperCase()} ${path}.`)
      continue;
    }

    const swaggerPath = path.replace(/:([a-zA-Z0-9-_]+)/g, (_, param) => `{${param}}`);
    paths[swaggerPath] = paths[swaggerPath] ?? {}
    paths[swaggerPath][method] = controller.openapi

    fastify[method](
      path,
      {
        preHandler: middlewares.map(
          (middleware) => (request: FastifyRequest, reply: FastifyReply) => getDependency(middleware).call(request, reply)
        ),
      },
      (request, reply) =>
        controller.call(request, reply)
    )
  }

  const options: FastifyDynamicSwaggerOptions = {
    openapi: {
      paths,
      openapi: '3.0.0',
      info: {
        title: 'Test swagger',
        description: 'Testing the Fastify swagger API',
        version: '0.1.0'
      },
      servers: [
        {
          url: process.env.API_URL || '',
          description: 'Development server'
        }
      ],
      components: {
        schemas: {
          Error: {
            type: 'object',
            properties: {
              message: {
                type: 'string'
              },
              code: {
                type: 'string'
              },
              path: {
                type: 'string'
              },
            },
          },
          Errors: {
            type: 'array',
            items: {
              $ref: '#/components/schemas/Error',
            },
          },
          Organization: {
            type: 'object',
            properties: {
              id: {
                type: 'string',
              },
              name: {
                type: 'string',
              },
              createdAt: {
                type: 'string',
                format: 'date-time',
              },
            },
          },
          Project: {
            type: 'object',
            properties: {
              id: {
                type: 'string',
              },
              name: {
                type: 'string',
              },
              createdAt: {
                type: 'string',
                format: 'date-time',
              },
              organization: {
                type: 'object',
                properties: {
                  id: {
                    type: 'string',
                  },
                },
              },
            },
          },
        },
        securitySchemes: {
          Bearer: {
            type: 'http',
            scheme: 'bearer',
            bearerFormat: 'JWT',
          },
        },
      },
      externalDocs: {
        url: 'https://swagger.io',
        description: 'Find more info here'
      }
    },
  }

  await fastify.register(cors, {
    origin: "*",
    methods: ['GET', 'PUT', 'POST', 'DELETE', 'OPTIONS', 'PATCH'],
    allowedHeaders: ['Content-Type', 'Authorization'],
    credentials: false
  })

  await fastify.register(swagger, options)

  await fastify.register(swaggerUi, {
    routePrefix: '/swagger',
  })

  try {
    fastify.listen({ port: +process.env.PORT, host: '0.0.0.0' })
  } catch (error) {
    fastify.log.error(error)
    process.exit(1)
  }
}
