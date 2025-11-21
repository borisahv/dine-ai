import { Pool } from 'pg';
import dotenv from 'dotenv';
import path from 'path';
dotenv.config({ path: path.resolve(__dirname, '../../.env') });

const pool = new Pool({
  host: process.env.DB_HOST || 'localhost',
  port: Number(process.env.DB_PORT) || 5432,
  user: process.env.DB_USER || 'postgres',
  password: process.env.DB_PASSWORD || 'postgres',
  database: process.env.DB_NAME || 'dine_management',
});

async function testMigration() {
  try {
    // Vérifier si la table existe
    const tableCheck = await pool.query(`
      SELECT EXISTS (
        SELECT FROM information_schema.tables 
        WHERE table_name = 'test_migration'
      );
    `);
    
    console.log('La table test_migration existe:', tableCheck.rows[0].exists);

    if (tableCheck.rows[0].exists) {
      // Vérifier les données
      const dataCheck = await pool.query(`
        SELECT * FROM test_migration;
      `);
      
      console.log('Données dans la table:');
      console.table(dataCheck.rows);
    }

    // Vérifier la structure de la table
    const structure = await pool.query(`
      SELECT column_name, data_type, character_maximum_length
      FROM information_schema.columns
      WHERE table_name = 'test_migration'
      ORDER BY ordinal_position;
    `);
    
    console.log('\nStructure de la table:');
    console.table(structure.rows);

  } catch (error) {
    console.error('Erreur:', error);
  } finally {
    await pool.end();
  }
}

testMigration(); 