import { inject, injectable } from 'inversify'
import { Drizzle } from '../..'
import { DI_TYPES } from '../../../../di-types'
import { formFieldsTable, responsesTable, responseValuesTable, usersTable } from '../../schema'
import { and, eq, sql } from 'drizzle-orm'
import { GetResponseDetailsRepository, GetResponseDetailsRepositoryParam, GetResponseDetailsRepositoryResult } from '../../../../domain/repositories/response/get-response-details-repository'

@injectable()
export class GetResponseDetailsRepositoryImpl implements GetResponseDetailsRepository {
  constructor(
    @inject(DI_TYPES.Drizzle) private drizzle: Drizzle,
  ) {}

  async call(param: GetResponseDetailsRepositoryParam): Promise<GetResponseDetailsRepositoryResult> {
    const valuesQuery = this.drizzle
      .select({
        fieldId: responseValuesTable.fieldId,
        intValues: responseValuesTable.intValues,
        textValues: responseValuesTable.textValues,
        fileValues: responseValuesTable.fileValues,
        rowNum: sql`ROW_NUMBER() OVER (PARTITION BY ${responseValuesTable.fieldId} ORDER BY ${responseValuesTable.fieldId} DESC)`.as('row_num'),
      })
      .from(responseValuesTable)
      .where(
        and(
          eq(responseValuesTable.organizationId, param.organizationId),
          eq(responseValuesTable.projectId, param.projectId),
          eq(responseValuesTable.formId, param.formId),
          eq(responseValuesTable.responseId, param.responseId),
        )
      )
      .as('values_query')

    const valueRows = await this.drizzle
      .select({
        id: valuesQuery.fieldId,
        name: formFieldsTable.name,
        type: formFieldsTable.type,
        intValues: valuesQuery.intValues,
        textValues: valuesQuery.textValues,
        fileValues: valuesQuery.fileValues,
      })
      .from(valuesQuery)
      .innerJoin(formFieldsTable, eq(formFieldsTable.id, valuesQuery.fieldId))
      .where(eq(valuesQuery.rowNum, 1))

    const responseRows = await this.drizzle
      .select({
        createdAt: responsesTable.createdAt,
        updatedAt: responsesTable.updatedAt,
        submittedBy: {
          id: usersTable.id,
          firstName: usersTable.firstName,
          lastName: usersTable.lastName,
        },
      })
      .from(responsesTable)
      .innerJoin(usersTable, eq(responsesTable.submittedBy, usersTable.id))
      .where(
        and(
          eq(responsesTable.organizationId, param.organizationId),
          eq(responsesTable.projectId, param.projectId),
          eq(responsesTable.formId, param.formId),
          eq(responsesTable.id, param.responseId),
        )
      )

    return {
      ...responseRows[0],
      fields: valueRows,
    }
  }
}
