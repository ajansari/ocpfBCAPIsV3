namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Finance.GeneralLedger.Journal;

page 91151 "ocpfStandardGeneralJournals"
{
    PageType = API;
    Caption = 'Standard General Journals — saved sets of general journal lines, per general journal template, that can be inserted into a general journal again and again.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfStandardGeneralJournal';
    EntitySetName = 'ocpfStandardGeneralJournals';
    SourceTable = "Standard General Journal";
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
                    ToolTip = 'Specifies the journal template name for this standard general journal record.';
                    ApplicationArea = All;
                }
                field(code; Rec.Code)
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies a code to identify the standard general journal that you are about to save.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a text that indicates the purpose of the standard general journal.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
