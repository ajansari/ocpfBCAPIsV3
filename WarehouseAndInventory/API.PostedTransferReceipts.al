namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Transfer;

page 91028 "ocpfPostedTransferReceipts"
{
    PageType = API;
    Caption = 'Posted Transfer Receipts — transfer orders received at the transfer-to location. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPostedTransferReceipt';
    EntitySetName = 'ocpfPostedTransferReceipts';
    SourceTable = "Transfer Receipt Header";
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
                field(transferFromCode; Rec."Transfer-from Code")
                {
                    Caption = 'Transfer-from Code';
                    ToolTip = 'Specifies the code of the location that items are transferred from.';
                    ApplicationArea = All;
                }
                field(transferFromName; Rec."Transfer-from Name")
                {
                    Caption = 'Transfer-from Name';
                    ToolTip = 'Specifies the name of the sender at the location that the items are transferred from.';
                    ApplicationArea = All;
                }
                field(transferFromName2; Rec."Transfer-from Name 2")
                {
                    Caption = 'Transfer-from Name 2';
                    ToolTip = 'Specifies an additional part of the name of the sender at the location that the items are transferred from.';
                    ApplicationArea = All;
                }
                field(transferFromAddress; Rec."Transfer-from Address")
                {
                    Caption = 'Transfer-from Address';
                    ToolTip = 'Specifies the address of the location that the items are transferred from.';
                    ApplicationArea = All;
                }
                field(transferFromAddress2; Rec."Transfer-from Address 2")
                {
                    Caption = 'Transfer-from Address 2';
                    ToolTip = 'Specifies an additional part of the address of the location that items are transferred from..';
                    ApplicationArea = All;
                }
                field(transferFromPostCode; Rec."Transfer-from Post Code")
                {
                    Caption = 'Transfer-from Post Code';
                    ToolTip = 'Specifies the postal code of the location that the items are transferred from.';
                    ApplicationArea = All;
                }
                field(transferFromCity; Rec."Transfer-from City")
                {
                    Caption = 'Transfer-from City';
                    ToolTip = 'Specifies the city of the location that the items are transferred from.';
                    ApplicationArea = All;
                }
                field(transferFromCounty; Rec."Transfer-from County")
                {
                    Caption = 'Transfer-from County';
                    ToolTip = 'Specifies the transfer-from county for this transfer receipt record.';
                    ApplicationArea = All;
                }
                field(trsfFromCountryRegionCode; Rec."Trsf.-from Country/Region Code")
                {
                    Caption = 'Trsf.-from Country/Region Code';
                    ToolTip = 'Specifies the trsf.-from country/region code for this transfer receipt record.';
                    ApplicationArea = All;
                }
                field(transferToCode; Rec."Transfer-to Code")
                {
                    Caption = 'Transfer-to Code';
                    ToolTip = 'Specifies the code of the location that the items are transferred to.';
                    ApplicationArea = All;
                }
                field(transferToName; Rec."Transfer-to Name")
                {
                    Caption = 'Transfer-to Name';
                    ToolTip = 'Specifies the name of the recipient at the location that the items are transferred to.';
                    ApplicationArea = All;
                }
                field(transferToName2; Rec."Transfer-to Name 2")
                {
                    Caption = 'Transfer-to Name 2';
                    ToolTip = 'Specifies an additional part of the name of the recipient at the location that the items are transferred to.';
                    ApplicationArea = All;
                }
                field(transferToAddress; Rec."Transfer-to Address")
                {
                    Caption = 'Transfer-to Address';
                    ToolTip = 'Specifies the address of the location that the items are transferred to.';
                    ApplicationArea = All;
                }
                field(transferToAddress2; Rec."Transfer-to Address 2")
                {
                    Caption = 'Transfer-to Address 2';
                    ToolTip = 'Specifies an additional part of the address of the location that items are transferred to.';
                    ApplicationArea = All;
                }
                field(transferToPostCode; Rec."Transfer-to Post Code")
                {
                    Caption = 'Transfer-to Post Code';
                    ToolTip = 'Specifies the postal code of the location that the items are transferred to.';
                    ApplicationArea = All;
                }
                field(transferToCity; Rec."Transfer-to City")
                {
                    Caption = 'Transfer-to City';
                    ToolTip = 'Specifies the city of the location that items are transferred to.';
                    ApplicationArea = All;
                }
                field(transferToCounty; Rec."Transfer-to County")
                {
                    Caption = 'Transfer-to County';
                    ToolTip = 'Specifies the transfer-to county for this transfer receipt record.';
                    ApplicationArea = All;
                }
                field(trsfToCountryRegionCode; Rec."Trsf.-to Country/Region Code")
                {
                    Caption = 'Trsf.-to Country/Region Code';
                    ToolTip = 'Specifies the trsf.-to country/region code for this transfer receipt record.';
                    ApplicationArea = All;
                }
                field(transferOrderDate; Rec."Transfer Order Date")
                {
                    Caption = 'Transfer Order Date';
                    ToolTip = 'Specifies the date when the transfer order was created.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the posting date for this document.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies the comment for this transfer receipt record.';
                    ApplicationArea = All;
                }
                field(shortcutDimension1Code; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'Shortcut Dimension 1 Code';
                    ToolTip = 'Specifies the code for Shortcut Dimension 1, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                    ApplicationArea = All;
                }
                field(shortcutDimension2Code; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'Shortcut Dimension 2 Code';
                    ToolTip = 'Specifies the code for Shortcut Dimension 2, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                    ApplicationArea = All;
                }
                field(transferOrderNo; Rec."Transfer Order No.")
                {
                    Caption = 'Transfer Order No.';
                    ToolTip = 'Specifies the number of the related transfer order.';
                    ApplicationArea = All;
                }
                field(noSeries; Rec."No. Series")
                {
                    Caption = 'No. Series';
                    ToolTip = 'Specifies the no. series for this transfer receipt record.';
                    ApplicationArea = All;
                }
                field(shipmentDate; Rec."Shipment Date")
                {
                    Caption = 'Shipment Date';
                    ToolTip = 'Specifies when items on the document are shipped or were shipped. A shipment date is usually calculated from a requested delivery date plus lead time.';
                    ApplicationArea = All;
                }
                field(receiptDate; Rec."Receipt Date")
                {
                    Caption = 'Receipt Date';
                    ToolTip = 'Specifies the receipt date of the transfer order.';
                    ApplicationArea = All;
                }
                field(inTransitCode; Rec."In-Transit Code")
                {
                    Caption = 'In-Transit Code';
                    ToolTip = 'Specifies the in-transit code for the transfer order, such as a shipping agent.';
                    ApplicationArea = All;
                }
                field(transferFromContact; Rec."Transfer-from Contact")
                {
                    Caption = 'Transfer-from Contact';
                    ToolTip = 'Specifies the name of the contact person at the location that the items are transferred from.';
                    ApplicationArea = All;
                }
                field(transferToContact; Rec."Transfer-to Contact")
                {
                    Caption = 'Transfer-to Contact';
                    ToolTip = 'Specifies the name of the contact person at the location that items are transferred to.';
                    ApplicationArea = All;
                }
                field(externalDocumentNo; Rec."External Document No.")
                {
                    Caption = 'External Document No.';
                    ToolTip = 'Specifies the external document no. for this transfer receipt record.';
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
                field(shipmentMethodCode; Rec."Shipment Method Code")
                {
                    Caption = 'Shipment Method Code';
                    ToolTip = 'Specifies the delivery conditions of the related shipment, such as free on board (FOB).';
                    ApplicationArea = All;
                }
                field(transactionType; Rec."Transaction Type")
                {
                    Caption = 'Transaction Type';
                    ToolTip = 'Specifies the type of transaction that the document represents, for the purpose of reporting to INTRASTAT.';
                    ApplicationArea = All;
                }
                field(transportMethod; Rec."Transport Method")
                {
                    Caption = 'Transport Method';
                    ToolTip = 'Specifies the transport method, for the purpose of reporting to INTRASTAT.';
                    ApplicationArea = All;
                }
                field(partnerVatId; Rec."Partner VAT ID")
                {
                    Caption = 'Partner VAT ID';
                    ToolTip = 'Specifies the counter party''s VAT number.';
                    ApplicationArea = All;
                }
                field(entryExitPoint; Rec."Entry/Exit Point")
                {
                    Caption = 'Entry/Exit Point';
                    ToolTip = 'Specifies the code of either the port of entry at which the items passed into your country/region, or the port of exit.';
                    ApplicationArea = All;
                }
                field("area"; Rec.Area)
                {
                    Caption = 'Area';
                    ToolTip = 'Specifies the area of the customer or vendor, for the purpose of reporting to INTRASTAT.';
                    ApplicationArea = All;
                }
                field(transactionSpecification; Rec."Transaction Specification")
                {
                    Caption = 'Transaction Specification';
                    ToolTip = 'Specifies a specification of the document''s transaction, for the purpose of reporting to INTRASTAT.';
                    ApplicationArea = All;
                }
                field(directTransfer; Rec."Direct Transfer")
                {
                    Caption = 'Direct Transfer';
                    ToolTip = 'Specifies that the transfer does not use an in-transit location.';
                    ApplicationArea = All;
                }
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
                    ToolTip = 'Specifies the dimension set id for this transfer receipt record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
