namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Setup;

page 91022 "ocpfWarehouseSetup"
{
    PageType = API;
    Caption = 'Warehouse Setup — company-wide settings for warehouse handling: warehouse document number series, and whether receipts, shipments, put-aways and picks are required. Always returns a single record.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_systemAndSetup';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWarehouseSetup';
    EntitySetName = 'ocpfWarehouseSetup';
    SourceTable = "Warehouse Setup";
    ODataKeyFields = SystemId;
    DelayedInsert = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(systemId; Rec.SystemId)
                {
                    Caption = 'System ID';
                    ToolTip = 'Unique system-assigned identifier for this record. Used as the OData key.';
                    ApplicationArea = All;
                }
                field(primaryKey; Rec."Primary Key")
                {
                    Caption = 'Primary Key';
                    ToolTip = 'Specifies the primary key for this warehouse setup record.';
                    ApplicationArea = All;
                }
                field(whseReceiptNos; Rec."Whse. Receipt Nos.")
                {
                    Caption = 'Whse. Receipt Nos.';
                    ToolTip = 'Specifies the number series code to use when you assign numbers to warehouse receipt journals.';
                    ApplicationArea = All;
                }
                field(whsePutAwayNos; Rec."Whse. Put-away Nos.")
                {
                    Caption = 'Whse. Put-away Nos.';
                    ToolTip = 'Specifies the number series code you want used when you assign numbers to warehouse put-away documents.';
                    ApplicationArea = All;
                }
                field(whsePickNos; Rec."Whse. Pick Nos.")
                {
                    Caption = 'Whse. Pick Nos.';
                    ToolTip = 'Specifies the number series code you want used when you assign numbers to warehouse pick documents.';
                    ApplicationArea = All;
                }
                field(whseShipNos; Rec."Whse. Ship Nos.")
                {
                    Caption = 'Whse. Ship Nos.';
                    ToolTip = 'Specifies the number series code you want used when you assign numbers to warehouse shipment journals.';
                    ApplicationArea = All;
                }
                field(registeredWhsePickNos; Rec."Registered Whse. Pick Nos.")
                {
                    Caption = 'Registered Whse. Pick Nos.';
                    ToolTip = 'Specifies the number series code you want to be used to assign numbers to registered pick documents.';
                    ApplicationArea = All;
                }
                field(registeredWhsePutAwayNos; Rec."Registered Whse. Put-away Nos.")
                {
                    Caption = 'Registered Whse. Put-away Nos.';
                    ToolTip = 'Specifies the number series code used when numbers are assigned to registered put-away documents.';
                    ApplicationArea = All;
                }
                field(requireReceive; Rec."Require Receive")
                {
                    Caption = 'Require Receive';
                    ToolTip = 'Specifies whether you require users to use the receive activity.';
                    ApplicationArea = All;
                }
                field(requirePutAway; Rec."Require Put-away")
                {
                    Caption = 'Require Put-away';
                    ToolTip = 'Specifies whether you require users to use the put-away activity.';
                    ApplicationArea = All;
                }
                field(requirePick; Rec."Require Pick")
                {
                    Caption = 'Require Pick';
                    ToolTip = 'Specifies whether you require users to use the pick activity.';
                    ApplicationArea = All;
                }
                field(requireShipment; Rec."Require Shipment")
                {
                    Caption = 'Require Shipment';
                    ToolTip = 'Specifies if warehouse shipments are required in warehouse work flows.';
                    ApplicationArea = All;
                }
                field(receiptPostingPolicy; Rec."Receipt Posting Policy")
                {
                    Caption = 'Receipt Posting Policy';
                    ToolTip = 'Specifies what should happen if errors occur when warehouse receipts are posted.';
                    ApplicationArea = All;
                }
                field(shipmentPostingPolicy; Rec."Shipment Posting Policy")
                {
                    Caption = 'Shipment Posting Policy';
                    ToolTip = 'Specifies what should happen if errors occur when warehouse shipments are posted per source document.';
                    ApplicationArea = All;
                }
                field(lastWhsePostingRefSeq; Rec."Last Whse. Posting Ref. Seq.")
                {
                    Caption = 'Last Whse. Posting Ref. Seq.';
                    ToolTip = 'Specifies the last whse. posting ref. seq. for this warehouse setup record.';
                    ApplicationArea = All;
                }
                field(copyItemDescrToEntries; Rec."Copy Item Descr. to Entries")
                {
                    Caption = 'Copy Item Descr. to Entries';
                    ToolTip = 'Specifies if you want the description on item cards to be copied to warehouse entries during registering.';
                    ApplicationArea = All;
                }
                field(postedWhseReceiptNos; Rec."Posted Whse. Receipt Nos.")
                {
                    Caption = 'Posted Whse. Receipt Nos.';
                    ToolTip = 'Specifies the number series code used to assign numbers to posted warehouse receipts.';
                    ApplicationArea = All;
                }
                field(postedWhseShipmentNos; Rec."Posted Whse. Shipment Nos.")
                {
                    Caption = 'Posted Whse. Shipment Nos.';
                    ToolTip = 'Specifies the number series code used to assign numbers to posted warehouse shipments.';
                    ApplicationArea = All;
                }
                field(whseInternalPutAwayNos; Rec."Whse. Internal Put-away Nos.")
                {
                    Caption = 'Whse. Internal Put-away Nos.';
                    ToolTip = 'Specifies the number series code used to assign numbers to internal put-always.';
                    ApplicationArea = All;
                }
                field(whseInternalPickNos; Rec."Whse. Internal Pick Nos.")
                {
                    Caption = 'Whse. Internal Pick Nos.';
                    ToolTip = 'Specifies the number series code used to assign numbers to internal picks.';
                    ApplicationArea = All;
                }
                field(whseMovementNos; Rec."Whse. Movement Nos.")
                {
                    Caption = 'Whse. Movement Nos.';
                    ToolTip = 'Specifies the number series code used to assign numbers to warehouse movements.';
                    ApplicationArea = All;
                }
                field(registeredWhseMovementNos; Rec."Registered Whse. Movement Nos.")
                {
                    Caption = 'Registered Whse. Movement Nos.';
                    ToolTip = 'Specifies the number series code used to assign numbers to registered warehouse movements.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
