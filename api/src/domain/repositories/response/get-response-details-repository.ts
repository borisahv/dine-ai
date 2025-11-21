export type GetResponseDetailsRepositoryParam = {
  organizationId: string
  projectId: string
  formId: string
  responseId: string
}

export type GetResponseDetailsRepositoryResult = {
  createdAt: Date
  updatedAt: Date
  submittedBy: {
    id: string
    firstName: string
    lastName: string
  }
  fields: {
    id: string
    name: string
    type: string
    intValues: number[]|null
    textValues: string[]|null
    fileValues: {
      name: string
      type: string
      size: number
      path: string
    }[]|null
  }[]
}

export interface GetResponseDetailsRepository {
  call(fields: GetResponseDetailsRepositoryParam): Promise<GetResponseDetailsRepositoryResult>
}
