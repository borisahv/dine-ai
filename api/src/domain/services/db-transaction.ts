export interface DbTransaction {
  call(callback: (tx: unknown) => Promise<void>): Promise<void>
}
