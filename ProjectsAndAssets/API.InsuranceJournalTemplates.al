namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.FixedAssets.Insurance;

page 91148 "ocpfInsuranceJournalTemplates"
{
    PageType = API;
    Caption = 'Insurance Journal Templates — the templates behind insurance journals.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfInsuranceJournalTemplate';
    EntitySetName = 'ocpfInsuranceJournalTemplates';
    SourceTable = "Insurance Journal Template";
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
                    ToolTip = 'Specifies the name of the journal template you are creating.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the journal template that you are creating.';
                    ApplicationArea = All;
                }
                field(testReportId; Rec."Test Report ID")
                {
                    Caption = 'Test Report ID';
                    ToolTip = 'Specifies the report that will be printed if you choose to print a test report from a journal batch.';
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
                    ToolTip = 'Specifies the posting report that is printed when you click Post and Print from a journal batch.';
                    ApplicationArea = All;
                }
                field(forcePostingReport; Rec."Force Posting Report")
                {
                    Caption = 'Force Posting Report';
                    ToolTip = 'Specifies whether a report is printed automatically when you post.';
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
                    ToolTip = 'Specifies the name of the report specified in the Test Report ID field.';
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
                    ToolTip = 'Specifies the name of the report specified in the Posting Report ID field.';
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
