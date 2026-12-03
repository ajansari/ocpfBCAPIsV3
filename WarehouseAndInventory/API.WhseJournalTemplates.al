namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Journal;

page 91036 "ocpfWhseJournalTemplates"
{
    PageType = API;
    Caption = 'Warehouse Journal Templates — the journal types for directed put-away and pick locations (item, reclassification, physical inventory).';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWhseJournalTemplate';
    EntitySetName = 'ocpfWhseJournalTemplates';
    SourceTable = "Warehouse Journal Template";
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
                    ToolTip = 'Specifies the name of the warehouse journal template.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the warehouse journal template.';
                    ApplicationArea = All;
                }
                field(testReportId; Rec."Test Report ID")
                {
                    Caption = 'Test Report ID';
                    ToolTip = 'Specifies the number of the test report that is printed when you click Registering, Test Report.';
                    ApplicationArea = All;
                }
                field(pageId; Rec."Page ID")
                {
                    Caption = 'Page ID';
                    ToolTip = 'Specifies the number of the page that is used to show the journal or worksheet that uses the template.';
                    ApplicationArea = All;
                }
                field(registeringReportId; Rec."Registering Report ID")
                {
                    Caption = 'Registering Report ID';
                    ToolTip = 'Specifies the number of the registering report that is printed when you click Registering, Register and Print.';
                    ApplicationArea = All;
                }
                field(forceRegisteringReport; Rec."Force Registering Report")
                {
                    Caption = 'Force Registering Report';
                    ToolTip = 'Specifies that a registering report is printed automatically when you register entries from the journal.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the type of transaction the warehouse journal template is being used for.';
                    ApplicationArea = All;
                }
                field(sourceCode; Rec."Source Code")
                {
                    Caption = 'Source Code';
                    ToolTip = 'Specifies the source code that specifies where the entry was created.';
                    ApplicationArea = All;
                }
                field(reasonCode; Rec."Reason Code")
                {
                    Caption = 'Reason Code';
                    ToolTip = 'Specifies the reason code, a supplementary source code that enables you to trace the entry.';
                    ApplicationArea = All;
                }
                field(testReportCaption; Rec."Test Report Caption")
                {
                    Caption = 'Test Report Caption';
                    ToolTip = 'Specifies the name of the test report that is printed when you click Registering, Test Report.';
                    ApplicationArea = All;
                }
                field(pageCaption; Rec."Page Caption")
                {
                    Caption = 'Page Caption';
                    ToolTip = 'Specifies the displayed name of the journal or worksheet that uses the template.';
                    ApplicationArea = All;
                }
                field(registeringReportCaption; Rec."Registering Report Caption")
                {
                    Caption = 'Registering Report Caption';
                    ToolTip = 'Specifies the name of the report that is printed when you click Registering, Register and Print.';
                    ApplicationArea = All;
                }
                field(noSeries; Rec."No. Series")
                {
                    Caption = 'No. Series';
                    ToolTip = 'Specifies the number series from which entry or record numbers are assigned to new entries or records.';
                    ApplicationArea = All;
                }
                field(registeringNoSeries; Rec."Registering No. Series")
                {
                    Caption = 'Registering No. Series';
                    ToolTip = 'Specifies the number series code used to assign document numbers to the warehouse entries that are registered from this journal.';
                    ApplicationArea = All;
                }
                field(incrementBatchName; Rec."Increment Batch Name")
                {
                    Caption = 'Increment Batch Name';
                    ToolTip = 'Specifies if batch names using this template are automatically incremented. Example: The posting following BATCH001 is automatically named BATCH002.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
