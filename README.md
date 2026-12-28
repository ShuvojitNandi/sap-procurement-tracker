# SAP Procurement and Inventory Tracker

Track suppliers, stock levels and purchase orders. Built with SAP CAP (Node.js), CDS, OData V4 and SAP Fiori Elements.

## Features
- Data model for suppliers, materials and purchase orders
- Validation of quantity and price, with automatic order totals
- "Receive" action that closes an order and updates stock
- Low-stock flag on materials
- Fiori Elements list and detail screens with draft editing

## Run it
    npm install
    npm run watch
Then open http://localhost:4004/purchaseorders/webapp/index.html

## Test it
    npm test

## Screenshots
![procurement-home-page](screenshots/01_Procurement-home-page.png)
![powerbi-dashboard](screenshots/02_power-bi.png)