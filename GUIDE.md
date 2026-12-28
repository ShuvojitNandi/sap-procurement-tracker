# Step by step, start to finish

## 1. Install the tools
- Node.js 22.12 or newer (nodejs.org, LTS version)
- Git (git-scm.com)
- VS Code, plus the "SAP CDS Language Support" extension
- A GitHub account

Check in a terminal: `node -v` and `git --version`

## 2. Open the project
Unzip the folder, open it in VS Code, open the terminal (Terminal > New Terminal) and run:

    npm install
    npm test

You should see `pass 1`.

## 3. Run the app
    npm run watch

Open http://localhost:4004/purchaseorders/webapp/index.html
(the screens load SAP's UI library from the internet, so stay online).

Try this:
1. Press Create, pick a supplier and material, enter a quantity and price, then save.
2. Try a quantity of -1 and check that it is refused.
3. Select an open order and press Receive.
4. Open http://localhost:4004/odata/v4/procurement/Materials and check the stock went up.

Sample data reloads each time the server restarts, so your changes reset.

## 4. Understand the code (do not skip this, interviewers will ask)
Read in this order:
1. `db/schema.cds`: the tables and how they link
2. `srv/service.cds`: what is exposed through OData, and the low-stock rule
3. `srv/service.js`: validation and the Receive logic
4. `srv/annotations.cds`: what appears on screen
5. `app/purchaseorders/webapp/manifest.json`: how the Fiori app connects to the service

## 5. Make it your own
Do at least one change yourself. For example, add `phone : String(20);` to Suppliers in
`db/schema.cds`, add a matching column to the Suppliers CSV in `db/data`, and check it at
`/odata/v4/procurement/Suppliers`. A harder one: block edits to received orders.

## 6. Put it on GitHub
On github.com create an empty repository called `sap-procurement-tracker` (no README). Then:

    git init
    git add .
    git commit -m "Procurement and inventory tracker with SAP CAP and Fiori Elements"
    git branch -M main
    git remote add origin https://github.com/YOUR-USERNAME/sap-procurement-tracker.git
    git push -u origin main

Take screenshots of the list and detail screens, save them in a `docs` folder, add them to
README.md, then commit and push again.

## 7. Power BI dashboard (needed for the third resume bullet)
Power BI Desktop runs on Windows. Keep the server running.
1. Get data > OData feed > `http://localhost:4004/odata/v4/procurement/` > Anonymous
2. Select Suppliers, Materials and PurchaseOrders, then Load.
3. In Model view, link PurchaseOrders.supplier_ID to Suppliers.ID and
   PurchaseOrders.material_ID to Materials.ID.
4. Add three visuals: total by supplier, order count by status, and stock against reorder level.
5. Save as `powerbi/procurement.pbix`, add a screenshot to the README, commit and push.

## 8. Add to your resume (only what you have finished)
- Built a procurement and inventory application using SAP CAP and Node.js, modelling suppliers, materials and purchase orders with CDS.
- Developed OData V4 services with input validation, low-stock flags and goods-receipt logic, with an SAP Fiori Elements interface.
- Connected Power BI to the OData service to report on supplier spend, order status and inventory levels.

## If something breaks
- `cds-serve` not found: run `npm install` again inside the project folder.
- Port 4004 already in use: close the other terminal running the server.
- Blank screen: check your internet connection, then press F12 and read the Console errors.
