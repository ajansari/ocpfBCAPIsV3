namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.InternalDocument;

page 91053 "ocpfWhseInternalPutAwayLines"
{
    PageType = API;
    Caption = 'Warehouse Internal Put-away Lines — the items and quantities on internal put-aways.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWhseInternalPutAwayLine';
    EntitySetName = 'ocpfWhseInternalPutAwayLines';
    SourceTable = "Whse. Internal Put-away Line";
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
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the number of the line.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the code for the location of the internal put-away line.';
                    ApplicationArea = All;
                }
                field(shelfNo; Rec."Shelf No.")
                {
                    Caption = 'Shelf No.';
                    ToolTip = 'Specifies the shelf number that is recorded on the item card or the stockkeeping unit card of the item being moved.';
                    ApplicationArea = All;
                }
                field(fromBinCode; Rec."From Bin Code")
                {
                    Caption = 'From Bin Code';
                    ToolTip = 'Specifies the bin from which the items to be put away should be taken.';
                    ApplicationArea = All;
                }
                field(fromZoneCode; Rec."From Zone Code")
                {
                    Caption = 'From Zone Code';
                    ToolTip = 'Specifies the zone from which the items to be put away should be taken.';
                    ApplicationArea = All;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the number of the item that you want to put away and have entered on the line.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity that should be put away.';
                    ApplicationArea = All;
                }
                field(qtyBase; Rec."Qty. (Base)")
                {
                    Caption = 'Qty. (Base)';
                    ToolTip = 'Specifies the quantity that should be put away, in the base unit of measure.';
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
                field(qtyPutAway; Rec."Qty. Put Away")
                {
                    Caption = 'Qty. Put Away';
                    ToolTip = 'Specifies the quantity of the line that is registered as put away.';
                    ApplicationArea = All;
                }
                field(qtyPutAwayBase; Rec."Qty. Put Away (Base)")
                {
                    Caption = 'Qty. Put Away (Base)';
                    ToolTip = 'Specifies the quantity of the line that is registered as put away, in the base unit of measure.';
                    ApplicationArea = All;
                }
                field(putAwayQty; Rec."Put-away Qty.")
                {
                    Caption = 'Put-away Qty.';
                    ToolTip = 'Specifies the quantity in the put-away instructions that is assigned to be put away.';
                    ApplicationArea = All;
                }
                field(putAwayQtyBase; Rec."Put-away Qty. (Base)")
                {
                    Caption = 'Put-away Qty. (Base)';
                    ToolTip = 'Specifies the quantity in the put-away instructions assigned to be put away, in the base unit of measure.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies if the status is Blank, Partially Picked, or Completely Picked.';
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
                    ToolTip = 'Specifies the number of base units of measure, that are in the unit of measure, specified for the item on the line.';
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
                    ToolTip = 'Specifies the description of the item on the line.';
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
                    ToolTip = 'Specifies the sorting sequence no. for this internal put-away line record.';
                    ApplicationArea = All;
                }
                field(dueDate; Rec."Due Date")
                {
                    Caption = 'Due Date';
                    ToolTip = 'Specifies the date when the warehouse activity must be completed.';
                    ApplicationArea = All;
                }
                field(cubage; Rec.Cubage)
                {
                    Caption = 'Cubage';
                    ToolTip = 'Specifies the cubage for this internal put-away line record.';
                    ApplicationArea = All;
                }
                field(weight; Rec.Weight)
                {
                    Caption = 'Weight';
                    ToolTip = 'Specifies the weight for this internal put-away line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
