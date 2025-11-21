import { Container, interfaces } from 'inversify'
import { FastifyInstance, FastifyBaseLogger } from 'fastify'
import { Drizzle, dbDrizzle } from './infrastructure/drizzle'
import { Login } from './domain/use-cases/auth/login'
import { GetUserByEmailOrPhoneNumberImpl } from './infrastructure/drizzle/use-cases/users/get-user-by-email-or-phone-number-impl'
import { DI_TYPES } from './di-types'
import { fastify } from './infrastructure/http'
import { GetUserByIdImpl } from './infrastructure/drizzle/use-cases/users/get-user-by-id-impl'
import { CreateOrganization, CreateOrganizationImpl } from './domain/use-cases/organization/create-organization'
import { OrganizationRepositoryImpl } from './infrastructure/drizzle/repositories/organization-repository-impl'
import { OrganizationRepository } from './domain/repositories/organization-repository'
import { GetUserByEmailOrPhoneNumber } from './domain/use-cases/user/get-user-by-email-or-phone-number'
import { GetUserById } from './domain/use-cases/user/get-user-by-id'
import { CreateProject, CreateProjectImpl } from './domain/use-cases/project/create-project'
import { ProjectRepository } from './domain/repositories/project-repository'
import { ProjectRepositoryImpl } from './infrastructure/drizzle/repositories/project-repository-impl'
import { FormRepositoryImpl } from './infrastructure/drizzle/repositories/form-repository-impl'
import { FormRepository } from './domain/repositories/form-repository'
import { CreateForm, CreateFormImpl } from './domain/use-cases/form/create-form'
import { DbTransactionImpl } from './infrastructure/drizzle/services/db-transaction-impl'
import { DbTransaction } from './domain/services/db-transaction'
import { FormFieldRepositoryImpl } from './infrastructure/drizzle/repositories/form-field-repository-impl'
import { FormFieldRepository } from './domain/repositories/form-field-repository'
import { ResponseRepositoryImpl } from './infrastructure/drizzle/repositories/response-repository-impl'
import { ResponseRepository } from './domain/repositories/response-repository'
import { ResponseValueRepositoryImpl } from './infrastructure/drizzle/repositories/response-value-repository-impl'
import { ResponseValueRepository } from './domain/repositories/response-value-repository'
import { SaveResponse, SaveResponseImpl } from './domain/use-cases/response/save-response'
import { GetResponsesForMobileResponseListPage } from './domain/use-cases/response/get-responses-for-mobile-response-list-page'
import { GetResponsesForMobileResponseListPageImpl } from './infrastructure/drizzle/use-cases/response/get-responses-for-mobile-response-list-page-impl'
import { GetResponseDetailsRepository } from './domain/repositories/response/get-response-details-repository'
import { GetResponseDetailsRepositoryImpl } from './infrastructure/drizzle/repositories/response/get-response-details-repository-impl'
import { UpdateForm, UpdateFormImpl } from './infrastructure/drizzle/use-cases/form/update-form-impl'
import { DeleteForm, DeleteFormImpl } from './domain/use-cases/form/delete-form'
import { UpdateProject } from './domain/use-cases/project/update-project'
import AuthMiddleware from './routes/v1/(authenticated)/middleware'
import * as dotenv from 'dotenv'
import path from 'path'

// on charge le .env à la racine
dotenv.config({ path: path.resolve(__dirname, '../../.env') })

export const container = new Container({
  defaultScope: 'Singleton',
  autoBindInjectable: true,
})

export function initializeDependencies() {
  container.bind<string>(DI_TYPES.JwtSecret).toConstantValue(process.env.JWT_SECRET)

  container.bind<Drizzle>(DI_TYPES.Drizzle).toConstantValue(dbDrizzle)
  container.bind<FastifyInstance>(DI_TYPES.Fastify).toConstantValue(fastify)
  container.bind<FastifyBaseLogger>(DI_TYPES.Logger).toConstantValue(fastify.log)

  // Services
  container
    .bind<DbTransaction>(DI_TYPES.DbTransaction)
    .to(DbTransactionImpl)

  // Repositories
  container
    .bind<OrganizationRepository>(DI_TYPES.OrganizationRepository)
    .to(OrganizationRepositoryImpl)

  container
    .bind<ProjectRepository>(DI_TYPES.ProjectRepository)
    .to(ProjectRepositoryImpl)

  container
    .bind<FormRepository>(DI_TYPES.FormRepository)
    .to(FormRepositoryImpl)

  container
    .bind<FormFieldRepository>(DI_TYPES.FormFieldRepository)
    .to(FormFieldRepositoryImpl)

  container
    .bind<ResponseRepository>(DI_TYPES.ResponseRepository)
    .to(ResponseRepositoryImpl)

  container
    .bind<ResponseValueRepository>(DI_TYPES.ResponseValueRepository)
    .to(ResponseValueRepositoryImpl)

  container
    .bind<GetResponseDetailsRepository>(DI_TYPES.GetResponseDetailsRepository)
    .to(GetResponseDetailsRepositoryImpl)

  // Use cases
  container
    .bind<GetUserByEmailOrPhoneNumber>(DI_TYPES.GetUserByEmailOrPhoneNumber)
    .to(GetUserByEmailOrPhoneNumberImpl)

  container
    .bind<GetUserById>(DI_TYPES.GetUserById)
    .to(GetUserByIdImpl)

  container
    .bind<CreateOrganization>(DI_TYPES.CreateOrganization)
    .to(CreateOrganizationImpl)

  container
    .bind<CreateProject>(DI_TYPES.CreateProject)
    .to(CreateProjectImpl)

  container
    .bind<UpdateProject>(DI_TYPES.UpdateProject)
    .to(UpdateProject)

  container
    .bind<CreateForm>(DI_TYPES.CreateForm)
    .to(CreateFormImpl)

  container
    .bind<UpdateForm>(DI_TYPES.UpdateForm)
    .to(UpdateFormImpl)

  container
    .bind<DeleteForm>(DI_TYPES.DeleteForm)
    .to(DeleteFormImpl)

  container
    .bind<SaveResponse>(DI_TYPES.SaveResponse)
    .to(SaveResponseImpl)

  container
    .bind<GetResponsesForMobileResponseListPage>(DI_TYPES.GetResponsesForMobileResponseListPage)
    .to(GetResponsesForMobileResponseListPageImpl)

  container.bind<Login>(DI_TYPES.Login).to(Login)

  container.bind(DI_TYPES.AuthMiddleware).to(AuthMiddleware)
}

export function getDependency<T>(identifier: interfaces.ServiceIdentifier<T>): T {
  return container.get<T>(identifier)
}
