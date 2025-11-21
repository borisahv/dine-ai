import { relations } from 'drizzle-orm'
import { pgTable, text, timestamp, varchar, pgEnum, boolean, integer, jsonb, serial, primaryKey } from 'drizzle-orm/pg-core'

// Table pour suivre les migrations
export const drizzleMigrationsTable = pgTable('drizzle_migrations', {
  id: serial('id').primaryKey(),
  hash: text('hash').notNull(),
  createdAt: timestamp('created_at', { withTimezone: true }).defaultNow()
})

// Types enum
export const formFieldTypeEnum = pgEnum('form_field_type_enum', [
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
])

export const formFieldTypeNumberEnum = pgEnum('form_field_type_number_enum', [
  'integer',
  'double'
])

// Tables
export const usersTable = pgTable('users', {
  id: varchar('id', { length: 36 }).primaryKey(),
  createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
  updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
  email: varchar('email', { length: 255 }).unique(),
  phoneNumber: varchar('phone_number', { length: 255 }).unique(),
  password: text('password').notNull(),
  firstName: varchar('first_name', { length: 255 }).notNull(),
  lastName: varchar('last_name', { length: 255 }).notNull(),
  defaultRole: varchar('default_role', { length: 64 }),
})

export const organizationsTable = pgTable('organizations', {
  id: varchar('id', { length: 36 }).primaryKey(),
  createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
  updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
  name: varchar('name', { length: 255 }).notNull(),
  createdBy: varchar('created_by', { length: 36 }).notNull().references(() => usersTable.id),
  description: text('description'),
  active: boolean('active').default(true),
})

export const projectsTable = pgTable('projects', {
  id: varchar('id', { length: 36 }).primaryKey(),
  createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
  updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
  name: varchar('name', { length: 255 }).notNull(),
  description: text('description'),
  organizationId: varchar('organization_id', { length: 36 }).notNull().references(() => organizationsTable.id),
  createdBy: varchar('created_by', { length: 36 }).notNull().references(() => usersTable.id),
})

export const formsTable = pgTable('forms', {
  id: varchar('id', { length: 36 }).primaryKey(),
  createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
  updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
  organizationId: varchar('organization_id', { length: 36 }).notNull().references(() => organizationsTable.id),
  projectId: varchar('project_id', { length: 36 }).notNull().references(() => projectsTable.id),
  name: varchar('name', { length: 255 }).notNull(),
  description: text('description'),
  createdBy: varchar('created_by', { length: 36 }).notNull().references(() => usersTable.id),
})

export const formFieldsTable = pgTable('form_fields', {
  id: varchar('id', { length: 36 }).primaryKey(),
  createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
  updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
  organizationId: varchar('organization_id', { length: 36 }).notNull().references(() => organizationsTable.id),
  projectId: varchar('project_id', { length: 36 }).notNull().references(() => projectsTable.id),
  formId: varchar('form_id', { length: 36 }).notNull().references(() => formsTable.id, { onDelete: 'cascade' }),
  name: text('name').notNull(),
  type: formFieldTypeEnum('type').notNull(),
  required: boolean('required').notNull().default(false),
  mandatory: boolean('mandatory').notNull().default(false),
  options: text('options').array(),
  validation: jsonb('validation'),
  description: text('description'),
  placeholder: text('placeholder'),
  helpText: text('help_text'),
  order: integer('order').notNull().default(0),
  section: text('section'),
  isConditional: boolean('is_conditional').notNull().default(false),
  conditionalLogic: jsonb('conditional_logic'),
  allowFileUpload: boolean('allow_file_upload').notNull().default(false),
  allowedFileTypes: text('allowed_file_types').array(),
  maxFileSize: integer('max_file_size'),
  isSignature: boolean('is_signature').notNull().default(false),
  calculation: jsonb('calculation'),
  defaultValue: text('default_value'),
  style: jsonb('style'),
  createdBy: varchar('created_by', { length: 36 }).notNull().references(() => usersTable.id),
})

export const responsesTable = pgTable('responses', {
  id: varchar('id', { length: 36 }).primaryKey(),
  createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
  updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
  organizationId: varchar('organization_id', { length: 36 }).notNull().references(() => organizationsTable.id),
  projectId: varchar('project_id', { length: 36 }).notNull().references(() => projectsTable.id),
  formId: varchar('form_id', { length: 36 }).notNull().references(() => formsTable.id),
  submittedBy: varchar('submitted_by', { length: 36 }).notNull().references(() => usersTable.id),
  createdBy: varchar('created_by', { length: 36 }).notNull().references(() => usersTable.id),
})

