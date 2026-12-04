namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Sales.Pricing;

page 91095 "ocpfCustomerDiscountGroups"
{
    PageType = API;
    Caption = 'Customer Discount Groups — groups of customers that share line discounts in price lists.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfCustomerDiscountGroup';
    EntitySetName = 'ocpfCustomerDiscountGroups';
    SourceTable = "Customer Discount Group";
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
                    ToolTip = 'Specifies a code for the customer discount group.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description for the customer discount group.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
