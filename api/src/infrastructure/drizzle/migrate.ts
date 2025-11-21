import { drizzle } from 'drizzle-orm/node-postgres'
import { migrate } from 'drizzle-orm/node-postgres/migrator'
import { Pool } from 'pg'
import { config } from 'dotenv'
import { join } from 'path'
import { readdir, readFile } from 'fs/promises'

config()

const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
})

const db = drizzle(pool)

async function main() {
  console.log('Starting migrations...')
  console.log('Database URL:', process.env.DATABASE_URL)
  
  try {
    // Test de connexion
    const client = await pool.connect()
    console.log('Database connection successful!')

    // Vérifier si la table __drizzle_migrations existe
    const migrationsTableExists = await client.query(`
      SELECT EXISTS (
        SELECT FROM information_schema.tables 
        WHERE table_schema = 'public' 
        AND table_name = '__drizzle_migrations'
      );
    `)
    console.log('Migrations table exists:', migrationsTableExists.rows[0].exists)

    // Si la table n'existe pas, la créer
    if (!migrationsTableExists.rows[0].exists) {
      console.log('Creating migrations table...')
      await client.query(`
        CREATE TABLE IF NOT EXISTS "__drizzle_migrations" (
          id SERIAL PRIMARY KEY,
          hash text NOT NULL,
          created_at timestamp with time zone DEFAULT now()
        );
      `)
    }

    // Lister les fichiers de migration
    const migrationsFolder = join(__dirname, '../../../drizzle')
    const files = (await readdir(migrationsFolder))
      .filter(f => f.endsWith('.sql'))
      .sort() // Pour s'assurer que les fichiers sont exécutés dans l'ordre

    console.log('Migration files found:', files)

    // Exécuter chaque fichier de migration
    for (const file of files) {
      console.log(`Executing migration: ${file}`)
      const sqlContent = await readFile(join(migrationsFolder, file), 'utf-8')
      await client.query(sqlContent)
      console.log(`Migration ${file} completed`)
    }

    // Vérifier les tables créées
    const tables = await client.query(`
      SELECT table_name 
      FROM information_schema.tables 
      WHERE table_schema = 'public' 
      AND table_type = 'BASE TABLE';
    `)
    console.log('Tables in database:', tables.rows.map(r => r.table_name))
    
    console.log('Migrations completed!')
  } catch (error) {
    console.error('Error during migration:', error)
    throw error
  } finally {
    await pool.end()
  }
}

main().catch((err) => {
  console.error('Migration failed!')
  console.error(err)
  process.exit(1)
}) 