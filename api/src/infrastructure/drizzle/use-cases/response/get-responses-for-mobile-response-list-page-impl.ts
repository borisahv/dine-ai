import { inject, injectable } from 'inversify'
import { Drizzle } from '../..'
import { GetResponsesForMobileResponseListPage, GetResponsesForMobileResponseListPageParam, GetResponsesForMobileResponseListPageParamsResult } from '../../../../domain/use-cases/response/get-responses-for-mobile-response-list-page'
import { DI_TYPES } from '../../../../di-types'
import { responsesTable, usersTable } from '../../schema'
import { and, desc, eq } from 'drizzle-orm'

@injectable()
export class GetResponsesForMobileResponseListPageImpl implements GetResponsesForMobileResponseListPage {
  constructor(
    @inject(DI_TYPES.Drizzle) private drizzle: Drizzle,
  ) {}

  async call(param: GetResponsesForMobileResponseListPageParam): Promise<GetResponsesForMobileResponseListPageParamsResult[]> {
    return this.drizzle
      .select({
        id: responsesTable.id,
        submittedBy: {
          id: usersTable.id,
          firstName: usersTable.firstName,
          lastName: usersTable.lastName,
        },
        createdAt: responsesTable.createdAt,
        updatedAt: responsesTable.updatedAt,
      })
      .from(responsesTable)
      .innerJoin(usersTable, eq(responsesTable.submittedBy, usersTable.id))
      .where(
        and(
          eq(responsesTable.organizationId, param.organizationId),
          eq(responsesTable.projectId, param.projectId),
          eq(responsesTable.formId, param.formId),
        )
      )
      .orderBy(desc(responsesTable.updatedAt))
  }
}
