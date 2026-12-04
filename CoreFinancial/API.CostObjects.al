namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.CostAccounting.Account;

page 91157 "ocpfCostObjects"
{
    PageType = API;
    Caption = 'Cost Objects — the products, product groups or services that costs are charged to in cost accounting.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_coreFinancial';
    APIVersion = 'v3.1';
    EntityName = 'ocpfCostObject';
    EntitySetName = 'ocpfCostObjects';
    SourceTable = "Cost Object";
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
                field(code; Rec.Code)
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies the code for the cost object.';
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                    ToolTip = 'Specifies the name of the cost object.';
                    ApplicationArea = All;
                }
                field(costTypeFilter; Rec."Cost Type Filter")
                {
                    Caption = 'Cost Type Filter';
                    ToolTip = 'Specifies the cost type filter for this cost object record.';
                    ApplicationArea = All;
                }
                field(dateFilter; Rec."Date Filter")
                {
                    Caption = 'Date Filter';
                    ToolTip = 'Specifies the date filter for this cost object record.';
                    ApplicationArea = All;
                }
                field(netChange; Rec."Net Change")
                {
                    Caption = 'Net Change';
                    ToolTip = 'Specifies the net change in the account balance during the time period in the Date Filter field.';
                    ApplicationArea = All;
                }
                field(balanceAtDate; Rec."Balance at Date")
                {
                    Caption = 'Balance at Date';
                    ToolTip = 'Specifies the cost type balance on the last date that is included in the Date Filter field. The contents of the field are calculated by using the entries in the Amount field in the Cost Entry table.';
                    ApplicationArea = All;
                }
                field(sortingOrder; Rec."Sorting Order")
                {
                    Caption = 'Sorting Order';
                    ToolTip = 'Specifies the sorting order of the cost objects.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies a description that applies.';
                    ApplicationArea = All;
                }
                field(lineType; Rec."Line Type")
                {
                    Caption = 'Line Type';
                    ToolTip = 'Specifies the purpose of the cost object, such as Cost Object, Heading, or Begin-Total. Newly created cost objects are automatically assigned the Cost Object type, but you can change this.';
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
                    ToolTip = 'Specifies the indentation for this cost object record.';
                    ApplicationArea = All;
                }
                field(totaling; Rec.Totaling)
                {
                    Caption = 'Totaling';
                    ToolTip = 'Specifies an account interval or a list of account numbers. The entries of the account will be totaled to give a total balance. How entries are totaled depends on the value in the Account Type field.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
