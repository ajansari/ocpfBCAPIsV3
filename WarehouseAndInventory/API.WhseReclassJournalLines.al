namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Journal;

page 91039 "ocpfWhseReclassJournalLines"
{
    PageType = API;
    Caption = 'Warehouse Reclassification Journal Lines — warehouse journal lines with Entry Type Movement, which move items between bins or change lot and serial numbers. A filtered view of ocpfWhseJournalLines.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWhseReclassJournalLine';
    EntitySetName = 'ocpfWhseReclassJournalLines';
    SourceTable = "Warehouse Journal Line";
    SourceTableView = where("Entry Type" = const(Movement));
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
                field(journalTemplateName; Rec."Journal Template Name")
                {
                    Caption = 'Journal Template Name';
                    ToolTip = 'Specifies the name of the journal template, the basis of the journal batch, that the entries were posted from.';
                    ApplicationArea = All;
                }
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                    ToolTip = 'Specifies the name of the journal batch, a personalized journal layout, that the entries were posted from.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the number of the warehouse journal line.';
                    ApplicationArea = All;
                }
                field(registeringDate; Rec."Registering Date")
                {
                    Caption = 'Registering Date';
                    ToolTip = 'Specifies the date the line is registered.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the code of the location to which the journal line applies.';
                    ApplicationArea = All;
                }
                field(fromZoneCode; Rec."From Zone Code")
                {
                    Caption = 'From Zone Code';
                    ToolTip = 'Specifies the code of the zone from which the item on the journal line is taken.';
                    ApplicationArea = All;
                }
                field(fromBinCode; Rec."From Bin Code")
                {
                    Caption = 'From Bin Code';
                    ToolTip = 'Specifies the code of the bin from which the item on the journal line is taken.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the item.';
                    ApplicationArea = All;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the number of the item on the journal line.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the number of units of the item in the adjustment (positive or negative) or the reclassification.';
                    ApplicationArea = All;
                }
                field(qtyBase; Rec."Qty. (Base)")
                {
                    Caption = 'Qty. (Base)';
                    ToolTip = 'Specifies the qty. (base) for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(qtyAbsolute; Rec."Qty. (Absolute)")
                {
                    Caption = 'Qty. (Absolute)';
                    ToolTip = 'Specifies the qty. (absolute) for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(qtyAbsoluteBase; Rec."Qty. (Absolute, Base)")
                {
                    Caption = 'Qty. (Absolute, Base)';
                    ToolTip = 'Specifies the quantity expressed as an absolute (positive) number, in the base unit of measure.';
                    ApplicationArea = All;
                }
                field(zoneCode; Rec."Zone Code")
                {
                    Caption = 'Zone Code';
                    ToolTip = 'Specifies the zone code where the bin on this line is located.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the bin where the items are picked or put away.';
                    ApplicationArea = All;
                }
                field(sourceType; Rec."Source Type")
                {
                    Caption = 'Source Type';
                    ToolTip = 'Specifies the source type for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(sourceSubtype; Rec."Source Subtype")
                {
                    Caption = 'Source Subtype';
                    ToolTip = 'Specifies the source subtype for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(sourceNo; Rec."Source No.")
                {
                    Caption = 'Source No.';
                    ToolTip = 'Specifies the source no. for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(sourceLineNo; Rec."Source Line No.")
                {
                    Caption = 'Source Line No.';
                    ToolTip = 'Specifies the source line no. for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(sourceSublineNo; Rec."Source Subline No.")
                {
                    Caption = 'Source Subline No.';
                    ToolTip = 'Specifies the source subline no. for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(sourceDocument; Rec."Source Document")
                {
                    Caption = 'Source Document';
                    ToolTip = 'Specifies the source document for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(sourceCode; Rec."Source Code")
                {
                    Caption = 'Source Code';
                    ToolTip = 'Specifies the source code for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(toZoneCode; Rec."To Zone Code")
                {
                    Caption = 'To Zone Code';
                    ToolTip = 'Specifies the code of the zone to which the item on the journal line will be moved.';
                    ApplicationArea = All;
                }
                field(toBinCode; Rec."To Bin Code")
                {
                    Caption = 'To Bin Code';
                    ToolTip = 'Specifies the code of the bin to which the item on the journal line will be moved.';
                    ApplicationArea = All;
                }
                field(reasonCode; Rec."Reason Code")
                {
                    Caption = 'Reason Code';
                    ToolTip = 'Specifies the reason code, a supplementary source code that enables you to trace the entry.';
                    ApplicationArea = All;
                }
                field(registeringNoSeries; Rec."Registering No. Series")
                {
                    Caption = 'Registering No. Series';
                    ToolTip = 'Specifies the registering no. series for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(fromBinTypeCode; Rec."From Bin Type Code")
                {
                    Caption = 'From Bin Type Code';
                    ToolTip = 'Specifies the from bin type code for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(cubage; Rec.Cubage)
                {
                    Caption = 'Cubage';
                    ToolTip = 'Specifies the total cubage of the items on the warehouse journal line.';
                    ApplicationArea = All;
                }
                field(weight; Rec.Weight)
                {
                    Caption = 'Weight';
                    ToolTip = 'Specifies the weight of one item unit when measured in the specified unit of measure.';
                    ApplicationArea = All;
                }
                field(whseDocumentNo; Rec."Whse. Document No.")
                {
                    Caption = 'Whse. Document No.';
                    ToolTip = 'Specifies the warehouse document number of the journal line.';
                    ApplicationArea = All;
                }
                field(whseDocumentType; Rec."Whse. Document Type")
                {
                    Caption = 'Whse. Document Type';
                    ToolTip = 'Specifies the whse. document type for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(whseDocumentLineNo; Rec."Whse. Document Line No.")
                {
                    Caption = 'Whse. Document Line No.';
                    ToolTip = 'Specifies the whse. document line no. for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(qtyCalculated; Rec."Qty. (Calculated)")
                {
                    Caption = 'Qty. (Calculated)';
                    ToolTip = 'Specifies the quantity of the bin item that is calculated when you use the function, Calculate Inventory, in the Whse. Physical Inventory Journal.';
                    ApplicationArea = All;
                }
                field(qtyPhysInventory; Rec."Qty. (Phys. Inventory)")
                {
                    Caption = 'Qty. (Phys. Inventory)';
                    ToolTip = 'Specifies the quantity of items in the bin that you have counted.';
                    ApplicationArea = All;
                }
                field(entryType; Rec."Entry Type")
                {
                    Caption = 'Entry Type';
                    ToolTip = 'Specifies the type of transaction that will be registered from the line.';
                    ApplicationArea = All;
                }
                field(physInventory; Rec."Phys. Inventory")
                {
                    Caption = 'Phys. Inventory';
                    ToolTip = 'Specifies the phys. inventory for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(referenceDocument; Rec."Reference Document")
                {
                    Caption = 'Reference Document';
                    ToolTip = 'Specifies the reference document for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(referenceNo; Rec."Reference No.")
                {
                    Caption = 'Reference No.';
                    ToolTip = 'Specifies the reference no. for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(userId; Rec."User ID")
                {
                    Caption = 'User ID';
                    ToolTip = 'Specifies the ID of the user who posted the entry, to be used, for example, in the change log.';
                    ApplicationArea = All;
                }
                field(qtyCalculatedBase; Rec."Qty. (Calculated) (Base)")
                {
                    Caption = 'Qty. (Calculated) (Base)';
                    ToolTip = 'Specifies the same as for the field in the Item Journal window.';
                    ApplicationArea = All;
                }
                field(qtyPhysInventoryBase; Rec."Qty. (Phys. Inventory) (Base)")
                {
                    Caption = 'Qty. (Phys. Inventory) (Base)';
                    ToolTip = 'Specifies the same as for the field in the Item Journal window.';
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = All;
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                    ToolTip = 'Specifies the number of base units of measure in the unit of measure specified for the item on the journal line.';
                    ApplicationArea = All;
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecision; Rec."Qty. Rounding Precision")
                {
                    Caption = 'Qty. Rounding Precision';
                    ToolTip = 'Specifies the qty. rounding precision for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecisionBase; Rec."Qty. Rounding Precision (Base)")
                {
                    Caption = 'Qty. Rounding Precision (Base)';
                    ToolTip = 'Specifies the qty. rounding precision (base) for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(serialNo; Rec."Serial No.")
                {
                    Caption = 'Serial No.';
                    ToolTip = 'Specifies the same as for the field in the Item Journal window.';
                    ApplicationArea = All;
                }
                field(lotNo; Rec."Lot No.")
                {
                    Caption = 'Lot No.';
                    ToolTip = 'Specifies the same as for the field in the Item Journal window.';
                    ApplicationArea = All;
                }
                field(warrantyDate; Rec."Warranty Date")
                {
                    Caption = 'Warranty Date';
                    ToolTip = 'Specifies the last day of warranty for the item on the line.';
                    ApplicationArea = All;
                }
                field(expirationDate; Rec."Expiration Date")
                {
                    Caption = 'Expiration Date';
                    ToolTip = 'Specifies the last date that the item on the line can be used.';
                    ApplicationArea = All;
                }
                field(newSerialNo; Rec."New Serial No.")
                {
                    Caption = 'New Serial No.';
                    ToolTip = 'Specifies the new serial no. for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(newLotNo; Rec."New Lot No.")
                {
                    Caption = 'New Lot No.';
                    ToolTip = 'Specifies the new lot no. for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(newExpirationDate; Rec."New Expiration Date")
                {
                    Caption = 'New Expiration Date';
                    ToolTip = 'Specifies the new expiration date for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(packageNo; Rec."Package No.")
                {
                    Caption = 'Package No.';
                    ToolTip = 'Specifies the same as for the field in the Item Journal window.';
                    ApplicationArea = All;
                }
                field(newPackageNo; Rec."New Package No.")
                {
                    Caption = 'New Package No.';
                    ToolTip = 'Specifies the new package no. for this warehouse reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(physInvtCountingPeriodCode; Rec."Phys Invt Counting Period Code")
                {
                    Caption = 'Phys Invt Counting Period Code';
                    ToolTip = 'Specifies a code for the physical inventory counting period, if the counting period functionality was used when the line was created.';
                    ApplicationArea = All;
                }
                field(physInvtCountingPeriodType; Rec."Phys Invt Counting Period Type")
                {
                    Caption = 'Phys Invt Counting Period Type';
                    ToolTip = 'Specifies whether the physical inventory counting period was assigned to a stockkeeping unit or an item.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
