namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Journal;

page 91032 "ocpfItemJournalTemplates"
{
    PageType = API;
    Caption = 'Item Journal Templates — the journal types for item transactions (item, reclassification, physical inventory, revaluation, consumption, output, capacity) with their number series and source codes.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfItemJournalTemplate';
    EntitySetName = 'ocpfItemJournalTemplates';
    SourceTable = "Item Journal Template";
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
                    ToolTip = 'Specifies the name of the item journal you are creating.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a brief description of the item journal template you are creating.';
                    ApplicationArea = All;
                }
                field(testReportId; Rec."Test Report ID")
                {
                    Caption = 'Test Report ID';
                    ToolTip = 'Specifies the test report that is printed when you click Actions, point to Posting, and then click Test Report.';
                    ApplicationArea = All;
                }
                field(pageId; Rec."Page ID")
                {
                    Caption = 'Page ID';
                    ToolTip = 'Specifies the number of the page that is used to show the journal or worksheet that uses the template.';
                    ApplicationArea = All;
                }
                field(postingReportId; Rec."Posting Report ID")
                {
                    Caption = 'Posting Report ID';
                    ToolTip = 'Specifies the posting report that is printed when you click Post and Print.';
                    ApplicationArea = All;
                }
                field(forcePostingReport; Rec."Force Posting Report")
                {
                    Caption = 'Force Posting Report';
                    ToolTip = 'Specifies whether a report is printed automatically when you post.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the type of transaction that will be used with this item journal template.';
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
                field(recurring; Rec.Recurring)
                {
                    Caption = 'Recurring';
                    ToolTip = 'Specifies whether the item journal template will be a recurring journal.';
                    ApplicationArea = All;
                }
                field(testReportCaption; Rec."Test Report Caption")
                {
                    Caption = 'Test Report Caption';
                    ToolTip = 'Specifies the name of the test report that is printed when you print the item journal.';
                    ApplicationArea = All;
                }
                field(pageCaption; Rec."Page Caption")
                {
                    Caption = 'Page Caption';
                    ToolTip = 'Specifies the displayed name of the journal or worksheet that uses the template.';
                    ApplicationArea = All;
                }
                field(postingReportCaption; Rec."Posting Report Caption")
                {
                    Caption = 'Posting Report Caption';
                    ToolTip = 'Specifies the name of the report that is printed when you print the item journal.';
                    ApplicationArea = All;
                }
                field(noSeries; Rec."No. Series")
                {
                    Caption = 'No. Series';
                    ToolTip = 'Specifies the number series from which entry or record numbers are assigned to new entries or records.';
                    ApplicationArea = All;
                }
                field(postingNoSeries; Rec."Posting No. Series")
                {
                    Caption = 'Posting No. Series';
                    ToolTip = 'Specifies the number series code used to assign document numbers to ledger entries that are posted from journals using this template.';
                    ApplicationArea = All;
                }
                field(whseRegisterReportId; Rec."Whse. Register Report ID")
                {
                    Caption = 'Whse. Register Report ID';
                    ToolTip = 'Specifies the ID assigned to the Whse. Register Report.';
                    ApplicationArea = All;
                }
                field(whseRegisterReportCaption; Rec."Whse. Register Report Caption")
                {
                    Caption = 'Whse. Register Report Caption';
                    ToolTip = 'Specifies the name of the report that is printed when you print the item journal.';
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
