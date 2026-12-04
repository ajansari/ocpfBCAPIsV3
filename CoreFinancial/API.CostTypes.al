namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.CostAccounting.Account;

page 91155 "ocpfCostTypes"
{
    PageType = API;
    Caption = 'Cost Types — the chart of cost types in cost accounting, with their G/L account range, totaling and balances.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_coreFinancial';
    APIVersion = 'v3.1';
    EntityName = 'ocpfCostType';
    EntitySetName = 'ocpfCostTypes';
    SourceTable = "Cost Type";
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
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                    ToolTip = 'Specifies the name of the cost type.';
                    ApplicationArea = All;
                }
                field(searchName; Rec."Search Name")
                {
                    Caption = 'Search Name';
                    ToolTip = 'Specifies an alternate name that you can use to search for the record in question when you cannot remember the value in the Name field.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the type of the cost type.';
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
                field(combineEntries; Rec."Combine Entries")
                {
                    Caption = 'Combine Entries';
                    ToolTip = 'Specifies the option to allow for general ledger entries to be posted individually or as a combined posting per day or month.';
                    ApplicationArea = All;
                }
                field(blocked; Rec.Blocked)
                {
                    Caption = 'Blocked';
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example a customer that is declared insolvent or an item that is placed in quarantine.';
                    ApplicationArea = All;
                }
                field(newPage; Rec."New Page")
                {
                    Caption = 'New Page';
                    ToolTip = 'Specifies if you want a new page to start immediately after this cost center when you print the chart of cash flow accounts.';
                    ApplicationArea = All;
                }
                field(blankLine; Rec."Blank Line")
                {
                    Caption = 'Blank Line';
                    ToolTip = 'Specifies whether you want a blank line to appear immediately after this cost center when you print the chart of cost centers. The New Page, Blank Line, and Indentation fields define the layout of the chart of cost centers.';
                    ApplicationArea = All;
                }
                field(indentation; Rec.Indentation)
                {
                    Caption = 'Indentation';
                    ToolTip = 'Specifies the indentation for this cost type record.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies a description that applies to the cost type.';
                    ApplicationArea = All;
                }
                field(costClassification; Rec."Cost Classification")
                {
                    Caption = 'Cost Classification';
                    ToolTip = 'Specifies the cost type by variability.';
                    ApplicationArea = All;
                }
                field(fixedShare; Rec."Fixed Share")
                {
                    Caption = 'Fixed Share';
                    ToolTip = 'Specifies an explanation of the Cost Classification field.';
                    ApplicationArea = All;
                }
                field(modifiedDate; Rec."Modified Date")
                {
                    Caption = 'Modified Date';
                    ToolTip = 'Specifies when the cost object was last modified.';
                    ApplicationArea = All;
                }
                field(modifiedBy; Rec."Modified By")
                {
                    Caption = 'Modified By';
                    ToolTip = 'Specifies the user who last modified the cost object.';
                    ApplicationArea = All;
                }
                field(dateFilter; Rec."Date Filter")
                {
                    Caption = 'Date Filter';
                    ToolTip = 'Specifies the date filter for this cost type record.';
                    ApplicationArea = All;
                }
                field(costCenterFilter; Rec."Cost Center Filter")
                {
                    Caption = 'Cost Center Filter';
                    ToolTip = 'Specifies the cost center filter for this cost type record.';
                    ApplicationArea = All;
                }
                field(costObjectFilter; Rec."Cost Object Filter")
                {
                    Caption = 'Cost Object Filter';
                    ToolTip = 'Specifies the cost object filter for this cost type record.';
                    ApplicationArea = All;
                }
                field(balanceAtDate; Rec."Balance at Date")
                {
                    Caption = 'Balance at Date';
                    ToolTip = 'Specifies the cost type balance on the last date that is included in the Date Filter field. The contents of the field are calculated by using the entries in the Amount field in the Cost Entry table.';
                    ApplicationArea = All;
                }
                field(netChange; Rec."Net Change")
                {
                    Caption = 'Net Change';
                    ToolTip = 'Specifies the net change in the account balance during the time period in the Date Filter field.';
                    ApplicationArea = All;
                }
                field(budgetAmount; Rec."Budget Amount")
                {
                    Caption = 'Budget Amount';
                    ToolTip = 'Specifies either the cost type''s total budget or, if you have specified a filter in the Budget Filter field, a filtered budget. The contents of the field are calculated by using the entries in the Amount field in the Cost Budget Entry table.';
                    ApplicationArea = All;
                }
                field(totaling; Rec.Totaling)
                {
                    Caption = 'Totaling';
                    ToolTip = 'Specifies an account interval or a list of account numbers. The entries of the account will be totaled to give a total balance. How entries are totaled depends on the value in the Account Type field.';
                    ApplicationArea = All;
                }
                field(budgetFilter; Rec."Budget Filter")
                {
                    Caption = 'Budget Filter';
                    ToolTip = 'Specifies the budget filter for this cost type record.';
                    ApplicationArea = All;
                }
                field(balance; Rec.Balance)
                {
                    Caption = 'Balance';
                    ToolTip = 'Specifies the balance of the cost type.';
                    ApplicationArea = All;
                }
                field(budgetAtDate; Rec."Budget at Date")
                {
                    Caption = 'Budget at Date';
                    ToolTip = 'Specifies the budget at date for this cost type record.';
                    ApplicationArea = All;
                }
                field(gLAccountRange; Rec."G/L Account Range")
                {
                    Caption = 'G/L Account Range';
                    ToolTip = 'Specifies a general ledger account range to establish which general ledger account a cost type belongs to.';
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
                field(balanceToAllocate; Rec."Balance to Allocate")
                {
                    Caption = 'Balance to Allocate';
                    ToolTip = 'Specifies the net amount that can still be allocated. The entry in the Allocated field in the Cost Entry table determines whether a cost entry is a part of this field.';
                    ApplicationArea = All;
                }
                field(budgetDebitAmount; Rec."Budget Debit Amount")
                {
                    Caption = 'Budget Debit Amount';
                    ToolTip = 'Specifies the budget debit amount for this cost type record.';
                    ApplicationArea = All;
                }
                field(budgetCreditAmount; Rec."Budget Credit Amount")
                {
                    Caption = 'Budget Credit Amount';
                    ToolTip = 'Specifies the budget credit amount for this cost type record.';
                    ApplicationArea = All;
                }
                field(addCurrencyNetChange; Rec."Add. Currency Net Change")
                {
                    Caption = 'Add. Currency Net Change';
                    ToolTip = 'Specifies the add. currency net change for this cost type record.';
                    ApplicationArea = All;
                }
                field(addCurrencyBalanceAtDate; Rec."Add. Currency Balance at Date")
                {
                    Caption = 'Add. Currency Balance at Date';
                    ToolTip = 'Specifies the add. currency balance at date for this cost type record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
