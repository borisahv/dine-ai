export type ResponseValueRepositoryCreateParam = {
  id: string
  createdAt: Date
  updatedAt: Date
  organizationId: string
  projectId: string
  formId: string
  responseId: string
  fieldId: string
  submittedBy: string
  intValues: number[]|null
  textValues: string[]|null
  fileValues: { name: string; path: string; type: string; size: number }[]|null
}

export interface ResponseValueRepository {
  create(values: ResponseValueRepositoryCreateParam[], tx?: unknown): Promise<void>
}
