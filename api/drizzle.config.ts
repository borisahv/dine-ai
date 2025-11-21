import * as dotenv from 'dotenv'
import { defineConfig } from 'drizzle-kit'
import path from 'path'

// on charge le .env à la racine
dotenv.config({ path: path.resolve(__dirname, '../.env') })

export default defineConfig({
  out: './src/infrastructure/drizzle/migrations',
  schema: './src/infrastructure/drizzle/schema.ts',
  dialect: 'postgresql',
  dbCredentials: {
    host: process.env.DATABASE_HOST!,
    port: Number(process.env.DATABASE_PORT),
    user: process.env.DATABASE_USER!,
    password: process.env.DATABASE_PASSWORD!,
    database: process.env.DATABASE_NAME!,
    ssl: false
  },
})
