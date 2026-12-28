const cds = require('@sap/cds')
const { SELECT, UPDATE } = cds.ql

module.exports = class ProcurementService extends cds.ApplicationService {
  init() {
    const { PurchaseOrders } = this.entities
    const { Materials } = cds.entities('procurement')

    // Validate and calculate the total before an order is saved
    this.before(['CREATE', 'UPDATE'], PurchaseOrders, req => {
      const { quantity, unitPrice } = req.data
      if (quantity !== undefined && !(quantity > 0))
        req.error(400, 'Quantity must be greater than 0', 'quantity')
      if (unitPrice !== undefined && !(unitPrice > 0))
        req.error(400, 'Unit price must be greater than 0', 'unitPrice')
      if (quantity > 0 && unitPrice > 0)
        req.data.total = Math.round(quantity * unitPrice * 100) / 100
    })

    // Receiving an order closes it and adds the goods to stock
    this.on('receive', PurchaseOrders, async req => {
      const [key] = req.params
      const ID = key.ID ?? key
      const order = await SELECT.one.from(PurchaseOrders, ID)
      if (!order) return req.reject(404, 'Save the order before receiving it')

      const changed = await UPDATE(PurchaseOrders)
        .set({ status: 'RECEIVED' })
        .where({ ID, status: 'OPEN' })
      if (!changed) return req.reject(409, 'This order has already been received')

      await UPDATE(Materials, order.material_ID)
        .with({ stock: { '+=': order.quantity } })
    })

    return super.init()
  }
}