export const responseValuesTable = pgTable('response_values', {
  id: varchar('id', { length: 36 }).primaryKey(),
  createdAt: timestamp('created_at', { withTimezone: true }).notNull().defaultNow(),
  updatedAt: timestamp('updated_at', { withTimezone: true }).notNull().defaultNow(),
  organizationId: varchar('organization_id', { length: 36 }).notNull().references(() => organizationsTable.id),
  projectId: varchar('project_id', { length: 36 }).notNull().references(() => projectsTable.id),
  formId: varchar('form_id', { length: 36 }).notNull().references(() => formsTable.id),
  responseId: varchar('response_id', { length: 36 }).notNull().references(() => responsesTable.id),
  fieldId: varchar('field_id', { length: 36 }).notNull().references(() => formFieldsTable.id),
  submittedBy: varchar('submitted_by', { length: 36 }).notNull().references(() => usersTable.id),
  createdBy: varchar('created_by', { length: 36 }).notNull().references(() => usersTable.id),
  intValues: integer('int_values').array(),
  textValues: text('text_values').array(),
  fileValues: jsonb('file_values').array(),
})

export const userOrganizationRolesTable = pgTable('user_organization_roles', {
  id: varchar('id', { length: 36 }),
  userId: varchar('user_id', { length: 36 }).notNull().references(() => usersTable.id, { onDelete: 'cascade' }),
  organizationId: varchar('organization_id', { length: 36 }).notNull().references(() => organizationsTable.id, { onDelete: 'cascade' }),
  role: text('role').notNull().default('member'),
  createdAt: timestamp('created_at', { withTimezone: true }).defaultNow(),
  updatedAt: timestamp('updated_at', { withTimezone: true }).defaultNow(),
}, (table) => ({
  pk: primaryKey(table.userId, table.organizationId)
}))

// Relations
export const usersRelations = relations(usersTable, ({ many }) => ({
  organizations: many(organizationsTable),
  projects: many(projectsTable),
  responses: many(responsesTable),
  responseValues: many(responseValuesTable),
}))

export const organizationsRelations = relations(organizationsTable, ({ one, many }) => ({
  createdBy: one(usersTable, { fields: [organizationsTable.createdBy], references: [usersTable.id] }),
  projects: many(projectsTable),
  forms: many(formsTable),
  formFields: many(formFieldsTable),
  responses: many(responsesTable),
  responseValues: many(responseValuesTable),
}))

export const projectsRelations = relations(projectsTable, ({ one, many }) => ({
  organization: one(organizationsTable, { fields: [projectsTable.organizationId], references: [organizationsTable.id] }),
  createdBy: one(usersTable, { fields: [projectsTable.createdBy], references: [usersTable.id] }),
  forms: many(formsTable),
  formFields: many(formFieldsTable),
  responses: many(responsesTable),
  responseValues: many(responseValuesTable),
}))

export const formsRelations = relations(formsTable, ({ one, many }) => ({
  organization: one(organizationsTable, { fields: [formsTable.organizationId], references: [organizationsTable.id] }),
  project: one(projectsTable, { fields: [formsTable.projectId], references: [projectsTable.id] }),
  createdBy: one(usersTable, { fields: [formsTable.createdBy], references: [usersTable.id] }),
  fields: many(formFieldsTable),
  responses: many(responsesTable),
  responseValues: many(responseValuesTable),
}))

export const formFieldsRelations = relations(formFieldsTable, ({ one, many }) => ({
  organization: one(organizationsTable, { fields: [formFieldsTable.organizationId], references: [organizationsTable.id] }),
  project: one(projectsTable, { fields: [formFieldsTable.projectId], references: [projectsTable.id] }),
  form: one(formsTable, { fields: [formFieldsTable.formId], references: [formsTable.id] }),
  responseValues: many(responseValuesTable),
}))

export const responsesRelations = relations(responsesTable, ({ one, many }) => ({
  organization: one(organizationsTable, { fields: [responsesTable.organizationId], references: [organizationsTable.id] }),
  project: one(projectsTable, { fields: [responsesTable.projectId], references: [projectsTable.id] }),
  form: one(formsTable, { fields: [responsesTable.formId], references: [formsTable.id] }),
  submittedBy: one(usersTable, { fields: [responsesTable.submittedBy], references: [usersTable.id] }),
  responseValues: many(responseValuesTable),
}))

export const responseValuesRelations = relations(responseValuesTable, ({ one }) => ({
  organization: one(organizationsTable, { fields: [responseValuesTable.organizationId], references: [organizationsTable.id] }),
  project: one(projectsTable, { fields: [responseValuesTable.projectId], references: [projectsTable.id] }),
  form: one(formsTable, { fields: [responseValuesTable.formId], references: [formsTable.id] }),
  response: one(responsesTable, { fields: [responseValuesTable.responseId], references: [responsesTable.id] }),
  field: one(formFieldsTable, { fields: [responseValuesTable.fieldId], references: [formFieldsTable.id] }),
  submittedBy: one(usersTable, { fields: [responseValuesTable.submittedBy], references: [usersTable.id] }),
}))
