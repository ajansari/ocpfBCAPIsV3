namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Structure;

page 91104 "ocpfBinCreationWkshTemplates"
{
    PageType = API;
    Caption = 'Bin Creation Worksheet Templates — the templates behind bin and bin content creation worksheets.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfBinCreationWkshTemplate';
    EntitySetName = 'ocpfBinCreationWkshTemplates';
    SourceTable = "Bin Creation Wksh. Template";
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
                    ToolTip = 'Specifies the name of the bin creation worksheet template you are creating.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the warehouse worksheet template you are creating.';
                    ApplicationArea = All;
                }
                field(pageId; Rec."Page ID")
                {
                    Caption = 'Page ID';
                    ToolTip = 'Specifies the number of the page that is used to show the journal or worksheet that uses the template.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies which type of bin creation will be used with this warehouse worksheet template.';
                    ApplicationArea = All;
                }
                field(pageCaption; Rec."Page Caption")
                {
                    Caption = 'Page Caption';
                    ToolTip = 'Specifies the displayed name of the journal or worksheet that uses the template.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
