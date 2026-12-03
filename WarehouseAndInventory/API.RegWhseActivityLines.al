namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Activity.History;

page 91051 "ocpfRegWhseActivityLines"
{
    PageType = API;
    Caption = 'Registered Warehouse Activity Lines — the take and place lines of registered warehouse activities. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfRegWhseActivityLine';
    EntitySetName = 'ocpfRegWhseActivityLines';
    SourceTable = "Registered Whse. Activity Line";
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
                field(activityType; Rec."Activity Type")
                {
                    Caption = 'Activity Type';
                    ToolTip = 'Specifies the type of activity that the warehouse performed on the line, such as put-away, pick, or movement.';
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
                    ToolTip = 'Specifies the number of the registered warehouse activity line.';
                    ApplicationArea = All;
                }
                field(sourceType; Rec."Source Type")
                {
                    Caption = 'Source Type';
                    ToolTip = 'Specifies the type of transaction the source document is associated with, such as sales, purchase, and production.';
                    ApplicationArea = All;
                }
                field(sourceSubtype; Rec."Source Subtype")
                {
                    Caption = 'Source Subtype';
                    ToolTip = 'Specifies the source subtype of the document related to the registered activity line.';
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
                    ToolTip = 'Specifies the number of the source document subline related to this activity line.';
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
                    ToolTip = 'Specifies the code for the location at which the activity occurs.';
                    ApplicationArea = All;
                }
                field(shelfNo; Rec."Shelf No.")
                {
                    Caption = 'Shelf No.';
                    ToolTip = 'Specifies the shelf number of the item on the line for information use.';
                    ApplicationArea = All;
                }
                field(sortingSequenceNo; Rec."Sorting Sequence No.")
                {
                    Caption = 'Sorting Sequence No.';
                    ToolTip = 'Specifies the sorting sequence no. for this registered warehouse activity line record.';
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
                    ToolTip = 'Specifies a description of the item on the line.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity of the item that was put-away, picked or moved.';
                    ApplicationArea = All;
                }
                field(qtyBase; Rec."Qty. (Base)")
                {
                    Caption = 'Qty. (Base)';
                    ToolTip = 'Specifies the quantity of the item that was put-away, picked or moved.';
                    ApplicationArea = All;
                }
                field(shippingAdvice; Rec."Shipping Advice")
                {
                    Caption = 'Shipping Advice';
                    ToolTip = 'Specifies the shipping advice about whether a partial delivery was acceptable to the order recipient.';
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
                field(whseActivityNo; Rec."Whse. Activity No.")
                {
                    Caption = 'Whse. Activity No.';
                    ToolTip = 'Specifies the whse. activity no. for this registered warehouse activity line record.';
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
                    ToolTip = 'Specifies the starting date for this registered warehouse activity line record.';
                    ApplicationArea = All;
                }
                field(serialNo; Rec."Serial No.")
                {
                    Caption = 'Serial No.';
                    ToolTip = 'Specifies the serial number that was handled.';
                    ApplicationArea = All;
                }
                field(lotNo; Rec."Lot No.")
                {
                    Caption = 'Lot No.';
                    ToolTip = 'Specifies the lot number that was handled.';
                    ApplicationArea = All;
                }
                field(warrantyDate; Rec."Warranty Date")
                {
                    Caption = 'Warranty Date';
                    ToolTip = 'Specifies the warranty date for this registered warehouse activity line record.';
                    ApplicationArea = All;
                }
                field(expirationDate; Rec."Expiration Date")
                {
                    Caption = 'Expiration Date';
                    ToolTip = 'Specifies the expiration date of the serial number that was handled.';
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
                    ToolTip = 'Specifies the code of the zone in which the bin on this line is located.';
                    ApplicationArea = All;
                }
                field(actionType; Rec."Action Type")
                {
                    Caption = 'Action Type';
                    ToolTip = 'Specifies the action you must perform for the items on the line.';
                    ApplicationArea = All;
                }
                field(whseDocumentType; Rec."Whse. Document Type")
                {
                    Caption = 'Whse. Document Type';
                    ToolTip = 'Specifies the type of document that the line originated from.';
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
            }
        }
    }
}
