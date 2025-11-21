import { User } from '../../models/user'

export interface GetUserByEmailOrPhoneNumber {
  call(emailOrPhoneNumer: string): Promise<User>;
}
