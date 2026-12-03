namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Structure;

page 91065 "ocpfBinContents"
{
    PageType = API;
    Caption = 'Bin Contents — which items (by variant and unit of measure) are or may be stored in each bin, with fixed/default flags, min/max quantities and the current quantity.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfBinContent';
    EntitySetName = 'ocpfBinContents';
    SourceTable = "Bin Content";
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
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location code of the bin.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the bin where the items are picked or put away.';
                    ApplicationArea = All;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the number of the item that will be stored in the bin.';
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
                field(zoneCode; Rec."Zone Code")
                {
                    Caption = 'Zone Code';
                    ToolTip = 'Specifies the zone code of the bin.';
                    ApplicationArea = All;
                }
                field(binTypeCode; Rec."Bin Type Code")
                {
                    Caption = 'Bin Type Code';
                    ToolTip = 'Specifies the code of the bin type that was selected for this bin.';
                    ApplicationArea = All;
                }
                field(warehouseClassCode; Rec."Warehouse Class Code")
                {
                    Caption = 'Warehouse Class Code';
                    ToolTip = 'Specifies the warehouse class code. Only items with the same warehouse class can be stored in this bin.';
                    ApplicationArea = All;
                }
                field(blockMovement; Rec."Block Movement")
                {
                    Caption = 'Block Movement';
                    ToolTip = 'Specifies how the movement of a particular item, or bin content, into or out of this bin, is blocked.';
                    ApplicationArea = All;
                }
                field(minQty; Rec."Min. Qty.")
                {
                    Caption = 'Min. Qty.';
                    ToolTip = 'Specifies the minimum number of units of the item that you want to have in the bin at all times.';
                    ApplicationArea = All;
                }
                field(maxQty; Rec."Max. Qty.")
                {
                    Caption = 'Max. Qty.';
                    ToolTip = 'Specifies the maximum number of units of the item that you want to have in the bin.';
                    ApplicationArea = All;
                }
                field(binRanking; Rec."Bin Ranking")
                {
                    Caption = 'Bin Ranking';
                    ToolTip = 'Specifies the bin ranking.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity for this bin content record.';
                    ApplicationArea = All;
                }
                field(pickQty; Rec."Pick Qty.")
                {
                    Caption = 'Pick Qty.';
                    ToolTip = 'Specifies the pick qty. for this bin content record.';
                    ApplicationArea = All;
                }
                field(negAdjmtQty; Rec."Neg. Adjmt. Qty.")
                {
                    Caption = 'Neg. Adjmt. Qty.';
                    ToolTip = 'Specifies the neg. adjmt. qty. for this bin content record.';
                    ApplicationArea = All;
                }
                field(putAwayQty; Rec."Put-away Qty.")
                {
                    Caption = 'Put-away Qty.';
                    ToolTip = 'Specifies the put-away qty. for this bin content record.';
                    ApplicationArea = All;
                }
                field(posAdjmtQty; Rec."Pos. Adjmt. Qty.")
                {
                    Caption = 'Pos. Adjmt. Qty.';
                    ToolTip = 'Specifies the pos. adjmt. qty. for this bin content record.';
                    ApplicationArea = All;
                }
                field(fixed; Rec.Fixed)
                {
                    Caption = 'Fixed';
                    ToolTip = 'Specifies that the item (bin content) has been associated with this bin, and that the bin should normally contain the item.';
                    ApplicationArea = All;
                }
                field(crossDockBin; Rec."Cross-Dock Bin")
                {
                    Caption = 'Cross-Dock Bin';
                    ToolTip = 'Specifies if the bin content is in a cross-dock bin.';
                    ApplicationArea = All;
                }
                field(default; Rec.Default)
                {
                    Caption = 'Default';
                    ToolTip = 'Specifies if the bin is the default bin for the associated item.';
                    ApplicationArea = All;
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                    ToolTip = 'Specifies how many units of the item, in the base unit of measure, are stored in the bin.';
                    ApplicationArea = All;
                }
                field(pickQuantityBase; Rec."Pick Quantity (Base)")
                {
                    Caption = 'Pick Quantity (Base)';
                    ToolTip = 'Specifies how many units of the item, in the base unit of measure, will be picked from the bin.';
                    ApplicationArea = All;
                }
                field(negativeAdjmtQtyBase; Rec."Negative Adjmt. Qty. (Base)")
                {
                    Caption = 'Negative Adjmt. Qty. (Base)';
                    ToolTip = 'Specifies how many item units, in the base unit of measure, will be posted on journal lines as negative quantities.';
                    ApplicationArea = All;
                }
                field(putAwayQuantityBase; Rec."Put-away Quantity (Base)")
                {
                    Caption = 'Put-away Quantity (Base)';
                    ToolTip = 'Specifies how many units of the item, in the base unit of measure, will be put away in the bin.';
                    ApplicationArea = All;
                }
                field(positiveAdjmtQtyBase; Rec."Positive Adjmt. Qty. (Base)")
                {
                    Caption = 'Positive Adjmt. Qty. (Base)';
                    ToolTip = 'Specifies how many item units, in the base unit of measure, will be posted on journal lines as positive quantities.';
                    ApplicationArea = All;
                }
                field(atoComponentsPickQty; Rec."ATO Components Pick Qty.")
                {
                    Caption = 'ATO Components Pick Qty.';
                    ToolTip = 'Specifies the ato components pick qty. for this bin content record.';
                    ApplicationArea = All;
                }
                field(atoComponentsPickQtyBase; Rec."ATO Components Pick Qty (Base)")
                {
                    Caption = 'ATO Components Pick Qty (Base)';
                    ToolTip = 'Specifies how many assemble-to-order units are picked for assembly.';
                    ApplicationArea = All;
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                    ToolTip = 'Specifies the number of base units of measure that are in the unit of measure specified for the item in the bin.';
                    ApplicationArea = All;
                }
                field(lotNoFilter; Rec."Lot No. Filter")
                {
                    Caption = 'Lot No. Filter';
                    ToolTip = 'Specifies the lot no. filter for this bin content record.';
                    ApplicationArea = All;
                }
                field(serialNoFilter; Rec."Serial No. Filter")
                {
                    Caption = 'Serial No. Filter';
                    ToolTip = 'Specifies the serial no. filter for this bin content record.';
                    ApplicationArea = All;
                }
                field(packageNoFilter; Rec."Package No. Filter")
                {
                    Caption = 'Package No. Filter';
                    ToolTip = 'Specifies the package no. filter for this bin content record.';
                    ApplicationArea = All;
                }
                field(dedicated; Rec.Dedicated)
                {
                    Caption = 'Dedicated';
                    ToolTip = 'Specifies if the bin is used as a dedicated bin, which means that its bin content is available only to certain resources.';
                    ApplicationArea = All;
                }
                field(unitOfMeasureFilter; Rec."Unit of Measure Filter")
                {
                    Caption = 'Unit of Measure Filter';
                    ToolTip = 'Specifies the unit of measure filter for this bin content record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
