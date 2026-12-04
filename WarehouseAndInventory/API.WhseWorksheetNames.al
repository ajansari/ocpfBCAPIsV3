namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Worksheet;

page 91101 "ocpfWhseWorksheetNames"
{
    PageType = API;
    Caption = 'Warehouse Worksheet Names — the named worksheets (batches) of each warehouse worksheet template, per location.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWhseWorksheetName';
    EntitySetName = 'ocpfWhseWorksheetNames';
    SourceTable = "Whse. Worksheet Name";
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
                    ToolTip = 'Specifies the worksheet template name for this warehouse worksheet name record.';
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                    ToolTip = 'Specifies the name you enter for the worksheet.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location code of the warehouse the worksheet should be used for.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description for the worksheet.';
                    ApplicationArea = All;
                }
                field(templateType; Rec."Template Type")
                {
                    Caption = 'Template Type';
                    ToolTip = 'Specifies the template type for this warehouse worksheet name record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
