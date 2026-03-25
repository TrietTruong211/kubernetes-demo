import express from 'express'

const app = express()
app.use(express.json())

app.get('/', (req, res) => {
  res.json({
    message: 'Hello, World!',
    service: 'hello-node',
    pod: process.env.POD_NAME || 'unknown',
    time: new Date().toISOString()
  })
})

app.get('/healthz', (req, res) => res.status(200).send('ok'))
app.get('/readyz', (req, res) => res.status(200).send('ready'))

const PORT = process.env.PORT || 3000
app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`)
})