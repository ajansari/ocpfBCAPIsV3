namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Activity;

page 91087 "ocpfWhseReasonCodes"
{
    PageType = API;
    Caption = 'Warehouse Reason Codes — reasons recorded on warehouse activity lines, for example why a pick was short.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWhseReasonCode';
    EntitySetName = 'ocpfWhseReasonCodes';
    SourceTable = "Warehouse Reason Code";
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
                    ToolTip = 'Specifies a reason code to attach to the entry.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of what the code stands for.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
