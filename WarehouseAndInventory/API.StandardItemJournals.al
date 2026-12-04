namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Journal;

page 91133 "ocpfStandardItemJournals"
{
    PageType = API;
    Caption = 'Standard Item Journals — saved sets of item journal lines, per item journal template, that can be inserted into an item journal again and again.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfStandardItemJournal';
    EntitySetName = 'ocpfStandardItemJournals';
    SourceTable = "Standard Item Journal";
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
                    ToolTip = 'Specifies the journal template name for this standard item journal record.';
                    ApplicationArea = All;
                    Editable = true;
                }
                field(code; Rec.Code)
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies the code of the record.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the record in the line of the journal.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
