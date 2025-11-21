-- Création des types enum
DO $$ BEGIN
    CREATE TYPE "form_field_type_enum" AS ENUM (
        'text',
        'number',
        'date',
        'textarea',
        'email',
        'select',
        'multiselect',
        'radio',
        'checkbox',
        'file',
        'signature'
    );
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;

-- Création des tables
CREATE TABLE IF NOT EXISTS "users" (
    "id" uuid PRIMARY KEY NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "email" varchar(255),
    "phone_number" varchar(255),
    "password" text NOT NULL,
    "first_name" varchar(255) NOT NULL,
    "last_name" varchar(255) NOT NULL,
    CONSTRAINT "users_email_unique" UNIQUE("email"),
    CONSTRAINT "users_phone_number_unique" UNIQUE("phone_number")
);

CREATE TABLE IF NOT EXISTS "organizations" (
    "id" uuid PRIMARY KEY NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "name" varchar(255) NOT NULL,
    "created_by" uuid NOT NULL,
    CONSTRAINT "organizations_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "users"("id") ON DELETE no action ON UPDATE no action
);

CREATE TABLE IF NOT EXISTS "projects" (
    "id" uuid PRIMARY KEY NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "name" varchar(255) NOT NULL,
    "description" text,
    "organization_id" uuid NOT NULL,
    "created_by" uuid NOT NULL,
    CONSTRAINT "projects_organization_id_organizations_id_fk" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "projects_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "users"("id") ON DELETE no action ON UPDATE no action
);

CREATE TABLE IF NOT EXISTS "forms" (
    "id" uuid PRIMARY KEY NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "name" varchar(255) NOT NULL,
    "description" text,
    "organization_id" uuid NOT NULL,
    "project_id" uuid NOT NULL,
    "created_by" uuid NOT NULL,
    CONSTRAINT "forms_organization_id_organizations_id_fk" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "forms_project_id_projects_id_fk" FOREIGN KEY ("project_id") REFERENCES "projects"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "forms_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "users"("id") ON DELETE no action ON UPDATE no action
);

CREATE TABLE IF NOT EXISTS "form_fields" (
    "id" uuid PRIMARY KEY NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "name" varchar(255) NOT NULL,
    "type" form_field_type_enum NOT NULL,
    "required" boolean NOT NULL DEFAULT false,
    "mandatory" boolean NOT NULL DEFAULT false,
    "options" text[],
    "validation" jsonb,
    "description" text,
    "placeholder" text,
    "help_text" text,
    "order" integer NOT NULL DEFAULT 0,
    "section" text,
    "is_conditional" boolean NOT NULL DEFAULT false,
    "conditional_logic" jsonb,
    "allow_file_upload" boolean NOT NULL DEFAULT false,
    "allowed_file_types" text[],
    "max_file_size" integer,
    "is_signature" boolean NOT NULL DEFAULT false,
    "calculation" jsonb,
    "default_value" text,
    "style" jsonb,
    "organization_id" uuid NOT NULL,
    "project_id" uuid NOT NULL,
    "form_id" uuid NOT NULL,
    "created_by" uuid NOT NULL,
    CONSTRAINT "form_fields_organization_id_organizations_id_fk" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "form_fields_project_id_projects_id_fk" FOREIGN KEY ("project_id") REFERENCES "projects"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "form_fields_form_id_forms_id_fk" FOREIGN KEY ("form_id") REFERENCES "forms"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "form_fields_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "users"("id") ON DELETE no action ON UPDATE no action
);

CREATE TABLE IF NOT EXISTS "responses" (
    "id" uuid PRIMARY KEY NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "organization_id" uuid NOT NULL,
    "project_id" uuid NOT NULL,
    "form_id" uuid NOT NULL,
    "submitted_by" uuid NOT NULL,
    "created_by" uuid NOT NULL,
    CONSTRAINT "responses_organization_id_organizations_id_fk" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "responses_project_id_projects_id_fk" FOREIGN KEY ("project_id") REFERENCES "projects"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "responses_form_id_forms_id_fk" FOREIGN KEY ("form_id") REFERENCES "forms"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "responses_submitted_by_users_id_fk" FOREIGN KEY ("submitted_by") REFERENCES "users"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "responses_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "users"("id") ON DELETE no action ON UPDATE no action
);

CREATE TABLE IF NOT EXISTS "response_values" (
    "id" uuid PRIMARY KEY NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "organization_id" uuid NOT NULL,
    "project_id" uuid NOT NULL,
    "form_id" uuid NOT NULL,
    "response_id" uuid NOT NULL,
    "field_id" uuid NOT NULL,
    "submitted_by" uuid NOT NULL,
    "created_by" uuid NOT NULL,
    "int_values" integer[],
    "text_values" text[],
    "file_values" jsonb[],
    CONSTRAINT "response_values_organization_id_organizations_id_fk" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "response_values_project_id_projects_id_fk" FOREIGN KEY ("project_id") REFERENCES "projects"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "response_values_form_id_forms_id_fk" FOREIGN KEY ("form_id") REFERENCES "forms"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "response_values_response_id_responses_id_fk" FOREIGN KEY ("response_id") REFERENCES "responses"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "response_values_field_id_form_fields_id_fk" FOREIGN KEY ("field_id") REFERENCES "form_fields"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "response_values_submitted_by_users_id_fk" FOREIGN KEY ("submitted_by") REFERENCES "users"("id") ON DELETE no action ON UPDATE no action,
    CONSTRAINT "response_values_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "users"("id") ON DELETE no action ON UPDATE no action
); 