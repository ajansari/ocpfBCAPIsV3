namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Activity;

page 91049 "ocpfWarehouseActivityLines"
{
    PageType = API;
    Caption = 'Warehouse Activity Lines — the take and place lines of open put-aways, picks and movements. Lines are created by Business Central; the API can update quantities to handle, bins and lot/serial numbers, and delete lines, but not insert them.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWarehouseActivityLine';
    EntitySetName = 'ocpfWarehouseActivityLines';
    SourceTable = "Warehouse Activity Line";
    ODataKeyFields = SystemId;
    DelayedInsert = true;
    InsertAllowed = false;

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
                field(activityType; Rec."Activity Type")
                {
                    Caption = 'Activity Type';
                    ToolTip = 'Specifies the type of warehouse activity for the line.';
                    ApplicationArea = All;
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the number of the warehouse activity line.';
                    ApplicationArea = All;
                }
                field(sourceType; Rec."Source Type")
                {
                    Caption = 'Source Type';
                    ToolTip = 'Specifies the type of source document to which the warehouse activity line relates, such as sales, purchase, and production.';
                    ApplicationArea = All;
                }
                field(sourceSubtype; Rec."Source Subtype")
                {
                    Caption = 'Source Subtype';
                    ToolTip = 'Specifies the source subtype of the document related to the warehouse request.';
                    ApplicationArea = All;
                }
                field(sourceNo; Rec."Source No.")
                {
                    Caption = 'Source No.';
                    ToolTip = 'Specifies the number of the source document that the entry originates from.';
                    ApplicationArea = All;
                }
                field(sourceLineNo; Rec."Source Line No.")
                {
                    Caption = 'Source Line No.';
                    ToolTip = 'Specifies the line number of the source document that the entry originates from.';
                    ApplicationArea = All;
                }
                field(sourceSublineNo; Rec."Source Subline No.")
                {
                    Caption = 'Source Subline No.';
                    ToolTip = 'Specifies the source subline number.';
                    ApplicationArea = All;
                }
                field(sourceDocument; Rec."Source Document")
                {
                    Caption = 'Source Document';
                    ToolTip = 'Specifies the type of document that the line relates to.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the code for the location where the activity occurs.';
                    ApplicationArea = All;
                }
                field(shelfNo; Rec."Shelf No.")
                {
                    Caption = 'Shelf No.';
                    ToolTip = 'Specifies the shelf number of the item for informational use.';
                    ApplicationArea = All;
                }
                field(sortingSequenceNo; Rec."Sorting Sequence No.")
                {
                    Caption = 'Sorting Sequence No.';
                    ToolTip = 'Specifies the sorting sequence no. for this warehouse activity line record.';
                    ApplicationArea = All;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the item number of the item to be handled, such as picked or put away.';
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = All;
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                    ApplicationArea = All;
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                    ToolTip = 'Specifies the quantity per unit of measure of the item on the line.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the item on the line.';
                    ApplicationArea = All;
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                    ToolTip = 'Specifies information in addition to the description.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity of the item to be handled, such as received, put-away, or assigned.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(qtyBase; Rec."Qty. (Base)")
                {
                    Caption = 'Qty. (Base)';
                    ToolTip = 'Specifies the quantity of the item to be handled, in the base unit of measure.';
                    ApplicationArea = All;
                }
                field(qtyOutstanding; Rec."Qty. Outstanding")
                {
                    Caption = 'Qty. Outstanding';
                    ToolTip = 'Specifies the number of items that have not yet been handled for this warehouse activity line.';
                    ApplicationArea = All;
                }
                field(qtyOutstandingBase; Rec."Qty. Outstanding (Base)")
                {
                    Caption = 'Qty. Outstanding (Base)';
                    ToolTip = 'Specifies the number of items, expressed in the base unit of measure, that have not yet been handled for this warehouse activity line.';
                    ApplicationArea = All;
                }
                field(qtyToHandle; Rec."Qty. to Handle")
                {
                    Caption = 'Qty. to Handle';
                    ToolTip = 'Specifies how many units to handle in this warehouse activity.';
                    ApplicationArea = All;
                }
                field(qtyToHandleBase; Rec."Qty. to Handle (Base)")
                {
                    Caption = 'Qty. to Handle (Base)';
                    ToolTip = 'Specifies the quantity of items to be handled in this warehouse activity.';
                    ApplicationArea = All;
                }
                field(qtyHandled; Rec."Qty. Handled")
                {
                    Caption = 'Qty. Handled';
                    ToolTip = 'Specifies the number of items on the line that have been handled in this warehouse activity.';
                    ApplicationArea = All;
                }
                field(qtyHandledBase; Rec."Qty. Handled (Base)")
                {
                    Caption = 'Qty. Handled (Base)';
                    ToolTip = 'Specifies the number of items on the line that have been handled in this warehouse activity.';
                    ApplicationArea = All;
                }
                field(shippingAdvice; Rec."Shipping Advice")
                {
                    Caption = 'Shipping Advice';
                    ToolTip = 'Specifies the shipping advice, informing whether partial deliveries are acceptable, copied from the source document header.';
                    ApplicationArea = All;
                }
                field(dueDate; Rec."Due Date")
                {
                    Caption = 'Due Date';
                    ToolTip = 'Specifies the date when the warehouse activity must be completed.';
                    ApplicationArea = All;
                }
                field(destinationType; Rec."Destination Type")
                {
                    Caption = 'Destination Type';
                    ToolTip = 'Specifies information about the type of destination, such as customer or vendor, associated with the warehouse activity line.';
                    ApplicationArea = All;
                }
                field(destinationNo; Rec."Destination No.")
                {
                    Caption = 'Destination No.';
                    ToolTip = 'Specifies the number or code of the customer, vendor or location related to the activity line.';
                    ApplicationArea = All;
                }
                field(shippingAgentCode; Rec."Shipping Agent Code")
                {
                    Caption = 'Shipping Agent Code';
                    ToolTip = 'Specifies which shipping agent is used to transport the products.';
                    ApplicationArea = All;
                }
                field(shippingAgentServiceCode; Rec."Shipping Agent Service Code")
                {
                    Caption = 'Shipping Agent Service Code';
                    ToolTip = 'Specifies the code that represents the default shipping agent service.';
                    ApplicationArea = All;
                }
                field(shipmentMethodCode; Rec."Shipment Method Code")
                {
                    Caption = 'Shipment Method Code';
                    ToolTip = 'Specifies the delivery conditions of the related shipment.';
                    ApplicationArea = All;
                }
                field(startingDate; Rec."Starting Date")
                {
                    Caption = 'Starting Date';
                    ToolTip = 'Specifies the starting date for this warehouse activity line record.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecision; Rec."Qty. Rounding Precision")
                {
                    Caption = 'Qty. Rounding Precision';
                    ToolTip = 'Specifies the qty. rounding precision for this warehouse activity line record.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecisionBase; Rec."Qty. Rounding Precision (Base)")
                {
                    Caption = 'Qty. Rounding Precision (Base)';
                    ToolTip = 'Specifies the qty. rounding precision (base) for this warehouse activity line record.';
                    ApplicationArea = All;
                }
                field(assembleToOrder; Rec."Assemble to Order")
                {
                    Caption = 'Assemble to Order';
                    ToolTip = 'Specifies that the inventory pick line is for assembly items that are assembled to a sales order before being shipped.';
                    ApplicationArea = All;
                }
                field(atoComponent; Rec."ATO Component")
                {
                    Caption = 'ATO Component';
                    ToolTip = 'Specifies the ato component for this warehouse activity line record.';
                    ApplicationArea = All;
                }
                field(serialNo; Rec."Serial No.")
                {
                    Caption = 'Serial No.';
                    ToolTip = 'Specifies the serial number to handle in the document.';
                    ApplicationArea = All;
                }
                field(lotNo; Rec."Lot No.")
                {
                    Caption = 'Lot No.';
                    ToolTip = 'Specifies the lot number to handle in the document.';
                    ApplicationArea = All;
                }
                field(warrantyDate; Rec."Warranty Date")
                {
                    Caption = 'Warranty Date';
                    ToolTip = 'Specifies the warranty date for this warehouse activity line record.';
                    ApplicationArea = All;
                }
                field(expirationDate; Rec."Expiration Date")
                {
                    Caption = 'Expiration Date';
                    ToolTip = 'Specifies the expiration date of the serial/lot numbers if you are putting items away.';
                    ApplicationArea = All;
                }
                field(serialNoBlocked; Rec."Serial No. Blocked")
                {
                    Caption = 'Serial No. Blocked';
                    ToolTip = 'Specifies the serial number is blocked, on its information card.';
                    ApplicationArea = All;
                }
                field(lotNoBlocked; Rec."Lot No. Blocked")
                {
                    Caption = 'Lot No. Blocked';
                    ToolTip = 'Specifies the lot number is blocked, on its information card.';
                    ApplicationArea = All;
                }
                field(packageNo; Rec."Package No.")
                {
                    Caption = 'Package No.';
                    ToolTip = 'Specifies the package number to handle in the document.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the bin where the items are picked or put away.';
                    ApplicationArea = All;
                }
                field(zoneCode; Rec."Zone Code")
                {
                    Caption = 'Zone Code';
                    ToolTip = 'Specifies the zone code where the bin on this line is located.';
                    ApplicationArea = All;
                }
                field(actionType; Rec."Action Type")
                {
                    Caption = 'Action Type';
                    ToolTip = 'Specifies the action type for the warehouse activity line.';
                    ApplicationArea = All;
                }
                field(whseDocumentType; Rec."Whse. Document Type")
                {
                    Caption = 'Whse. Document Type';
                    ToolTip = 'Specifies the type of warehouse document from which the line originated.';
                    ApplicationArea = All;
                }
                field(whseDocumentNo; Rec."Whse. Document No.")
                {
                    Caption = 'Whse. Document No.';
                    ToolTip = 'Specifies the number of the warehouse document that is the basis for the action on the line.';
                    ApplicationArea = All;
                }
                field(whseDocumentLineNo; Rec."Whse. Document Line No.")
                {
                    Caption = 'Whse. Document Line No.';
                    ToolTip = 'Specifies the number of the line in the warehouse document that is the basis for the action on the line.';
                    ApplicationArea = All;
                }
                field(binRanking; Rec."Bin Ranking")
                {
                    Caption = 'Bin Ranking';
                    ToolTip = 'Specifies the bin ranking for this warehouse activity line record.';
                    ApplicationArea = All;
                }
                field(cubage; Rec.Cubage)
                {
                    Caption = 'Cubage';
                    ToolTip = 'Specifies the total cubage of items on the line, calculated based on the Quantity field.';
                    ApplicationArea = All;
                }
                field(weight; Rec.Weight)
                {
                    Caption = 'Weight';
                    ToolTip = 'Specifies the weight of one item unit when measured in the specified unit of measure.';
                    ApplicationArea = All;
                }
                field(specialEquipmentCode; Rec."Special Equipment Code")
                {
                    Caption = 'Special Equipment Code';
                    ToolTip = 'Specifies the code of the equipment required when you perform the action on the line.';
                    ApplicationArea = All;
                }
                field(binTypeCode; Rec."Bin Type Code")
                {
                    Caption = 'Bin Type Code';
                    ToolTip = 'Specifies the bin type code for this warehouse activity line record.';
                    ApplicationArea = All;
                }
                field(breakbulkNo; Rec."Breakbulk No.")
                {
                    Caption = 'Breakbulk No.';
                    ToolTip = 'Specifies the breakbulk no. for this warehouse activity line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(originalBreakbulk; Rec."Original Breakbulk")
                {
                    Caption = 'Original Breakbulk';
                    ToolTip = 'Specifies the original breakbulk for this warehouse activity line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(breakbulk; Rec.Breakbulk)
                {
                    Caption = 'Breakbulk';
                    ToolTip = 'Specifies the breakbulk for this warehouse activity line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(crossDockInformation; Rec."Cross-Dock Information")
                {
                    Caption = 'Cross-Dock Information';
                    ToolTip = 'Specifies an option for specific information regarding the cross-dock activity.';
                    ApplicationArea = All;
                }
                field(dedicated; Rec.Dedicated)
                {
                    Caption = 'Dedicated';
                    ToolTip = 'Specifies the dedicated for this warehouse activity line record.';
                    ApplicationArea = All;
                }
                field(overReceiptQuantity; Rec."Over-Receipt Quantity")
                {
                    Caption = 'Over-Receipt Quantity';
                    ToolTip = 'Specifies over-receipt quantity.';
                    ApplicationArea = All;
                }
                field(overReceiptCode; Rec."Over-Receipt Code")
                {
                    Caption = 'Over-Receipt Code';
                    ToolTip = 'Specifies over-receipt code.';
                    ApplicationArea = All;
                }
                field(warehouseReasonCode; Rec."Warehouse Reason Code")
                {
                    Caption = 'Warehouse Reason Code';
                    ToolTip = 'Specifies the reason for the warehouse activity.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
