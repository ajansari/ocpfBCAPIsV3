namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Transfer;

page 91025 "ocpfTransferOrderLines"
{
    PageType = API;
    Caption = 'Transfer Order Lines — the items and quantities to ship and receive on each transfer order.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfTransferOrderLine';
    EntitySetName = 'ocpfTransferOrderLines';
    SourceTable = "Transfer Line";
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
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ToolTip = 'Specifies the document number that is associated with the line or entry.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the number of the item that is transferred.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity of the item that will be processed as the document stipulates.';
                    ApplicationArea = All;
                }
                field(unitOfMeasure; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                    ToolTip = 'Specifies the name of the item or resource''s unit of measure, such as piece or hour.';
                    ApplicationArea = All;
                }
                field(qtyToShip; Rec."Qty. to Ship")
                {
                    Caption = 'Qty. to Ship';
                    ToolTip = 'Specifies the quantity of items that remain to be shipped.';
                    ApplicationArea = All;
                }
                field(qtyToReceive; Rec."Qty. to Receive")
                {
                    Caption = 'Qty. to Receive';
                    ToolTip = 'Specifies the quantity of items that remains to be received.';
                    ApplicationArea = All;
                }
                field(quantityShipped; Rec."Quantity Shipped")
                {
                    Caption = 'Quantity Shipped';
                    ToolTip = 'Specifies how many units of the item on the line have been posted as shipped.';
                    ApplicationArea = All;
                }
                field(quantityReceived; Rec."Quantity Received")
                {
                    Caption = 'Quantity Received';
                    ToolTip = 'Specifies how many units of the item on the line have been posted as received.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the status for this transfer order line record.';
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
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the item.';
                    ApplicationArea = All;
                }
                field(genProdPostingGroup; Rec."Gen. Prod. Posting Group")
                {
                    Caption = 'Gen. Prod. Posting Group';
                    ToolTip = 'Specifies the gen. prod. posting group for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(inventoryPostingGroup; Rec."Inventory Posting Group")
                {
                    Caption = 'Inventory Posting Group';
                    ToolTip = 'Specifies the inventory posting group for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                    ToolTip = 'Specifies the quantity on the line expressed in base units of measure.';
                    ApplicationArea = All;
                }
                field(outstandingQtyBase; Rec."Outstanding Qty. (Base)")
                {
                    Caption = 'Outstanding Qty. (Base)';
                    ToolTip = 'Specifies the outstanding qty. (base) for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(qtyToShipBase; Rec."Qty. to Ship (Base)")
                {
                    Caption = 'Qty. to Ship (Base)';
                    ToolTip = 'Specifies the qty. to ship (base) for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(qtyShippedBase; Rec."Qty. Shipped (Base)")
                {
                    Caption = 'Qty. Shipped (Base)';
                    ToolTip = 'Specifies the qty. shipped (base) for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(qtyToReceiveBase; Rec."Qty. to Receive (Base)")
                {
                    Caption = 'Qty. to Receive (Base)';
                    ToolTip = 'Specifies the qty. to receive (base) for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(qtyReceivedBase; Rec."Qty. Received (Base)")
                {
                    Caption = 'Qty. Received (Base)';
                    ToolTip = 'Specifies the qty. received (base) for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                    ToolTip = 'Specifies the qty. per unit of measure for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                    ApplicationArea = All;
                }
                field(outstandingQuantity; Rec."Outstanding Quantity")
                {
                    Caption = 'Outstanding Quantity';
                    ToolTip = 'Specifies the quantity of the items that remains to be shipped.';
                    ApplicationArea = All;
                }
                field(grossWeight; Rec."Gross Weight")
                {
                    Caption = 'Gross Weight';
                    ToolTip = 'Specifies the gross weight for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(netWeight; Rec."Net Weight")
                {
                    Caption = 'Net Weight';
                    ToolTip = 'Specifies the net weight for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(unitVolume; Rec."Unit Volume")
                {
                    Caption = 'Unit Volume';
                    ToolTip = 'Specifies the unit volume for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecision; Rec."Qty. Rounding Precision")
                {
                    Caption = 'Qty. Rounding Precision';
                    ToolTip = 'Specifies the qty. rounding precision for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecisionBase; Rec."Qty. Rounding Precision (Base)")
                {
                    Caption = 'Qty. Rounding Precision (Base)';
                    ToolTip = 'Specifies the qty. rounding precision (base) for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = All;
                }
                field(unitsPerParcel; Rec."Units per Parcel")
                {
                    Caption = 'Units per Parcel';
                    ToolTip = 'Specifies the units per parcel for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                    ToolTip = 'Specifies information in addition to the description of the item being transferred.';
                    ApplicationArea = All;
                }
                field(inTransitCode; Rec."In-Transit Code")
                {
                    Caption = 'In-Transit Code';
                    ToolTip = 'Specifies the in-transit code for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(qtyInTransit; Rec."Qty. in Transit")
                {
                    Caption = 'Qty. in Transit';
                    ToolTip = 'Specifies the quantity of the item that is in transit.';
                    ApplicationArea = All;
                }
                field(qtyInTransitBase; Rec."Qty. in Transit (Base)")
                {
                    Caption = 'Qty. in Transit (Base)';
                    ToolTip = 'Specifies the qty. in transit (base) for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(transferFromCode; Rec."Transfer-from Code")
                {
                    Caption = 'Transfer-from Code';
                    ToolTip = 'Specifies the code of the location that items are transferred from.';
                    ApplicationArea = All;
                }
                field(transferToCode; Rec."Transfer-to Code")
                {
                    Caption = 'Transfer-to Code';
                    ToolTip = 'Specifies the code of the location that the items are transferred to.';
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
                    ToolTip = 'Specifies the date that you expect the transfer-to location to receive the items on this line.';
                    ApplicationArea = All;
                }
                field(derivedFromLineNo; Rec."Derived From Line No.")
                {
                    Caption = 'Derived From Line No.';
                    ToolTip = 'Specifies the derived from line no. for this transfer order line record.';
                    ApplicationArea = All;
                    Editable = false;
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
                field(applToItemEntry; Rec."Appl.-to Item Entry")
                {
                    Caption = 'Appl.-to Item Entry';
                    ToolTip = 'Specifies the number of the item ledger entry that the document or journal line is applied to.';
                    ApplicationArea = All;
                }
                field(reservedQuantityInbnd; Rec."Reserved Quantity Inbnd.")
                {
                    Caption = 'Reserved Quantity Inbnd.';
                    ToolTip = 'Specifies the quantity of the item reserved at the transfer-to location.';
                    ApplicationArea = All;
                }
                field(reservedQuantityOutbnd; Rec."Reserved Quantity Outbnd.")
                {
                    Caption = 'Reserved Quantity Outbnd.';
                    ToolTip = 'Specifies the quantity of the item reserved at the transfer-from location.';
                    ApplicationArea = All;
                }
                field(reservedQtyInbndBase; Rec."Reserved Qty. Inbnd. (Base)")
                {
                    Caption = 'Reserved Qty. Inbnd. (Base)';
                    ToolTip = 'Specifies the quantity of the item reserved at the transfer-to location, expressed in base units of measure.';
                    ApplicationArea = All;
                }
                field(reservedQtyOutbndBase; Rec."Reserved Qty. Outbnd. (Base)")
                {
                    Caption = 'Reserved Qty. Outbnd. (Base)';
                    ToolTip = 'Specifies the quantity of the item reserved at the transfer-from location, expressed in the base unit of measure.';
                    ApplicationArea = All;
                }
                field(shippingTime; Rec."Shipping Time")
                {
                    Caption = 'Shipping Time';
                    ToolTip = 'Specifies how long it takes from when the items are shipped from the warehouse to when they are delivered.';
                    ApplicationArea = All;
                }
                field(reservedQuantityShipped; Rec."Reserved Quantity Shipped")
                {
                    Caption = 'Reserved Quantity Shipped';
                    ToolTip = 'Specifies how many units on the shipped transfer order are reserved.';
                    ApplicationArea = All;
                }
                field(reservedQtyShippedBase; Rec."Reserved Qty. Shipped (Base)")
                {
                    Caption = 'Reserved Qty. Shipped (Base)';
                    ToolTip = 'Specifies the reserved qty. shipped (base) for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(directTransfer; Rec."Direct Transfer")
                {
                    Caption = 'Direct Transfer';
                    ToolTip = 'Specifies the direct transfer for this transfer order line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
                    ToolTip = 'Specifies the dimension set id for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(itemCategoryCode; Rec."Item Category Code")
                {
                    Caption = 'Item Category Code';
                    ToolTip = 'Specifies the item category code for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(whseInbndOtsdgQtyBase; Rec."Whse. Inbnd. Otsdg. Qty (Base)")
                {
                    Caption = 'Whse. Inbnd. Otsdg. Qty (Base)';
                    ToolTip = 'Specifies the whse. inbnd. otsdg. qty (base) for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(whseOutbndOtsdgQtyBase; Rec."Whse Outbnd. Otsdg. Qty (Base)")
                {
                    Caption = 'Whse Outbnd. Otsdg. Qty (Base)';
                    ToolTip = 'Specifies the whse outbnd. otsdg. qty (base) for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(completelyShipped; Rec."Completely Shipped")
                {
                    Caption = 'Completely Shipped';
                    ToolTip = 'Specifies the completely shipped for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(completelyReceived; Rec."Completely Received")
                {
                    Caption = 'Completely Received';
                    ToolTip = 'Specifies the completely received for this transfer order line record.';
                    ApplicationArea = All;
                }
                field(outboundWhseHandlingTime; Rec."Outbound Whse. Handling Time")
                {
                    Caption = 'Outbound Whse. Handling Time';
                    ToolTip = 'Specifies a date formula for the time it takes to get items ready to ship from this location. The time element is used in the calculation of the delivery date as follows: Shipment Date + Outbound Warehouse Handling Time = Planned Shipment Date + Shipping Time = Planned Delivery Date.';
                    ApplicationArea = All;
                }
                field(inboundWhseHandlingTime; Rec."Inbound Whse. Handling Time")
                {
                    Caption = 'Inbound Whse. Handling Time';
                    ToolTip = 'Specifies the time it takes to make items part of available inventory, after the items have been posted as received.';
                    ApplicationArea = All;
                }
                field(transferFromBinCode; Rec."Transfer-from Bin Code")
                {
                    Caption = 'Transfer-from Bin Code';
                    ToolTip = 'Specifies the code for the bin that the items are transferred from.';
                    ApplicationArea = All;
                }
                field(transferToBinCode; Rec."Transfer-To Bin Code")
                {
                    Caption = 'Transfer-To Bin Code';
                    ToolTip = 'Specifies the code for the bin that the items are transferred to.';
                    ApplicationArea = All;
                }
                field(planningFlexibility; Rec."Planning Flexibility")
                {
                    Caption = 'Planning Flexibility';
                    ToolTip = 'Specifies whether the supply represented by this line is considered by the planning system when calculating action messages.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
