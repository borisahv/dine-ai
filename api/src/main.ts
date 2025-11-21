import 'dotenv/config'
import 'reflect-metadata'
import { startHttpServer } from './infrastructure/http/index'
import { initializeDependencies } from './di'

async function main() {
  initializeDependencies()
  await startHttpServer()
}

main()
