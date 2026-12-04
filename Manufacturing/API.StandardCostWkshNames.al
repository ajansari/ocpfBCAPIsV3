namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Manufacturing.StandardCost;

page 91131 "ocpfStandardCostWkshNames"
{
    PageType = API;
    Caption = 'Standard Cost Worksheet Names — the named standard cost worksheets.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_manufacturing';
    APIVersion = 'v3.1';
    EntityName = 'ocpfStandardCostWkshName';
    EntitySetName = 'ocpfStandardCostWkshNames';
    SourceTable = "Standard Cost Worksheet Name";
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
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                    ToolTip = 'Specifies the name of the worksheet.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the worksheet.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
