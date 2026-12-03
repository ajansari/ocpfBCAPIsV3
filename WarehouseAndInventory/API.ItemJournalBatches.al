namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Journal;

page 91033 "ocpfItemJournalBatches"
{
    PageType = API;
    Caption = 'Item Journal Batches — named batches within an item journal template.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfItemJournalBatch';
    EntitySetName = 'ocpfItemJournalBatches';
    SourceTable = "Item Journal Batch";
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
                    ToolTip = 'Specifies the journal template name for this item journal batch record.';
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
                    ToolTip = 'Specifies a brief description of the item journal batch you are creating.';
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
                    ToolTip = 'Specifies the number series code used to assign document numbers to ledger entries that are posted from this journal batch.';
                    ApplicationArea = All;
                }
                field(templateType; Rec."Template Type")
                {
                    Caption = 'Template Type';
                    ToolTip = 'Specifies the template type for this item journal batch record.';
                    ApplicationArea = All;
                }
                field(recurring; Rec.Recurring)
                {
                    Caption = 'Recurring';
                    ToolTip = 'Specifies the recurring for this item journal batch record.';
                    ApplicationArea = All;
                }
                field(itemTrackingOnLines; Rec."Item Tracking on Lines")
                {
                    Caption = 'Item Tracking on Lines';
                    ToolTip = 'Specifies if item tracking can be selected directly on the item journal lines.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
