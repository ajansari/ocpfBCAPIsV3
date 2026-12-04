namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Transfer;

page 91082 "ocpfTransferRoutes"
{
    PageType = API;
    Caption = 'Transfer Routes — the in-transit location, shipping agent and service to use by default for transfers between two locations.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfTransferRoute';
    EntitySetName = 'ocpfTransferRoutes';
    SourceTable = "Transfer Route";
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
                field(transferFromCode; Rec."Transfer-from Code")
                {
                    Caption = 'Transfer-from Code';
                    ToolTip = 'Specifies the transfer-from code for this transfer route record.';
                    ApplicationArea = All;
                }
                field(transferToCode; Rec."Transfer-to Code")
                {
                    Caption = 'Transfer-to Code';
                    ToolTip = 'Specifies the transfer-to code for this transfer route record.';
                    ApplicationArea = All;
                }
                field(inTransitCode; Rec."In-Transit Code")
                {
                    Caption = 'In-Transit Code';
                    ToolTip = 'Specifies the in-transit code for the transfer order, such as a shipping agent.';
                    ApplicationArea = All;
                }
                field(shippingAgentCode; Rec."Shipping Agent Code")
                {
                    Caption = 'Shipping Agent Code';
                    ToolTip = 'Specifies the code for the shipping agent who is transporting the items.';
                    ApplicationArea = All;
                }
                field(shippingAgentServiceCode; Rec."Shipping Agent Service Code")
                {
                    Caption = 'Shipping Agent Service Code';
                    ToolTip = 'Specifies the code for the service, such as a one-day delivery, that is offered by the shipping agent.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
