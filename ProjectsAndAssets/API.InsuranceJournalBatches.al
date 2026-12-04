namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.FixedAssets.Insurance;

page 91149 "ocpfInsuranceJournalBatches"
{
    PageType = API;
    Caption = 'Insurance Journal Batches — the batches of each insurance journal template.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfInsuranceJournalBatch';
    EntitySetName = 'ocpfInsuranceJournalBatches';
    SourceTable = "Insurance Journal Batch";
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
                    ToolTip = 'Specifies the name of the journal batch you are creating. The name could be, for example, the name or initials of the user.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the journal batch that you are creating.';
                    ApplicationArea = All;
                }
                field(reasonCode; Rec."Reason Code")
                {
                    Caption = 'Reason Code';
                    ToolTip = 'Specifies the reason code, a supplementary source code that enables you to trace the entry.';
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
                    ToolTip = 'Specifies the number series code used to assign document numbers to ledger entries posted from this journal batch.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
