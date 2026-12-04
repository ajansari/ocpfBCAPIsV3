namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Requisition;

page 91124 "ocpfReqWkshTemplates"
{
    PageType = API;
    Caption = 'Requisition Worksheet Templates — the templates behind requisition, planning, subcontracting and recurring requisition worksheets, with their type and page.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_purchasing';
    APIVersion = 'v3.1';
    EntityName = 'ocpfReqWkshTemplate';
    EntitySetName = 'ocpfReqWkshTemplates';
    SourceTable = "Req. Wksh. Template";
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
                    ToolTip = 'Specifies the name of the requisition worksheet template you are creating.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the requisition worksheet template you are creating.';
                    ApplicationArea = All;
                }
                field(pageId; Rec."Page ID")
                {
                    Caption = 'Page ID';
                    ToolTip = 'Specifies the number of the page that is used to show the journal or worksheet that uses the template.';
                    ApplicationArea = All;
                }
                field(recurring; Rec.Recurring)
                {
                    Caption = 'Recurring';
                    ToolTip = 'Specifies whether the requisition worksheet template will be a recurring requisition worksheet.';
                    ApplicationArea = All;
                }
                field(pageCaption; Rec."Page Caption")
                {
                    Caption = 'Page Caption';
                    ToolTip = 'Specifies the displayed name of the journal or worksheet that uses the template.';
                    ApplicationArea = All;
                }
                field(incrementBatchName; Rec."Increment Batch Name")
                {
                    Caption = 'Increment Batch Name';
                    ToolTip = 'Specifies if batch names using this template are automatically incremented. Example: The posting following BATCH001 is automatically named BATCH002.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies information about the activity you can plan in the warehouse worksheets that will be defined by this template.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
