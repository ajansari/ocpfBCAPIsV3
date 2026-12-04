namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Projects.Resources.Ledger;

page 90865 "ocpfResourceRegisters"
{
    PageType = API;
    Caption = 'Resource Registers — one record per resource posting run, with the range of resource ledger entry numbers it created. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfResourceRegister';
    EntitySetName = 'ocpfResourceRegisters';
    SourceTable = "Resource Register";
    ODataKeyFields = SystemId;
    Editable = false;
    DataAccessIntent = ReadOnly;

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
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(fromEntryNo; Rec."From Entry No.")
                {
                    Caption = 'From Entry No.';
                    ToolTip = 'Specifies the first item entry number in the register.';
                    ApplicationArea = All;
                }
                field(toEntryNo; Rec."To Entry No.")
                {
                    Caption = 'To Entry No.';
                    ToolTip = 'Specifies the number of the last entry line that you included before you posted the entries in the journal.';
                    ApplicationArea = All;
                }
                field(creationDate; Rec."Creation Date")
                {
                    Caption = 'Creation Date';
                    ToolTip = 'Specifies the date when you posted the entries in the journal.';
                    ApplicationArea = All;
                }
                field(sourceCode; Rec."Source Code")
                {
                    Caption = 'Source Code';
                    ToolTip = 'Specifies the source code that specifies where the entry was created.';
                    ApplicationArea = All;
                }
                field(userId; Rec."User ID")
                {
                    Caption = 'User ID';
                    ToolTip = 'Specifies the ID of the user who posted the entry, to be used, for example, in the change log.';
                    ApplicationArea = All;
                }
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                    ToolTip = 'Specifies the name of the journal batch, a personalized journal layout, that the entries were posted from.';
                    ApplicationArea = All;
                }
                field(creationTime; Rec."Creation Time")
                {
                    Caption = 'Creation Time';
                    ToolTip = 'Specifies the time when you posted the entries in the journal.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
