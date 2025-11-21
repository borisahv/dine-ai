export type GetResponsesForMobileResponseListPageParam = {
  organizationId: string
  projectId: string
  formId: string
}

export type GetResponsesForMobileResponseListPageParamsResult = {
  id: string
  createdAt: Date
  updatedAt: Date
  submittedBy: {
    id: string
    firstName: string
    lastName: string
  }
}

export interface GetResponsesForMobileResponseListPage {
  call(param: GetResponsesForMobileResponseListPageParam): Promise<GetResponsesForMobileResponseListPageParamsResult[]>
}
