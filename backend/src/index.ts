import Fastify from 'fastify'

const server = Fastify({ logger: true })

server.get('/health', async () => {
  return { status: 'ok' }
})

// Placeholder for shows routes
server.get('/api/shows', async () => {
  return { data: [] }
})

const start = async () => {
  try {
    await server.listen({ host: '0.0.0.0', port: Number(process.env.PORT) || 3001 })
  } catch (err) {
    server.log.error(err)
    process.exit(1)
  }
}

start()
