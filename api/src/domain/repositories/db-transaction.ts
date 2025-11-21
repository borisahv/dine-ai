export interface DbTransaction {
  run<T>(callback: (tx: unknown) => Promise<T>): Promise<T>
} 