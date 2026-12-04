namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Structure;

page 91076 "ocpfBinTypes"
{
    PageType = API;
    Caption = 'Bin Types — the receive, ship, put-away and pick flags that decide which warehouse activities may use a bin.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfBinType';
    EntitySetName = 'ocpfBinTypes';
    SourceTable = "Bin Type";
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
                    ToolTip = 'Specifies a unique code for the bin type.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the bin type.';
                    ApplicationArea = All;
                }
                field(receive; Rec.Receive)
                {
                    Caption = 'Receive';
                    ToolTip = 'Specifies to use the bin for items that have just arrived at the warehouse.';
                    ApplicationArea = All;
                }
                field(ship; Rec.Ship)
                {
                    Caption = 'Ship';
                    ToolTip = 'Specifies to use the bin for items that are about to be shipped out of the warehouse.';
                    ApplicationArea = All;
                }
                field(putAway; Rec."Put Away")
                {
                    Caption = 'Put Away';
                    ToolTip = 'Specifies to use the bin for items that are being put away, such as receipts and internal put-always.';
                    ApplicationArea = All;
                }
                field(pick; Rec.Pick)
                {
                    Caption = 'Pick';
                    ToolTip = 'Specifies to use the bin for items that can be picked for shipment, internal picks, and production.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
