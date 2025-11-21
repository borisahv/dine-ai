import { readdir } from 'fs/promises'
import { join, dirname, basename } from 'path'
import { FastifyRequest, FastifyReply } from 'fastify'
import { DI_TYPES } from '../../di-types'

type Method = 'get' | 'post' | 'put' | 'patch' | 'delete'

interface Middleware {
  new (): this
  call(request: FastifyRequest, reply: FastifyReply): void|Promise<void>
}

interface Controller {
  new (): this
  call(request: FastifyRequest, reply: FastifyReply): void|Promise<void>
  get openapi(): object
}

type RouteConfig = {
  method: Method;
  path: string;
  handler: Controller;
  middlewares: Middleware[];
};

async function tree(dir: string): Promise<string[]> {
  const files: string[] = [];
  const entries = await readdir(dir, { withFileTypes: true });

  for (const entry of entries) {
    const entryPath = join(dir, entry.name);
    if (entry.isFile() && (entry.name.endsWith('.js') || entry.name.endsWith('.ts'))) {
      files.push(entryPath);
    } else if (entry.isDirectory()) {
      files.push(...(await tree(entryPath)));
    }
  }

  return files;
}

async function processRoute(file: string) {
  let path = file;

  const methodRegex = /\/route\.(get|post|patch|put|delete)\.(js|ts)$/;
  const matchMethod = path.match(methodRegex);
  if (!matchMethod) {
    throw new Error(`Method not found in file ${file}`);
  }

  const method = matchMethod[1] as Method;
  path = path.replace(methodRegex, '');
  
  const groupRegex = /\(([a-zA-Z0-9-_]+)\)/g;
  path = path.replace(groupRegex, '');

  const paramsRegex = /\[([a-zA-Z0-9-_]+)\]/g;
  path = path.replace(paramsRegex, (_, param) => `/:${param}`);

  path = path.replace(/\\/g, '/');
  path = path.replace(/\/{2,}/g, '/');

  if (path === '') {
    path = '/';
  }

  return {
    path,
    method,
  };
}

export async function buildRoutes() {
  const routesPath = join(__dirname, '..', '..', 'routes');
  const files = await tree(routesPath);

  const middlewareHandlers: { file: string; handler: Middleware }[] = [];
  for (const file of files) {
    const fileName = basename(file);
    if (fileName !== 'middleware.js' && fileName !== 'middleware.ts') continue;

    const module = await import(file);

    middlewareHandlers.push({
      file: dirname(file).replace(routesPath, ''),
      handler: module.default,
    })
  }

  const authMiddlewareModule = await import('../../routes/v1/(authenticated)/middleware')
  const AuthMiddleware = authMiddlewareModule.default

  const publicPaths = [
    '/v1/login',
    '/v1/register',
  ]

  const routeHandlers: RouteConfig[] = [];
  for (
    const file of files
      .filter((file) => {
        const methodRegex = /route\.(get|post|patch|put|delete)\.(js|ts)$/;
        return basename(file).match(methodRegex)
      })
  ) {
    const module = await import(file)
    const relativeFile = file.replace(routesPath, '')

    const { path, method } = await processRoute(relativeFile);

    const isPublic = publicPaths.some(pub => path.startsWith(pub))
    const middlewares = isPublic ? [] : [DI_TYPES.AuthMiddleware]

    routeHandlers.push({
      path,
      method,
      middlewares: middlewares as unknown as Middleware[],
      handler: module.default,
    });
  }

  return routeHandlers;
}
