import 'dotenv/config'
import { drizzle } from 'drizzle-orm/node-postgres'
import * as schema from './schema'

export const dbDrizzle = drizzle(process.env.DATABASE_URL!, { schema })

export type Drizzle = typeof dbDrizzle
export type DrizzleTransaction = Parameters<Parameters<typeof dbDrizzle.transaction>[0]>[0]
