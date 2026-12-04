namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.CostAccounting.Journal;

page 91158 "ocpfCostJournalTemplates"
{
    PageType = API;
    Caption = 'Cost Journal Templates — the templates behind cost journals.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_coreFinancial';
    APIVersion = 'v3.1';
    EntityName = 'ocpfCostJournalTemplate';
    EntitySetName = 'ocpfCostJournalTemplates';
    SourceTable = "Cost Journal Template";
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
                    ToolTip = 'Specifies the name of the cost journal entry.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the cost journal entry.';
                    ApplicationArea = All;
                }
                field(reasonCode; Rec."Reason Code")
                {
                    Caption = 'Reason Code';
                    ToolTip = 'Specifies the reason code, a supplementary source code that enables you to trace the entry.';
                    ApplicationArea = All;
                }
                field(sourceCode; Rec."Source Code")
                {
                    Caption = 'Source Code';
                    ToolTip = 'Specifies the source code that specifies where the entry was created.';
                    ApplicationArea = All;
                }
                field(postingReportId; Rec."Posting Report ID")
                {
                    Caption = 'Posting Report ID';
                    ToolTip = 'Specifies the posting report that you want associated with this journal.';
                    ApplicationArea = All;
                }
                field(postingReportCaption; Rec."Posting Report Caption")
                {
                    Caption = 'Posting Report Caption';
                    ToolTip = 'Specifies the name of the posting report you selected in the Posting Report ID field.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
