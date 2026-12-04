namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Counting.History;

page 91118 "ocpfPostedPhysInvtOrderLines"
{
    PageType = API;
    Caption = 'Posted Physical Inventory Order Lines — the lines of posted physical inventory orders, with expected, recorded and adjusted quantities. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPostedPhysInvtOrderLine';
    EntitySetName = 'ocpfPostedPhysInvtOrderLines';
    SourceTable = "Pstd. Phys. Invt. Order Line";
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
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ToolTip = 'Specifies the physical inventory order that the line exists on.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line on the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(onRecordingLines; Rec."On Recording Lines")
                {
                    Caption = 'On Recording Lines';
                    ToolTip = 'Specifies if the item exists on one or more physical inventory recording lines.';
                    ApplicationArea = All;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the item on the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item on the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location of the item on the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the Bin Code of the table physical inventory order line.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the item on the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                    ToolTip = 'Specifies an additional part of the description of the item on the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(unitOfMeasure; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                    ToolTip = 'Specifies the unit of measure, such as bottle or piece, that is used for the item on the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(baseUnitOfMeasureCode; Rec."Base Unit of Measure Code")
                {
                    Caption = 'Base Unit of Measure Code';
                    ToolTip = 'Specifies the base unit of measure that is set up for the item on the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(qtyExpectedBase; Rec."Qty. Expected (Base)")
                {
                    Caption = 'Qty. Expected (Base)';
                    ToolTip = 'Specifies the expected inventory quantity in the base unit of measure on the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(qtyExpCalculated; Rec."Qty. Exp. Calculated")
                {
                    Caption = 'Qty. Exp. Calculated';
                    ToolTip = 'Specifies if the Qty. Expected (Base) field has been updated with the Calculate Expected Qty. function.';
                    ApplicationArea = All;
                }
                field(useItemTracking; Rec."Use Item Tracking")
                {
                    Caption = 'Use Item Tracking';
                    ToolTip = 'Specifies that the counting of the item is done by counting its serial, lot and package numbers.';
                    ApplicationArea = All;
                }
                field(qtyExpTrackingBase; Rec."Qty. Exp. Tracking (Base)")
                {
                    Caption = 'Qty. Exp. Item Tracking (Base)';
                    ToolTip = 'Specifies the item''s current expected inventory of serial, lot and package numbers in the base unit of measure.';
                    ApplicationArea = All;
                }
                field(lastItemLedgerEntryNo; Rec."Last Item Ledger Entry No.")
                {
                    Caption = 'Last Item Ledger Entry No.';
                    ToolTip = 'Specifies the last item ledger entry no. for this posted physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(unitAmount; Rec."Unit Amount")
                {
                    Caption = 'Unit Amount';
                    ToolTip = 'Specifies the sum of unit costs of the item quantity on the line.';
                    ApplicationArea = All;
                }
                field(unitCost; Rec."Unit Cost")
                {
                    Caption = 'Unit Cost';
                    ToolTip = 'Specifies the cost of one unit of the item on the line.';
                    ApplicationArea = All;
                }
                field(noFinishedRecLines; Rec."No. Finished Rec.-Lines")
                {
                    Caption = 'No. Finished Rec.-Lines';
                    ToolTip = 'Specifies the no. finished rec.-lines for this posted physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(qtyRecordedBase; Rec."Qty. Recorded (Base)")
                {
                    Caption = 'Qty. Recorded (Base)';
                    ToolTip = 'Specifies the Qty. Recorded (Base) of the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                    ToolTip = 'Specifies the quantity in the base unit of measure on the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(entryType; Rec."Entry Type")
                {
                    Caption = 'Entry Type';
                    ToolTip = 'Specifies the Entry Type of the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(posQtyBase; Rec."Pos. Qty. (Base)")
                {
                    Caption = 'Pos. Qty. (Base)';
                    ToolTip = 'Specifies the positive difference between the Qty. Expected (Base) and the Qty. Recorded (Base) fields.';
                    ApplicationArea = All;
                }
                field(negQtyBase; Rec."Neg. Qty. (Base)")
                {
                    Caption = 'Neg. Qty. (Base)';
                    ToolTip = 'Specifies the negative difference between the Qty. Expected (Base) and the Qty. Recorded (Base) fields.';
                    ApplicationArea = All;
                }
                field(withoutDifference; Rec."Without Difference")
                {
                    Caption = 'Without Difference';
                    ToolTip = 'Specifies the without difference for this posted physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(recordedWithoutOrder; Rec."Recorded Without Order")
                {
                    Caption = 'Recorded Without Order';
                    ToolTip = 'Specifies that no physical inventory order lines existed for the recorded item, and that the line was generated based on the related recording.';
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
                field(shelfNo; Rec."Shelf No.")
                {
                    Caption = 'Shelf No.';
                    ToolTip = 'Specifies the shelf number of the item on the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(genBusPostingGroup; Rec."Gen. Bus. Posting Group")
                {
                    Caption = 'Gen. Bus. Posting Group';
                    ToolTip = 'Specifies the gen. bus. posting group for this posted physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(genProdPostingGroup; Rec."Gen. Prod. Posting Group")
                {
                    Caption = 'Gen. Prod. Posting Group';
                    ToolTip = 'Specifies the gen. prod. posting group for this posted physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(inventoryPostingGroup; Rec."Inventory Posting Group")
                {
                    Caption = 'Inventory Posting Group';
                    ToolTip = 'Specifies the inventory posting group for this posted physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(internItemTrackPosQut; Rec."Intern Item Track. Pos. Qut.")
                {
                    Caption = 'Intern Item Track. Pos. Qut.';
                    ToolTip = 'Specifies the intern item track. pos. qut. for this posted physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(internItemTrackNegQut; Rec."Intern Item Track. Neg. Qut.")
                {
                    Caption = 'Intern Item Track. Neg. Qut.';
                    ToolTip = 'Specifies the intern item track. neg. qut. for this posted physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
                    ToolTip = 'Specifies the dimension set id for this posted physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(itemCategoryCode; Rec."Item Category Code")
                {
                    Caption = 'Item Category Code';
                    ToolTip = 'Specifies the item category code for this posted physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(physInvtCountingPeriodCode; Rec."Phys Invt Counting Period Code")
                {
                    Caption = 'Phys Invt Counting Period Code';
                    ToolTip = 'Specifies the phys invt counting period code for this posted physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(physInvtCountingPeriodType; Rec."Phys Invt Counting Period Type")
                {
                    Caption = 'Phys Invt Counting Period Type';
                    ToolTip = 'Specifies the phys invt counting period type for this posted physical inventory order line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
