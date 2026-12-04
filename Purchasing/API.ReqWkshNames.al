namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Requisition;

page 91125 "ocpfReqWkshNames"
{
    PageType = API;
    Caption = 'Requisition Worksheet Names — the named worksheets (batches) of each requisition worksheet template.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_purchasing';
    APIVersion = 'v3.1';
    EntityName = 'ocpfReqWkshName';
    EntitySetName = 'ocpfReqWkshNames';
    SourceTable = "Requisition Wksh. Name";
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
                    ToolTip = 'Specifies the worksheet template name for this requisition worksheet name record.';
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                    ToolTip = 'Specifies the name of the requisition worksheet you are creating.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a brief description of the requisition worksheet name you are creating.';
                    ApplicationArea = All;
                }
                field(templateType; Rec."Template Type")
                {
                    Caption = 'Template Type';
                    ToolTip = 'Specifies the template type for this requisition worksheet name record.';
                    ApplicationArea = All;
                }
                field(recurring; Rec.Recurring)
                {
                    Caption = 'Recurring';
                    ToolTip = 'Specifies the recurring for this requisition worksheet name record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
