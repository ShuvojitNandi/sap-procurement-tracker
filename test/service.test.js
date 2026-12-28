const test = require('node:test')
const assert = require('node:assert')
const path = require('node:path')
const { spawn } = require('node:child_process')

const PORT = 4099
const base = `http://localhost:${PORT}/odata/v4/procurement`
const order = 'bbbbbbbb-0000-0000-0000-000000000001'
const bolts = 'aaaaaaaa-0000-0000-0000-000000000001'

const get = async url => (await fetch(base + url)).json()

test('low stock flag and receiving an order', async t => {
  // Start the server with Node itself so this works on Windows, macOS and Linux
  const cli = path.join(path.dirname(require.resolve('@sap/cds/package.json')), 'bin', 'serve.js')
  const server = spawn(process.execPath, [cli, '--port', String(PORT)], { stdio: 'ignore' })
  t.after(() => server.kill())

  for (let i = 0; i < 60; i++) {
    try { await fetch(base); break } catch { await new Promise(r => setTimeout(r, 500)) }
  }

  assert.equal((await get(`/Materials(${bolts})`)).lowStock, true)

  const url = `${base}/PurchaseOrders(ID=${order},IsActiveEntity=true)/ProcurementService.receive`
  const post = () => fetch(url, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: '{}' })

  assert.equal((await post()).status, 204)
  assert.equal((await get(`/Materials(${bolts})`)).stock, 62)
  assert.equal((await post()).status, 409)
})