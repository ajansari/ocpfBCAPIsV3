namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.CostAccounting.Journal;

page 91159 "ocpfCostJournalBatches"
{
    PageType = API;
    Caption = 'Cost Journal Batches — the batches of each cost journal template.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_coreFinancial';
    APIVersion = 'v3.1';
    EntityName = 'ocpfCostJournalBatch';
    EntitySetName = 'ocpfCostJournalBatches';
    SourceTable = "Cost Journal Batch";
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
                field(journalTemplateName; Rec."Journal Template Name")
                {
                    Caption = 'Journal Template Name';
                    ToolTip = 'Specifies the name of the journal template.';
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                    ToolTip = 'Specifies the name of the cost journal batch.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the cost journal batch.';
                    ApplicationArea = All;
                }
                field(reasonCode; Rec."Reason Code")
                {
                    Caption = 'Reason Code';
                    ToolTip = 'Specifies the reason code, a supplementary source code that enables you to trace the entry.';
                    ApplicationArea = All;
                }
                field(balCostTypeNo; Rec."Bal. Cost Type No.")
                {
                    Caption = 'Bal. Cost Type No.';
                    ToolTip = 'Specifies the number of the type that a balancing entry for the journal line is posted to.';
                    ApplicationArea = All;
                }
                field(balCostCenterCode; Rec."Bal. Cost Center Code")
                {
                    Caption = 'Bal. Cost Center Code';
                    ToolTip = 'Specifies the number of the cost center that a balancing entry for the journal line is posted to.';
                    ApplicationArea = All;
                }
                field(balCostObjectCode; Rec."Bal. Cost Object Code")
                {
                    Caption = 'Bal. Cost Object Code';
                    ToolTip = 'Specifies the number of the cost center that a balancing entry for the journal line is posted to.';
                    ApplicationArea = All;
                }
                field(deleteAfterPosting; Rec."Delete after Posting")
                {
                    Caption = 'Delete after Posting';
                    ToolTip = 'Specifies if the posted journal lines are deleted. If the check box is not selected, you can use the posted journal lines again. After the posting, only the posting date is deleted. You can use the option for monthly recurring cost entries.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
