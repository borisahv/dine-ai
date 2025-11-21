export type ResponseRepositoryCreateParam = {
  id: string
  createdAt: Date
  updatedAt: Date
  organizationId: string
  projectId: string
  formId: string
  submittedBy: string
}

export interface ResponseRepository {
  create(response: ResponseRepositoryCreateParam, tx?: unknown): Promise<void>
}
