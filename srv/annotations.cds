using ProcurementService as service from './service';

annotate service.PurchaseOrders with {
  supplier  @title: 'Supplier'  @Common.Text: supplier.name  @Common.TextArrangement: #TextOnly
            @Common.ValueList: {
              CollectionPath: 'Suppliers',
              Parameters: [
                { $Type: 'Common.ValueListParameterInOut', LocalDataProperty: supplier_ID, ValueListProperty: 'ID' },
                { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'name' }
              ]
            };
  material  @title: 'Material'  @Common.Text: material.name  @Common.TextArrangement: #TextOnly
            @Common.ValueList: {
              CollectionPath: 'Materials',
              Parameters: [
                { $Type: 'Common.ValueListParameterInOut', LocalDataProperty: material_ID, ValueListProperty: 'ID' },
                { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'name' }
              ]
            };
  quantity  @title: 'Quantity';
  unitPrice @title: 'Unit Price';
  total     @title: 'Total';
  status    @title: 'Status';
};

annotate service.PurchaseOrders with @(
  UI.HeaderInfo: { TypeName: 'Purchase Order', TypeNamePlural: 'Purchase Orders' },
  UI.SelectionFields: [ status, supplier_ID, material_ID ],
  UI.LineItem: [
    { Value: supplier_ID },
    { Value: material_ID },
    { Value: quantity },
    { Value: unitPrice },
    { Value: total },
    { Value: status },
    { $Type: 'UI.DataFieldForAction', Action: 'ProcurementService.receive', Label: 'Receive' }
  ],
  UI.FieldGroup #Main: { Data: [
    { Value: supplier_ID },
    { Value: material_ID },
    { Value: quantity },
    { Value: unitPrice },
    { Value: total },
    { Value: status }
  ]},
  UI.Facets: [ { $Type: 'UI.ReferenceFacet', Label: 'Order Details', Target: '@UI.FieldGroup#Main' } ]
);
