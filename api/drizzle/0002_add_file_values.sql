-- Ajout de la colonne file_values pour stocker les fichiers
ALTER TABLE "response_values" ADD COLUMN IF NOT EXISTS "file_values" jsonb[];

-- Mise à jour des valeurs existantes
UPDATE "response_values" 
SET "file_values" = '{}'::jsonb[] 
WHERE "file_values" IS NULL; 