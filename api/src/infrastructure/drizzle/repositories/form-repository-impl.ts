import { inject, injectable } from 'inversify'
import { DI_TYPES } from '../../../di-types'
import { Drizzle, DrizzleTransaction } from '..'
import { BffWebCreateResult, BffWebFindByProjectResult, BffWebFindOneResult, BffWebUpdateResult, FormRepository, FormRepositoryCreateParams, MobileFindAllResult } from '../../../domain/repositories/form-repository'
import { formFieldsTable, formsTable, usersTable } from '../schema'
import { and, asc, eq } from 'drizzle-orm'
import { v7 } from 'uuid'
import { FormFieldType } from '../../../domain/models/form'

@injectable()
export class FormRepositoryImpl implements FormRepository {
  constructor(
    @inject(DI_TYPES.Drizzle) private drizzle: Drizzle,
  ) {}

  mobileFindAll(organizationId: string, projectId: string): Promise<MobileFindAllResult[]> {
    return this.drizzle
      .select({
        id: formsTable.id,
        name: formsTable.name,
      })
      .from(formsTable)
      .where(
        and(
          eq(formsTable.organizationId, organizationId),
          eq(formsTable.projectId, projectId),
        )
      )
      .orderBy(asc(formsTable.name))
  }

  async bffWebFindOne(organizationId: string, projectId: string, formId: string): Promise<BffWebFindOneResult> {
    const form = await this.drizzle
      .select()
      .from(formsTable)
      .where(
        and(
          eq(formsTable.organizationId, organizationId),
          eq(formsTable.projectId, projectId),
          eq(formsTable.id, formId),
        )
      )

    if (!form.length) {
      throw new Error('Form not found')
    }

    const fieldRows = await this.drizzle
      .select({
        id: formFieldsTable.id,
        name: formFieldsTable.name,
        type: formFieldsTable.type,
        mandatory: formFieldsTable.mandatory,
        options: formFieldsTable.options,
        description: formFieldsTable.description,
        placeholder: formFieldsTable.placeholder,
        helpText: formFieldsTable.helpText,
        section: formFieldsTable.section,
        order: formFieldsTable.order,
        isConditional: formFieldsTable.isConditional,
        conditionalLogic: formFieldsTable.conditionalLogic,
        validation: formFieldsTable.validation,
        allowFileUpload: formFieldsTable.allowFileUpload,
        allowedFileTypes: formFieldsTable.allowedFileTypes,
        maxFileSize: formFieldsTable.maxFileSize,
        isSignature: formFieldsTable.isSignature,
        calculation: formFieldsTable.calculation,
        defaultValue: formFieldsTable.defaultValue,
        style: formFieldsTable.style
      })
      .from(formFieldsTable)
      .where(eq(formFieldsTable.formId, formId))

    console.log('DEBUG fieldRows:', JSON.stringify(fieldRows, null, 2))

    return {
      id: form[0].id,
      name: form[0].name,
      fields: fieldRows.map((row) => ({
        id: row.id,
        name: row.name,
        type: row.type,
        mandatory: row.mandatory,
        options: row.options,
        description: row.description,
        placeholder: row.placeholder,
        helpText: row.helpText,
        section: row.section,
        order: row.order,
        isConditional: row.isConditional,
        conditionalLogic: row.conditionalLogic,
        validation: row.validation,
        allowFileUpload: row.allowFileUpload,
        allowedFileTypes: row.allowedFileTypes,
        maxFileSize: row.maxFileSize,
        isSignature: row.isSignature,
        calculation: row.calculation,
        defaultValue: row.defaultValue,
        style: row.style
      })),
    } as BffWebFindOneResult
  }

  async bffWebFindAllByProject(organizationId: string, projectId: string): Promise<BffWebFindByProjectResult[]> {
    const forms = await this.drizzle
      .select({
        id: formsTable.id,
        name: formsTable.name,
        createdAt: formsTable.createdAt,
        updatedAt: formsTable.updatedAt,
        createdBy: formsTable.createdBy,
        user: {
          firstName: usersTable.firstName,
          lastName: usersTable.lastName,
        }
      })
      .from(formsTable)
      .leftJoin(usersTable, eq(formsTable.createdBy, usersTable.id))
      .where(
        and(
          eq(formsTable.organizationId, organizationId),
          eq(formsTable.projectId, projectId),
        )
      )
      .orderBy(asc(formsTable.name))

    return forms.map(form => ({
      id: form.id,
      name: form.name,
      createdAt: form.createdAt,
      updatedAt: form.updatedAt,
      createdBy: form.createdBy,
      user: form.user
    }))
  }

