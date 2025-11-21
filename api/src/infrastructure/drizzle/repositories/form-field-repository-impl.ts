import { inject, injectable } from 'inversify'
import { DI_TYPES } from '../../../di-types'
import { Drizzle, DrizzleTransaction } from '..'
import { formFieldsTable } from '../schema'
import { FormFieldRepository, FormFieldRepositoryCreateParams } from '../../../domain/repositories/form-field-repository'
import { eq } from 'drizzle-orm'

@injectable()
export class FormFieldRepositoryImpl implements FormFieldRepository {
  constructor(
    @inject(DI_TYPES.Drizzle) private drizzle: Drizzle,
  ) {}

  async create(fields: FormFieldRepositoryCreateParams[], tx?: DrizzleTransaction): Promise<void> {
    try {
      console.log('FormFieldRepositoryImpl.create - fields:', fields)
      const db = tx ?? this.drizzle
      const values: typeof formFieldsTable.$inferInsert[] = fields.map((field) => {
        const value: typeof formFieldsTable.$inferInsert = {
          id: field.id,
          createdAt: field.createdAt,
          updatedAt: field.updatedAt,
          organizationId: field.organizationId,
          projectId: field.projectId,
          formId: field.formId,
          name: field.name,
          type: field.type,
          mandatory: field.mandatory,
          options: field.options || null,
          createdBy: field.createdBy,
          description: field.description,
          placeholder: field.placeholder,
          helpText: field.helpText,
          section: field.section,
          order: field.order,
          isConditional: field.isConditional,
          conditionalLogic: field.conditionalLogic,
          validation: field.validation,
          allowFileUpload: field.allowFileUpload,
          allowedFileTypes: field.allowedFileTypes,
          maxFileSize: field.maxFileSize,
          isSignature: field.isSignature,
          calculation: field.calculation,
          defaultValue: field.defaultValue,
          style: field.style
        }

        return value
      })
      console.log('FormFieldRepositoryImpl.create - values:', values)
      await db.insert(formFieldsTable).values(values)
    } catch (error) {
      console.error('FormFieldRepositoryImpl.create - error:', error)
      throw error
    }
  }

  async deleteByFormId(formId: string, tx?: DrizzleTransaction): Promise<void> {
    const db = tx ?? this.drizzle
    await db
      .delete(formFieldsTable)
      .where(eq(formFieldsTable.formId, formId))
  }
}
