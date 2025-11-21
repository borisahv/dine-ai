-- Correction des types d'ID dans form_fields
ALTER TABLE "form_fields" 
    ALTER COLUMN "id" TYPE uuid,
    ALTER COLUMN "organization_id" TYPE uuid,
    ALTER COLUMN "project_id" TYPE uuid,
    ALTER COLUMN "form_id" TYPE uuid;

-- Uniformisation des timestamps
ALTER TABLE "form_fields" 
    ALTER COLUMN "created_at" TYPE timestamp with time zone,
    ALTER COLUMN "updated_at" TYPE timestamp with time zone;

ALTER TABLE "forms" 
    ALTER COLUMN "created_at" TYPE timestamp with time zone,
    ALTER COLUMN "updated_at" TYPE timestamp with time zone;

ALTER TABLE "organizations" 
    ALTER COLUMN "created_at" TYPE timestamp with time zone,
    ALTER COLUMN "updated_at" TYPE timestamp with time zone;

ALTER TABLE "projects" 
    ALTER COLUMN "created_at" TYPE timestamp with time zone,
    ALTER COLUMN "updated_at" TYPE timestamp with time zone;

ALTER TABLE "response_values" 
    ALTER COLUMN "created_at" TYPE timestamp with time zone,
    ALTER COLUMN "updated_at" TYPE timestamp with time zone;

ALTER TABLE "responses" 
    ALTER COLUMN "created_at" TYPE timestamp with time zone,
    ALTER COLUMN "updated_at" TYPE timestamp with time zone;

ALTER TABLE "users" 
    ALTER COLUMN "created_at" TYPE timestamp with time zone,
    ALTER COLUMN "updated_at" TYPE timestamp with time zone;

-- Ajout d'index pour améliorer les performances
CREATE INDEX IF NOT EXISTS "form_fields_organization_id_idx" ON "form_fields" ("organization_id");
CREATE INDEX IF NOT EXISTS "form_fields_project_id_idx" ON "form_fields" ("project_id");
CREATE INDEX IF NOT EXISTS "form_fields_form_id_idx" ON "form_fields" ("form_id");
CREATE INDEX IF NOT EXISTS "forms_organization_id_idx" ON "forms" ("organization_id");
CREATE INDEX IF NOT EXISTS "forms_project_id_idx" ON "forms" ("project_id");
CREATE INDEX IF NOT EXISTS "projects_organization_id_idx" ON "projects" ("organization_id");
CREATE INDEX IF NOT EXISTS "response_values_organization_id_idx" ON "response_values" ("organization_id");
CREATE INDEX IF NOT EXISTS "response_values_project_id_idx" ON "response_values" ("project_id");
CREATE INDEX IF NOT EXISTS "response_values_form_id_idx" ON "response_values" ("form_id");
CREATE INDEX IF NOT EXISTS "response_values_response_id_idx" ON "response_values" ("response_id");
CREATE INDEX IF NOT EXISTS "response_values_field_id_idx" ON "response_values" ("field_id");
CREATE INDEX IF NOT EXISTS "responses_organization_id_idx" ON "responses" ("organization_id");
CREATE INDEX IF NOT EXISTS "responses_project_id_idx" ON "responses" ("project_id");
CREATE INDEX IF NOT EXISTS "responses_form_id_idx" ON "responses" ("form_id"); 