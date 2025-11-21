import { User } from '../../models/user'

export interface GetUserById {
  call(id: string): Promise<User>;
}
