import { User } from './src/domain/models/user'
import { JwtPayload } from 'jsonwebtoken'
import dotenv from 'dotenv';
import path from 'path';

dotenv.config({ path: path.resolve(__dirname, '../../.env') });


export {}

declare module 'fastify' {
  interface FastifyRequest {
    connectedUser: User
    container: {
      get<T>(token: string): T
    }
  }
}

declare global {
  namespace NodeJS {
    interface ProcessEnv {
      NODE_ENV: 'development' | 'production'
      JWT_SECRET: string
      PORT: string
      API_URL: string
      DATABASE_URL: string
      DATABASE_NAME: string
      DATABASE_USER: string
      DATABASE_PASSWORD: string
    }
  }
}
