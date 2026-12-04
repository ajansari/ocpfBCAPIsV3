namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Worksheet;

page 91103 "ocpfMovementWorksheetLines"
{
    PageType = API;
    Caption = 'Movement Worksheet Lines — the lines of movement worksheets: item, from and to bin, and quantity to move. A filtered view of warehouse worksheet lines with Whse. Document Type Whse. Mov.-Worksheet.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfMovementWorksheetLine';
    EntitySetName = 'ocpfMovementWorksheetLines';
    SourceTable = "Whse. Worksheet Line";
    SourceTableView = where("Whse. Document Type" = const("Whse. Mov.-Worksheet"));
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
                field(worksheetTemplateName; Rec."Worksheet Template Name")
                {
                    Caption = 'Worksheet Template Name';
                    ToolTip = 'Specifies the worksheet template name for this movement worksheet line record.';
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                    ToolTip = 'Specifies the name for this movement worksheet line record.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location code for this movement worksheet line record.';
                    ApplicationArea = All;
                    Editable = true;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this movement worksheet line record.';
                    ApplicationArea = All;
                    Editable = true;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the number of the item that the line concerns.';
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
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the item on the line.';
                    ApplicationArea = All;
                }
                field(fromZoneCode; Rec."From Zone Code")
                {
                    Caption = 'From Zone Code';
                    ToolTip = 'Specifies the zone from which the items should be taken.';
                    ApplicationArea = All;
                }
                field(fromBinCode; Rec."From Bin Code")
                {
                    Caption = 'From Bin Code';
                    ToolTip = 'Specifies the code of the bin from which the items should be taken.';
                    ApplicationArea = All;
                }
                field(toZoneCode; Rec."To Zone Code")
                {
                    Caption = 'To Zone Code';
                    ToolTip = 'Specifies the code of the zone in which the items should be placed.';
                    ApplicationArea = All;
                }
                field(toBinCode; Rec."To Bin Code")
                {
                    Caption = 'To Bin Code';
                    ToolTip = 'Specifies the code of the bin into which the items should be placed.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies how many units of the item you want to move.';
                    ApplicationArea = All;
                }
                field(qtyToHandle; Rec."Qty. to Handle")
                {
                    Caption = 'Qty. to Handle';
                    ToolTip = 'Specifies how many units of the item you want to move.';
                    ApplicationArea = All;
                }
                field(sourceType; Rec."Source Type")
                {
                    Caption = 'Source Type';
                    ToolTip = 'Specifies the source type for this movement worksheet line record.';
                    ApplicationArea = All;
                }
                field(sourceSubtype; Rec."Source Subtype")
                {
                    Caption = 'Source Subtype';
                    ToolTip = 'Specifies the source subtype for this movement worksheet line record.';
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
                    ToolTip = 'Specifies the source subline no. for this movement worksheet line record.';
                    ApplicationArea = All;
                }
                field(sourceDocument; Rec."Source Document")
                {
                    Caption = 'Source Document';
                    ToolTip = 'Specifies the type of document that the line relates to.';
                    ApplicationArea = All;
                }
                field(shelfNo; Rec."Shelf No.")
                {
                    Caption = 'Shelf No.';
                    ToolTip = 'Specifies the shelf number of the item for information use.';
                    ApplicationArea = All;
                }
                field(qtyBase; Rec."Qty. (Base)")
                {
                    Caption = 'Qty. (Base)';
                    ToolTip = 'Specifies the quantity that should be handled in the base unit of measure.';
                    ApplicationArea = All;
                }
                field(qtyOutstanding; Rec."Qty. Outstanding")
                {
                    Caption = 'Qty. Outstanding';
                    ToolTip = 'Specifies the quantity that still needs to be handled.';
                    ApplicationArea = All;
                }
                field(qtyOutstandingBase; Rec."Qty. Outstanding (Base)")
                {
                    Caption = 'Qty. Outstanding (Base)';
                    ToolTip = 'Specifies the quantity that still needs to be handled, expressed in the base unit of measure.';
                    ApplicationArea = All;
                }
                field(qtyToHandleBase; Rec."Qty. to Handle (Base)")
                {
                    Caption = 'Qty. to Handle (Base)';
                    ToolTip = 'Specifies the quantity you want to handle, in the base unit of measure.';
                    ApplicationArea = All;
                }
                field(qtyHandled; Rec."Qty. Handled")
                {
                    Caption = 'Qty. Handled';
                    ToolTip = 'Specifies the quantity that has been handled and registered.';
                    ApplicationArea = All;
                }
                field(qtyHandledBase; Rec."Qty. Handled (Base)")
                {
                    Caption = 'Qty. Handled (Base)';
                    ToolTip = 'Specifies the quantity that has been handled and registered, in the base unit of measure.';
                    ApplicationArea = All;
                }
                field(fromUnitOfMeasureCode; Rec."From Unit of Measure Code")
                {
                    Caption = 'From Unit of Measure Code';
                    ToolTip = 'Specifies the from unit of measure code for this movement worksheet line record.';
                    ApplicationArea = All;
                }
                field(qtyPerFromUnitOfMeasure; Rec."Qty. per From Unit of Measure")
                {
                    Caption = 'Qty. per From Unit of Measure';
                    ToolTip = 'Specifies the qty. per from unit of measure for this movement worksheet line record.';
                    ApplicationArea = All;
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                    ToolTip = 'Specifies the qty. per unit of measure for this movement worksheet line record.';
                    ApplicationArea = All;
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                    ToolTip = 'Specifies information in addition to the description.';
                    ApplicationArea = All;
                }
                field(sortingSequenceNo; Rec."Sorting Sequence No.")
                {
                    Caption = 'Sorting Sequence No.';
                    ToolTip = 'Specifies the sorting sequence no. for this movement worksheet line record.';
                    ApplicationArea = All;
                }
                field(dueDate; Rec."Due Date")
                {
                    Caption = 'Due Date';
                    ToolTip = 'Specifies the due date of the line.';
                    ApplicationArea = All;
                }
                field(destinationType; Rec."Destination Type")
                {
                    Caption = 'Destination Type';
                    ToolTip = 'Specifies the type of destination associated with the warehouse worksheet line.';
                    ApplicationArea = All;
                }
                field(destinationNo; Rec."Destination No.")
                {
                    Caption = 'Destination No.';
                    ToolTip = 'Specifies the number of the customer, vendor, or location for which the items should be processed.';
                    ApplicationArea = All;
                }
                field(shippingAgentCode; Rec."Shipping Agent Code")
                {
                    Caption = 'Shipping Agent Code';
                    ToolTip = 'Specifies the shipping agent code for this movement worksheet line record.';
                    ApplicationArea = All;
                }
                field(shippingAgentServiceCode; Rec."Shipping Agent Service Code")
                {
                    Caption = 'Shipping Agent Service Code';
                    ToolTip = 'Specifies the shipping agent service code for this movement worksheet line record.';
                    ApplicationArea = All;
                }
                field(shipmentMethodCode; Rec."Shipment Method Code")
                {
                    Caption = 'Shipment Method Code';
                    ToolTip = 'Specifies the shipment method code for this movement worksheet line record.';
                    ApplicationArea = All;
                }
                field(shippingAdvice; Rec."Shipping Advice")
                {
                    Caption = 'Shipping Advice';
                    ToolTip = 'Specifies the shipping advice on the warehouse shipment line associated with this worksheet line.';
                    ApplicationArea = All;
                }
                field(shipmentDate; Rec."Shipment Date")
                {
                    Caption = 'Shipment Date';
                    ToolTip = 'Specifies the shipment date for this movement worksheet line record.';
                    ApplicationArea = All;
                }
                field(whseDocumentType; Rec."Whse. Document Type")
                {
                    Caption = 'Whse. Document Type';
                    ToolTip = 'Specifies the type of warehouse document this line is associated with.';
                    ApplicationArea = All;
                }
                field(whseDocumentNo; Rec."Whse. Document No.")
                {
                    Caption = 'Whse. Document No.';
                    ToolTip = 'Specifies the number of the warehouse document.';
                    ApplicationArea = All;
                }
                field(whseDocumentLineNo; Rec."Whse. Document Line No.")
                {
                    Caption = 'Whse. Document Line No.';
                    ToolTip = 'Specifies the number of the line in the warehouse document that is the basis for the worksheet line.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecision; Rec."Qty. Rounding Precision")
                {
                    Caption = 'Qty. Rounding Precision';
                    ToolTip = 'Specifies the qty. rounding precision for this movement worksheet line record.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecisionBase; Rec."Qty. Rounding Precision (Base)")
                {
                    Caption = 'Qty. Rounding Precision (Base)';
                    ToolTip = 'Specifies the qty. rounding precision (base) for this movement worksheet line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