  async create(form: FormRepositoryCreateParams, tx?: DrizzleTransaction): Promise<void> {
    const db = tx ?? this.drizzle
    await db.insert(formsTable).values({
      id: form.id,
      createdAt: form.createdAt,
      updatedAt: form.updatedAt,
      organizationId: form.organizationId,
      projectId: form.projectId,
      name: form.name,
      description: form.description,
      createdBy: form.createdBy,
    })
  }

  async update(params: FormRepositoryCreateParams, tx?: unknown): Promise<void> {
    const drizzle = tx || this.drizzle
    await drizzle
      .update(formsTable)
      .set({
        name: params.name,
        updatedAt: new Date(),
      })
      .where(eq(formsTable.id, params.id))
  }

  async delete(organizationId: string, projectId: string, formId: string, tx?: unknown): Promise<void> {
    const db = tx ?? this.drizzle
    await db
      .delete(formsTable)
      .where(
        and(
          eq(formsTable.id, formId),
          eq(formsTable.organizationId, organizationId),
          eq(formsTable.projectId, projectId)
        )
      )
  }

  async deleteFields(formId: string, tx?: unknown): Promise<void> {
    const db = tx ?? this.drizzle
    await db
      .delete(formFieldsTable)
      .where(eq(formFieldsTable.formId, formId))
  }

  async bffWebCreate(organizationId: string, projectId: string, name: string, fields: Array<{ name: string, mandatory: boolean, type: FormFieldType, options?: string[] }>, userId: string, description?: string): Promise<BffWebCreateResult> {
    const formId = v7()
    const now = new Date()

    await this.drizzle.insert(formsTable).values({
      id: formId,
      organizationId,
      projectId,
      name,
      description,
      createdAt: now,
      updatedAt: now,
      createdBy: userId,
    })

    if (fields.length > 0) {
      await this.drizzle.insert(formFieldsTable).values(
        fields.map(field => ({
          id: v7(),
          formId,
          organizationId,
          projectId,
          name: field.name,
          type: field.type,
          mandatory: field.mandatory,
          options: field.options,
          createdAt: now,
          updatedAt: now,
          createdBy: userId,
        }))
      )
    }

    return {
      id: formId,
      name,
      description,
      fields: fields.map(field => ({
        id: v7(),
        name: field.name,
        type: field.type,
        mandatory: field.mandatory,
        options: field.options,
      })),
    }
  }

  async bffWebUpdate(organizationId: string, projectId: string, formId: string, name: string, fields: Array<{ 
    name: string, 
    mandatory: boolean, 
    type: FormFieldType, 
    options?: string[]
    description?: string
    placeholder?: string
    helpText?: string
    validation?: {
      minLength?: number
      maxLength?: number
      min?: number
      max?: number
      pattern?: string
      customValidation?: string
    }
    allowFileUpload?: boolean
    allowedFileTypes?: string[]
    maxFileSize?: number
    isSignature?: boolean
    calculation?: {
      formula: string
      dependencies: string[]
    }
    defaultValue?: string
    style?: {
      width?: string
      height?: string
      color?: string
      backgroundColor?: string
      fontSize?: string
      customClass?: string
    }
    section?: string
    order?: number
    isConditional?: boolean
    conditionalLogic?: {
      fieldId: string
      operator: string
      value: string
    }
  }>, userId: string, description?: string): Promise<BffWebUpdateResult> {
    const now = new Date()

    await this.drizzle
      .update(formsTable)
      .set({
        name,
        description,
        updatedAt: now,
      })
      .where(
        and(
          eq(formsTable.id, formId),
          eq(formsTable.organizationId, organizationId),
          eq(formsTable.projectId, projectId)
        )
      )

    await this.deleteFields(formId)

    if (fields.length > 0) {
      await this.drizzle.insert(formFieldsTable).values(
        fields.map(field => ({
          id: v7(),
          formId,
          organizationId,
          projectId,
          name: field.name,
          type: field.type,
          mandatory: field.mandatory,
          options: field.options,
          description: field.description,
          placeholder: field.placeholder,
          helpText: field.helpText,
          validation: field.validation,
          defaultValue: field.defaultValue,
          order: field.order,
          section: field.section,
          isConditional: field.isConditional,
          conditionalLogic: field.conditionalLogic,
          allowFileUpload: field.allowFileUpload,
          allowedFileTypes: field.allowedFileTypes,
          maxFileSize: field.maxFileSize,
          isSignature: field.isSignature,
          calculation: field.calculation,
          style: field.style,
          createdAt: now,
          updatedAt: now,
          createdBy: userId,
        }))
      )
    }

    return {
      id: formId,
      name,
      description,
      fields: fields.map(field => ({
        id: v7(),
        name: field.name,
        type: field.type,
        mandatory: field.mandatory,
        options: field.options,
        description: field.description,
        placeholder: field.placeholder,
        helpText: field.helpText,
        validation: field.validation,
        defaultValue: field.defaultValue,
        order: field.order,
        section: field.section,
        isConditional: field.isConditional,
        conditionalLogic: field.conditionalLogic,
        allowFileUpload: field.allowFileUpload,
        allowedFileTypes: field.allowedFileTypes,
        maxFileSize: field.maxFileSize,
        isSignature: field.isSignature,
        calculation: field.calculation,
        style: field.style,
      }))
    }
  }

