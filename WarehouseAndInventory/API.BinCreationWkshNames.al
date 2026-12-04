namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Structure;

page 91105 "ocpfBinCreationWkshNames"
{
    PageType = API;
    Caption = 'Bin Creation Worksheet Names — the named worksheets (batches) of each bin creation worksheet template, per location.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfBinCreationWkshName';
    EntitySetName = 'ocpfBinCreationWkshNames';
    SourceTable = "Bin Creation Wksh. Name";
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
                field(worksheetTemplateName; Rec."Worksheet Template Name")
                {
                    Caption = 'Worksheet Template Name';
                    ToolTip = 'Specifies the worksheet template name for this bin creation worksheet name record.';
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                    ToolTip = 'Specifies a name for the worksheet.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location code for which the worksheet should be used.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description for the worksheet.';
                    ApplicationArea = All;
                }
                field(templateType; Rec."Template Type")
                {
                    Caption = 'Template Type';
                    ToolTip = 'Specifies the template type for this bin creation worksheet name record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
