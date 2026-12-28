namespace procurement;

using { cuid, managed } from '@sap/cds/common';

entity Suppliers : cuid {
  name : String(80) @mandatory;
  city : String(40);
  phone: String(20);
}

entity Materials : cuid {
  name         : String(80) @mandatory;
  stock        : Integer default 0;
  reorderLevel : Integer default 0;
}

entity PurchaseOrders : cuid, managed {
  supplier  : Association to Suppliers @mandatory;
  material  : Association to Materials @mandatory;
  quantity  : Integer @mandatory;
  unitPrice : Decimal(9,2) @mandatory;
  total     : Decimal(11,2) @readonly;
  status    : String(10) default 'OPEN' @readonly;
}
