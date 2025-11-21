export class Unauthorized extends Error {
  constructor(message: string = 'Unauthorized') {
    super(message)
  }
}
