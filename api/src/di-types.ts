export const DI_TYPES = {
  JwtSecret: Symbol('JwtSecret'),
  Drizzle: Symbol('Drizzle'),
  Fastify: Symbol('Fastify'),
  Logger: Symbol('Logger'),
  // Services
  DbTransaction: Symbol('DbTransaction'),
  // Repositories
  OrganizationRepository: Symbol('OrganizationRepository'),
  ProjectRepository: Symbol('ProjectRepository'),
  FormRepository: Symbol('FormRepository'),
  FormFieldRepository: Symbol('FormFieldRepository'),
  ResponseRepository: Symbol('ResponseRepository'),
  ResponseValueRepository: Symbol('ResponseValueRepository'),
  GetResponseDetailsRepository: Symbol('GetResponseDetailsRepository'),
  // Use cases
  GetUserByEmailOrPhoneNumber: Symbol('GetUserByEmailOrPhoneNumber'),
  GetUserById: Symbol('GetUserById'),
  Login: Symbol('Login'),
  CreateOrganization: Symbol('CreateOrganization'),
  CreateProject: Symbol('CreateProject'),
  CreateForm: Symbol('CreateForm'),
  SaveResponse: Symbol('SaveResponse'),
  GetResponsesForMobileResponseListPage: Symbol('GetResponsesForMobileResponseListPage'),
  UpdateForm: Symbol('UpdateForm'),
  DeleteForm: Symbol('DeleteForm'),
  UpdateProject: Symbol.for('UpdateProject'),
  AuthMiddleware: Symbol('AuthMiddleware'),
} as const
