namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Ledger;

page 90864 "ocpfItemRegisters"
{
    PageType = API;
    Caption = 'Item Registers — one record per item posting run, with the ranges of item ledger, phys. inventory ledger, value and capacity ledger entry numbers it created. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfItemRegister';
    EntitySetName = 'ocpfItemRegisters';
    SourceTable = "Item Register";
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
                    ToolTip = 'Specifies the last item entry number in the register.';
                    ApplicationArea = All;
                }
                field(creationDate; Rec."Creation Date")
                {
                    Caption = 'Creation Date';
                    ToolTip = 'Specifies the date when the entries in the register were posted.';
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
                    ToolTip = 'Specifies the time when the entries in the register were posted.';
                    ApplicationArea = All;
                }
                field(fromPhysInventoryEntryNo; Rec."From Phys. Inventory Entry No.")
                {
                    Caption = 'From Phys. Inventory Entry No.';
                    ToolTip = 'Specifies the first physical inventory ledger entry number in the register.';
                    ApplicationArea = All;
                }
                field(toPhysInventoryEntryNo; Rec."To Phys. Inventory Entry No.")
                {
                    Caption = 'To Phys. Inventory Entry No.';
                    ToolTip = 'Specifies the last physical inventory ledger entry number in the register.';
                    ApplicationArea = All;
                }
                field(fromValueEntryNo; Rec."From Value Entry No.")
                {
                    Caption = 'From Value Entry No.';
                    ToolTip = 'Specifies the first value entry number in the register.';
                    ApplicationArea = All;
                }
                field(toValueEntryNo; Rec."To Value Entry No.")
                {
                    Caption = 'To Value Entry No.';
                    ToolTip = 'Specifies the last value entry number in this register.';
                    ApplicationArea = All;
                }
                field(fromCapacityEntryNo; Rec."From Capacity Entry No.")
                {
                    Caption = 'From Capacity Entry No.';
                    ToolTip = 'Specifies the first capacity entry number in the register.';
                    ApplicationArea = All;
                }
                field(toCapacityEntryNo; Rec."To Capacity Entry No.")
                {
                    Caption = 'To Capacity Entry No.';
                    ToolTip = 'Specifies the last capacity ledger entry number in this register.';
                    ApplicationArea = All;
                }
                field(costAdjustmentRunGuid; Rec."Cost Adjustment Run Guid")
                {
                    Caption = 'Cost Adjustment Run Guid';
                    ToolTip = 'Specifies the cost adjustment run guid for this item register record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
