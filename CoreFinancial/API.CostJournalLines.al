namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.CostAccounting.Journal;

page 91160 "ocpfCostJournalLines"
{
    PageType = API;
    Caption = 'Cost Journal Lines — cost accounting entries (cost type, cost center or object, amount) waiting to be posted.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_coreFinancial';
    APIVersion = 'v3.1';
    EntityName = 'ocpfCostJournalLine';
    EntitySetName = 'ocpfCostJournalLines';
    SourceTable = "Cost Journal Line";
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
                    ToolTip = 'Specifies the journal template name for this cost journal line record.';
                    ApplicationArea = All;
                }
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                    ToolTip = 'Specifies the journal batch name for this cost journal line record.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this cost journal line record.';
                    ApplicationArea = All;
                }
                field(costTypeNo; Rec."Cost Type No.")
                {
                    Caption = 'Cost Type No.';
                    ToolTip = 'Specifies the subtype of the cost center. This is an information field and is not used for any other purposes. Choose the field to select the cost subtype.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the entry''s posting date.';
                    ApplicationArea = All;
                }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ToolTip = 'Specifies the number of the related document.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the cost journal entry.';
                    ApplicationArea = All;
                }
                field(balCostTypeNo; Rec."Bal. Cost Type No.")
                {
                    Caption = 'Bal. Cost Type No.';
                    ToolTip = 'Specifies the number of the type that a balancing entry for the journal line is posted to.';
                    ApplicationArea = All;
                }
                field(amount; Rec.Amount)
                {
                    Caption = 'Amount';
                    ToolTip = 'Specifies the amount of the entry in the cost journal.';
                    ApplicationArea = All;
                }
                field(balance; Rec.Balance)
                {
                    Caption = 'Balance';
                    ToolTip = 'Specifies the balance of the cost type.';
                    ApplicationArea = All;
                }
                field(debitAmount; Rec."Debit Amount")
                {
                    Caption = 'Debit Amount';
                    ToolTip = 'Specifies the total of the ledger entries that represent debits.';
                    ApplicationArea = All;
                }
                field(creditAmount; Rec."Credit Amount")
                {
                    Caption = 'Credit Amount';
                    ToolTip = 'Specifies the total of the ledger entries that represent credits.';
                    ApplicationArea = All;
                }
                field(costCenterCode; Rec."Cost Center Code")
                {
                    Caption = 'Cost Center Code';
                    ToolTip = 'Specifies the cost center code. The code serves as a default value for cost posting that is captured later in the cost journal.';
                    ApplicationArea = All;
                }
                field(costObjectCode; Rec."Cost Object Code")
                {
                    Caption = 'Cost Object Code';
                    ToolTip = 'Specifies the cost object code. The code serves as a default value for cost posting that is captured later in the cost journal.';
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
                field(reasonCode; Rec."Reason Code")
                {
                    Caption = 'Reason Code';
                    ToolTip = 'Specifies the reason code for this cost journal line record.';
                    ApplicationArea = All;
                }
                field(gLEntryNo; Rec."G/L Entry No.")
                {
                    Caption = 'G/L Entry No.';
                    ToolTip = 'Specifies the entry number of the corresponding general ledger entry that is associated with this cost entry. For combined entries, the entry number of the last general ledger entry is saved in the field. This is the entry with the highest entry number.';
                    ApplicationArea = All;
                }
                field(sourceCode; Rec."Source Code")
                {
                    Caption = 'Source Code';
                    ToolTip = 'Specifies the source code that specifies where the entry was created.';
                    ApplicationArea = All;
                }
                field(systemCreatedEntry; Rec."System-Created Entry")
                {
                    Caption = 'System-Created Entry';
                    ToolTip = 'Specifies the system-created entry for this cost journal line record.';
                    ApplicationArea = All;
                }
                field(costEntryNo; Rec."Cost Entry No.")
                {
                    Caption = 'Cost Entry No.';
                    ToolTip = 'Specifies the cost entry no. for this cost journal line record.';
                    ApplicationArea = All;
                }
                field(allocated; Rec.Allocated)
                {
                    Caption = 'Allocated';
                    ToolTip = 'Specifies the allocated for this cost journal line record.';
                    ApplicationArea = All;
                }
                field(allocationDescription; Rec."Allocation Description")
                {
                    Caption = 'Allocation Description';
                    ToolTip = 'Specifies the allocation description for this cost journal line record.';
                    ApplicationArea = All;
                }
                field(allocationId; Rec."Allocation ID")
                {
                    Caption = 'Allocation ID';
                    ToolTip = 'Specifies the allocation id for this cost journal line record.';
                    ApplicationArea = All;
                }
                field(additionalCurrencyAmount; Rec."Additional-Currency Amount")
                {
                    Caption = 'Additional-Currency Amount';
                    ToolTip = 'Specifies the additional-currency amount for this cost journal line record.';
                    ApplicationArea = All;
                }
                field(addCurrencyDebitAmount; Rec."Add.-Currency Debit Amount")
                {
                    Caption = 'Add.-Currency Debit Amount';
                    ToolTip = 'Specifies the add.-currency debit amount for this cost journal line record.';
                    ApplicationArea = All;
                }
                field(addCurrencyCreditAmount; Rec."Add.-Currency Credit Amount")
                {
                    Caption = 'Add.-Currency Credit Amount';
                    ToolTip = 'Specifies the add.-currency credit amount for this cost journal line record.';
                    ApplicationArea = All;
                }
                field(budgetName; Rec."Budget Name")
                {
                    Caption = 'Budget Name';
                    ToolTip = 'Specifies the budget name for this cost journal line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
