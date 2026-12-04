namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Counting.Tracking;

page 91116 "ocpfInvtOrderTrackingLines"
{
    PageType = API;
    Caption = 'Inventory Order Tracking — the serial, lot and package differences between expected and recorded quantities that BC calculates when a physical inventory order is finished. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfInvtOrderTrackingLine';
    EntitySetName = 'ocpfInvtOrderTrackingLines';
    SourceTable = "Invt. Order Tracking";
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
                field(serialNo; Rec."Serial No.")
                {
                    Caption = 'Serial No.';
                    ToolTip = 'Specifies the serial number.';
                    ApplicationArea = All;
                }
                field(lotNo; Rec."Lot No.")
                {
                    Caption = 'Lot No.';
                    ToolTip = 'Specifies the lot number.';
                    ApplicationArea = All;
                }
                field(packageNo; Rec."Package No.")
                {
                    Caption = 'Package No.';
                    ToolTip = 'Specifies the lot number.';
                    ApplicationArea = All;
                }
                field(expirationDate; Rec."Expiration Date")
                {
                    Caption = 'Expiration Date';
                    ToolTip = 'Specifies the expiration date.';
                    ApplicationArea = All;
                }
                field(qtyRecordedBase; Rec."Qty. Recorded (Base)")
                {
                    Caption = 'Qty. Recorded (Base)';
                    ToolTip = 'Specifies the qty. recorded (base) for this inventory order tracking line record.';
                    ApplicationArea = All;
                }
                field(qtyExpectedBase; Rec."Qty. Expected (Base)")
                {
                    Caption = 'Qty. Expected (Base)';
                    ToolTip = 'Specifies the expected base quantity.';
                    ApplicationArea = All;
                }
                field(qtyToTransfer; Rec."Qty. To Transfer")
                {
                    Caption = 'Qty. To Transfer';
                    ToolTip = 'Specifies the qty. to transfer for this inventory order tracking line record.';
                    ApplicationArea = All;
                }
                field(outstandingQuantity; Rec."Outstanding Quantity")
                {
                    Caption = 'Outstanding Quantity';
                    ToolTip = 'Specifies the outstanding quantity for this inventory order tracking line record.';
                    ApplicationArea = All;
                }
                field(open; Rec.Open)
                {
                    Caption = 'Open';
                    ToolTip = 'Specifies the open for this inventory order tracking line record.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this inventory order tracking line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
