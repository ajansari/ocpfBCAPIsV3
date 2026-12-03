namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Sales.Customer;

page 91004 "ocpfDisputeStatuses"
{
    PageType = API;
    Caption = 'Dispute Statuses — codes that record why a customer disputes an open entry; the Dispute Status field on customer ledger entries and posted sales invoices refers to them.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_coreFinancial';
    APIVersion = 'v3.1';
    EntityName = 'ocpfDisputeStatus';
    EntitySetName = 'ocpfDisputeStatuses';
    SourceTable = "Dispute Status";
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
                    ToolTip = 'Specifies a dispute status code that you can select.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies an explanation of the dispute status.';
                    ApplicationArea = All;
                }
                field(overwriteOnHold; Rec."Overwrite on hold")
                {
                    Caption = 'Overwrite on hold';
                    ToolTip = 'Specifies if this dispute status should update the on hold value on the corresponding customer ledger entry.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
