namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.History;

page 91043 "ocpfPostedWhseReceiptLines"
{
    PageType = API;
    Caption = 'Posted Warehouse Receipt Lines — the lines of posted warehouse receipts, with their put-away status. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPostedWhseReceiptLine';
    EntitySetName = 'ocpfPostedWhseReceiptLines';
    SourceTable = "Posted Whse. Receipt Line";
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
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the number of the line in the posted receipt.';
                    ApplicationArea = All;
                }
                field(sourceType; Rec."Source Type")
                {
                    Caption = 'Source Type';
                    ToolTip = 'Specifies the source type for this posted warehouse receipt line record.';
                    ApplicationArea = All;
                }
                field(sourceSubtype; Rec."Source Subtype")
                {
                    Caption = 'Source Subtype';
                    ToolTip = 'Specifies the source subtype for this posted warehouse receipt line record.';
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
                field(sourceDocument; Rec."Source Document")
                {
                    Caption = 'Source Document';
                    ToolTip = 'Specifies the type of document that the line relates to.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the code of the location where the items were received.';
                    ApplicationArea = All;
                }
                field(shelfNo; Rec."Shelf No.")
                {
                    Caption = 'Shelf No.';
                    ToolTip = 'Specifies the shelf number of the item for informational use.';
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
                    ToolTip = 'Specifies the code of the zone on this posted receipt line.';
                    ApplicationArea = All;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the number of the item that was received and posted.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity that was received.';
                    ApplicationArea = All;
                }
                field(qtyBase; Rec."Qty. (Base)")
                {
                    Caption = 'Qty. (Base)';
                    ToolTip = 'Specifies the quantity that was received, in the base unit of measure.';
                    ApplicationArea = All;
                }
                field(qtyPutAway; Rec."Qty. Put Away")
                {
                    Caption = 'Qty. Put Away';
                    ToolTip = 'Specifies the quantity that is put away.';
                    ApplicationArea = All;
                }
                field(qtyPutAwayBase; Rec."Qty. Put Away (Base)")
                {
                    Caption = 'Qty. Put Away (Base)';
                    ToolTip = 'Specifies the quantity that is put away, in the base unit of measure.';
                    ApplicationArea = All;
                }
                field(putAwayQty; Rec."Put-away Qty.")
                {
                    Caption = 'Put-away Qty.';
                    ToolTip = 'Specifies the quantity on put-away instructions in the process of being put away.';
                    ApplicationArea = All;
                }
                field(putAwayQtyBase; Rec."Put-away Qty. (Base)")
                {
                    Caption = 'Put-away Qty. (Base)';
                    ToolTip = 'Specifies the quantity on put-away instructions, in the base unit of measure, in the process of being put away.';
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
                    ToolTip = 'Specifies the number of base units of measure, in the unit of measure, specified for the item on the line.';
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the item in the line.';
                    ApplicationArea = All;
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                    ToolTip = 'Specifies a second description of the item in the line, if any.';
                    ApplicationArea = All;
                }
                field(dueDate; Rec."Due Date")
                {
                    Caption = 'Due Date';
                    ToolTip = 'Specifies the date that the receipt line was due.';
                    ApplicationArea = All;
                }
                field(startingDate; Rec."Starting Date")
                {
                    Caption = 'Starting Date';
                    ToolTip = 'Specifies the starting date for this posted warehouse receipt line record.';
                    ApplicationArea = All;
                }
                field(qtyCrossDocked; Rec."Qty. Cross-Docked")
                {
                    Caption = 'Qty. Cross-Docked';
                    ToolTip = 'Specifies the quantity of items that was in the Qty. To Cross-Dock field on the warehouse receipt line when it was posted.';
                    ApplicationArea = All;
                }
                field(qtyCrossDockedBase; Rec."Qty. Cross-Docked (Base)")
                {
                    Caption = 'Qty. Cross-Docked (Base)';
                    ToolTip = 'Specifies the base quantity of items in the Qty. To Cross-Dock (Base) field on the warehouse receipt line when it was posted.';
                    ApplicationArea = All;
                }
                field(crossDockZoneCode; Rec."Cross-Dock Zone Code")
                {
                    Caption = 'Cross-Dock Zone Code';
                    ToolTip = 'Specifies the zone code used to create the cross-dock put-away for this line when the receipt was posted.';
                    ApplicationArea = All;
                }
                field(crossDockBinCode; Rec."Cross-Dock Bin Code")
                {
                    Caption = 'Cross-Dock Bin Code';
                    ToolTip = 'Specifies the bin code used to create the cross-dock put-away for this line when the receipt was posted.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecision; Rec."Qty. Rounding Precision")
                {
                    Caption = 'Qty. Rounding Precision';
                    ToolTip = 'Specifies the qty. rounding precision for this posted warehouse receipt line record.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecisionBase; Rec."Qty. Rounding Precision (Base)")
                {
                    Caption = 'Qty. Rounding Precision (Base)';
                    ToolTip = 'Specifies the qty. rounding precision (base) for this posted warehouse receipt line record.';
                    ApplicationArea = All;
                }
                field(postedSourceDocument; Rec."Posted Source Document")
                {
                    Caption = 'Posted Source Document';
                    ToolTip = 'Specifies the type of posted source document referred to by the receipt line.';
                    ApplicationArea = All;
                }
                field(postedSourceNo; Rec."Posted Source No.")
                {
                    Caption = 'Posted Source No.';
                    ToolTip = 'Specifies the document number of the posted source document.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the posting date for this posted warehouse receipt line record.';
                    ApplicationArea = All;
                }
                field(vendorShipmentNo; Rec."Vendor Shipment No.")
                {
                    Caption = 'Vendor Shipment No.';
                    ToolTip = 'Specifies the vendor shipment no. for this posted warehouse receipt line record.';
                    ApplicationArea = All;
                }
                field(whseReceiptNo; Rec."Whse. Receipt No.")
                {
                    Caption = 'Whse. Receipt No.';
                    ToolTip = 'Specifies the whse. receipt no. for this posted warehouse receipt line record.';
                    ApplicationArea = All;
                }
                field(whseReceiptLineNo; Rec."Whse Receipt Line No.")
                {
                    Caption = 'Whse Receipt Line No.';
                    ToolTip = 'Specifies the whse receipt line no. for this posted warehouse receipt line record.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the status of the warehouse receipt.';
                    ApplicationArea = All;
                }
                field(serialNo; Rec."Serial No.")
                {
                    Caption = 'Serial No.';
                    ToolTip = 'Specifies the serial no. for this posted warehouse receipt line record.';
                    ApplicationArea = All;
                }
                field(lotNo; Rec."Lot No.")
                {
                    Caption = 'Lot No.';
                    ToolTip = 'Specifies the lot no. for this posted warehouse receipt line record.';
                    ApplicationArea = All;
                }
                field(warrantyDate; Rec."Warranty Date")
                {
                    Caption = 'Warranty Date';
                    ToolTip = 'Specifies the warranty date for this posted warehouse receipt line record.';
                    ApplicationArea = All;
                }
                field(expirationDate; Rec."Expiration Date")
                {
                    Caption = 'Expiration Date';
                    ToolTip = 'Specifies the expiration date for this posted warehouse receipt line record.';
                    ApplicationArea = All;
                }
                field(packageNo; Rec."Package No.")
                {
                    Caption = 'Package No.';
                    ToolTip = 'Specifies the package no. for this posted warehouse receipt line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
