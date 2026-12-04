namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Item.Catalog;

page 91096 "ocpfPurchasingCodes"
{
    PageType = API;
    Caption = 'Purchasing Codes — codes on sales lines and items that mark drop shipments and special orders.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPurchasingCode';
    EntitySetName = 'ocpfPurchasingCodes';
    SourceTable = "Purchasing";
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
                field(code; Rec.Code)
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies a code for a purchasing activity.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the purchasing activity specified by the code.';
                    ApplicationArea = All;
                }
                field(dropShipment; Rec."Drop Shipment")
                {
                    Caption = 'Drop Shipment';
                    ToolTip = 'Specifies if your vendor ships the items directly to your customer.';
                    ApplicationArea = All;
                }
                field(specialOrder; Rec."Special Order")
                {
                    Caption = 'Special Order';
                    ToolTip = 'Specifies that this purchase activity includes arranging for a special order.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
