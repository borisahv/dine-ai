export const parseNullable = <T>(parser: (value: unknown) => T, value: unknown): T | null => {
  if (value === null || value === undefined) return null
  return parser(value)
}

export const withDefault = <T>(parser: (value: unknown) => T, value: unknown, defaultValue: T): T => {
  if (value === null || value === undefined) return defaultValue
  return parser(value)
}

export const parseString = (value: unknown): string => {
  if (typeof value === 'string') return value
  throw new Error('String parsing failed')
}

export const parseDate = (value: unknown): Date => {
  if (value instanceof Date) return value
  throw new Error('Date parsing failed')
}
