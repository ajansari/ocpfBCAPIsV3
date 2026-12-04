namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.FixedAssets.Journal;

page 91145 "ocpfFaReclassJournalBatches"
{
    PageType = API;
    Caption = 'Fixed Asset Reclassification Journal Batches — the batches of each fixed asset reclassification journal template.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfFaReclassJournalBatch';
    EntitySetName = 'ocpfFaReclassJournalBatches';
    SourceTable = "FA Reclass. Journal Batch";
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
                    ToolTip = 'Specifies the name of the journal batch you are creating.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the journal batch that you are creating.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
