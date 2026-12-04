namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Ledger;

page 91083 "ocpfWarehouseRegisters"
{
    PageType = API;
    Caption = 'Warehouse Registers — one record per warehouse registering run, with the range of warehouse entry numbers it created. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWarehouseRegister';
    EntitySetName = 'ocpfWarehouseRegisters';
    SourceTable = "Warehouse Register";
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
                    Caption = 'First Entry No.';
                    ToolTip = 'Specifies the first item entry number in the register.';
                    ApplicationArea = All;
                }
                field(toEntryNo; Rec."To Entry No.")
                {
                    Caption = 'Last Entry No.';
                    ToolTip = 'Specifies the last warehouse entry number in the register.';
                    ApplicationArea = All;
                }
                field(creationDate; Rec."Creation Date")
                {
                    Caption = 'Creation Date';
                    ToolTip = 'Specifies the date on which the entries in the register were posted.';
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
                    ToolTip = 'Specifies the time on which the entries in the register were posted.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