  async bffWebDelete(organizationId: string, projectId: string, formId: string): Promise<void> {
    await this.drizzle.transaction(async (tx) => {
      await tx.delete(formsTable).where(
        and(
          eq(formsTable.organizationId, organizationId),
          eq(formsTable.projectId, projectId),
          eq(formsTable.id, formId)
        )
      )
    })
  }

  async bffWebFindById(organizationId: string, projectId: string, formId: string): Promise<BffWebFindOneResult> {
    const form = await this.drizzle.query.formsTable.findFirst({
      where: and(
        eq(formsTable.organizationId, organizationId),
        eq(formsTable.projectId, projectId),
        eq(formsTable.id, formId)
      ),
      with: {
        fields: true
      }
    })

    if (!form) {
      throw new Error('Form not found')
    }

    // Get form fields with all advanced options using explicit SQL query
    const fields = await this.drizzle
      .select({
        id: formFieldsTable.id,
        name: formFieldsTable.name,
        type: formFieldsTable.type,
        mandatory: formFieldsTable.mandatory,
        options: formFieldsTable.options,
        description: formFieldsTable.description,
        placeholder: formFieldsTable.placeholder,
        helpText: formFieldsTable.helpText,
        validation: formFieldsTable.validation,
        defaultValue: formFieldsTable.defaultValue,
        order: formFieldsTable.order,
        section: formFieldsTable.section,
        isConditional: formFieldsTable.isConditional,
        conditionalLogic: formFieldsTable.conditionalLogic,
        allowFileUpload: formFieldsTable.allowFileUpload,
        allowedFileTypes: formFieldsTable.allowedFileTypes,
        maxFileSize: formFieldsTable.maxFileSize,
        isSignature: formFieldsTable.isSignature,
        calculation: formFieldsTable.calculation,
        style: formFieldsTable.style,
      })
      .from(formFieldsTable)
      .where(
        and(
          eq(formFieldsTable.formId, formId),
          eq(formFieldsTable.organizationId, organizationId),
          eq(formFieldsTable.projectId, projectId)
        )
      )
      .orderBy(asc(formFieldsTable.order))

    return {
      id: form.id,
      name: form.name,
      description: form.description,
      fields: fields.map(field => ({
        id: field.id,
        name: field.name,
        type: field.type,
        mandatory: field.mandatory,
        options: field.options ?? undefined,
        description: field.description ?? undefined,
        placeholder: field.placeholder ?? undefined,
        helpText: field.helpText ?? undefined,
        validation: field.validation ?? undefined,
        defaultValue: field.defaultValue ?? undefined,
        order: field.order ?? undefined,
        section: field.section ?? undefined,
        isConditional: field.isConditional ?? undefined,
        conditionalLogic: field.conditionalLogic ?? undefined,
        allowFileUpload: field.allowFileUpload ?? undefined,
        allowedFileTypes: field.allowedFileTypes ?? undefined,
        maxFileSize: field.maxFileSize ?? undefined,
        isSignature: field.isSignature ?? undefined,
        calculation: field.calculation ?? undefined,
        style: field.style ?? undefined,
      }))
    }
  }
}
