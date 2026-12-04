namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Activity;

page 91080 "ocpfPutAwayTemplates"
{
    PageType = API;
    Caption = 'Put-away Templates — named sets of rules that direct where put-aways place items, assigned to items, SKUs and locations.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPutAwayTemplate';
    EntitySetName = 'ocpfPutAwayTemplates';
    SourceTable = "Put-away Template Header";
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
                    ToolTip = 'Specifies the code of the put-away template header.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the put-away template header.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
