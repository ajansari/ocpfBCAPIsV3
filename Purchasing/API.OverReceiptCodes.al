namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Purchases.Document;

page 90929 "ocpfOverReceiptCodes"
{
    PageType = API;
    Caption = 'Over-Receipt Codes — how much more than ordered may be received on a purchase line (tolerance %), and whether over-receipts need approval.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_purchasing';
    APIVersion = 'v3.1';
    EntityName = 'ocpfOverReceiptCode';
    EntitySetName = 'ocpfOverReceiptCodes';
    SourceTable = "Over-Receipt Code";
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
                    ToolTip = 'Specifies a code for the over-receive policy.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the over-receive policy.';
                    ApplicationArea = All;
                }
                field(default; Rec.Default)
                {
                    Caption = 'Default';
                    ToolTip = 'Specifies if the over-receipt code will be used by default.';
                    ApplicationArea = All;
                }
                field(overReceiptTolerancePct; Rec."Over-Receipt Tolerance %")
                {
                    Caption = 'Over-Receipt Tolerance %';
                    ToolTip = 'Specifies the percentage by which the ordered quantity is allowed to be exceeded.';
                    ApplicationArea = All;
                }
                field(requiredApproval; Rec."Required Approval")
                {
                    Caption = 'Approval Required';
                    ToolTip = 'Specifies if over-receiving items with this over-receipt-code code must first be approved.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
