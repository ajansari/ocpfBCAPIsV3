namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Setup;

page 91078 "ocpfSpecialEquipment"
{
    PageType = API;
    Caption = 'Special Equipment — the equipment (for example forklifts or ladders) needed to handle items in bins, referenced by items, SKUs and bins.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfSpecialEquipment';
    EntitySetName = 'ocpfSpecialEquipment';
    SourceTable = "Special Equipment";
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
                    ToolTip = 'Specifies the code of the special equipment.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the special equipment.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
