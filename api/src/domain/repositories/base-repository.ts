export interface BaseRepository<T> {
  create(model: T): Promise<T>
  findAll(): Promise<T[]>
}
