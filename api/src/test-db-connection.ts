console.log('Début du test de connexion...')
console.log('DATABASE_URL:', process.env.DATABASE_URL)

import 'dotenv/config'
import { drizzle } from 'drizzle-orm/node-postgres'
import { Pool } from 'pg' 
import path from 'path';
import dotenv from 'dotenv';
dotenv.config({ path: path.resolve(__dirname, '../../.env') });


async function testConnection() {
  try {
    console.log('Création du pool...')
    const pool = new Pool({
      connectionString: process.env.DATABASE_URL
    })

    console.log('Création de drizzle...')
    const db = drizzle(pool)
    
    console.log('Envoi de la requête SELECT NOW()...')
    const result = await pool.query('SELECT NOW()')
    console.log('✅ Connexion à la base de données réussie!')
    console.log('Heure du serveur:', result.rows[0].now)
    
    await pool.end()
    console.log('Fin du test de connexion.')
  } catch (error) {
    console.error('❌ Erreur de connexion à la base de données:')
    console.error(error)
  }
}

testConnection()
console.log('Script lancé (fin du fichier atteinte)') 