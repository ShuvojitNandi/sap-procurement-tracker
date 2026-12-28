using { procurement as db } from '../db/schema';

service ProcurementService {
  entity Suppliers as projection on db.Suppliers;

  @readonly
  entity Materials as select from db.Materials {
    *,
    case when stock <= reorderLevel then true else false end as lowStock : Boolean
  };

  @odata.draft.enabled
  entity PurchaseOrders as projection on db.PurchaseOrders
    actions {
      action receive();
    };
}
