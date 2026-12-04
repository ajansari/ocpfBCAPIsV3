namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Counting.Tracking;

page 91115 "ocpfExpInvtOrderTrackingLines"
{
    PageType = API;
    Caption = 'Expected Inventory Order Tracking — the serial, lot and package numbers (and quantities) BC expects to find for each physical inventory order line, calculated when the lines are calculated. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfExpInvtOrderTrackingLine';
    EntitySetName = 'ocpfExpInvtOrderTrackingLines';
    SourceTable = "Exp. Invt. Order Tracking";
    ODataKeyFields = SystemId;
    Editable = false;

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
                field(orderNo; Rec."Order No")
                {
                    Caption = 'Order No';
                    ToolTip = 'Specifies the number of the Inventory Order.';
                    ApplicationArea = All;
                }
                field(orderLineNo; Rec."Order Line No.")
                {
                    Caption = 'Order Line No.';
                    ToolTip = 'Specifies the line number of the Inventory Order Line.';
                    ApplicationArea = All;
                }
                field(serialNo; Rec."Serial No.")
                {
                    Caption = 'Serial No.';
                    ToolTip = 'Specifies the expected Serial No.';
                    ApplicationArea = All;
                }
                field(lotNo; Rec."Lot No.")
                {
                    Caption = 'Lot No.';
                    ToolTip = 'Specifies the expected Lot No.';
                    ApplicationArea = All;
                }
                field(packageNo; Rec."Package No.")
                {
                    Caption = 'Package No.';
                    ToolTip = 'Specifies the expected Package No.';
                    ApplicationArea = All;
                }
                field(expirationDate; Rec."Expiration Date")
                {
                    Caption = 'Expiration Date';
                    ToolTip = 'Specifies the expected Expiration Date';
                    ApplicationArea = All;
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                    ToolTip = 'Specifies the expected quantity of Serial No., Lot No. and Package No. that relates to the Base Unit of Measure Code, in the Inventory Order Line.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
