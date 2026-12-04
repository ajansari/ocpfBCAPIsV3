namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Counting.Document;

page 91111 "ocpfPhysInvtOrderLines"
{
    PageType = API;
    Caption = 'Physical Inventory Order Lines — the items, variants and bins to be counted on each physical inventory order, with the expected and recorded quantities and the resulting positive or negative adjustment.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPhysInvtOrderLine';
    EntitySetName = 'ocpfPhysInvtOrderLines';
    SourceTable = "Phys. Invt. Order Line";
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
                    ToolTip = 'Specifies the document number.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the number of the line.';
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
                    ToolTip = 'Specifies the item to be counted.';
                    ApplicationArea = All;
                }
                field(itemReferenceNo; Rec."Item Reference No.")
                {
                    Caption = 'Item Reference No.';
                    ToolTip = 'Specifies a reference to the item number as defined by the item''s barcode.';
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location where the item must be counted.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the bin where the item must be counted.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the item.';
                    ApplicationArea = All;
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                    ToolTip = 'Specifies an additional description of the item.';
                    ApplicationArea = All;
                }
                field(unitOfMeasure; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                    ToolTip = 'Specifies the unit of measure, such as bottle or piece, that is currently used for the item.';
                    ApplicationArea = All;
                }
                field(baseUnitOfMeasureCode; Rec."Base Unit of Measure Code")
                {
                    Caption = 'Base Unit of Measure Code';
                    ToolTip = 'Specifies the unit of measure, such as bottle or piece, that is currently used for the item.';
                    ApplicationArea = All;
                }
                field(qtyExpectedBase; Rec."Qty. Expected (Base)")
                {
                    Caption = 'Qty. Expected (Base)';
                    ToolTip = 'Specifies the expected inventory quantity in the base unit of measure.';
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
                    Caption = 'Qty. Exp. Tracking (Base)';
                    ToolTip = 'Specifies the item''s expected inventory of serial, lot and package numbers in the base unit of measure.';
                    ApplicationArea = All;
                }
                field(lastItemLedgerEntryNo; Rec."Last Item Ledger Entry No.")
                {
                    Caption = 'Last Item Ledger Entry No.';
                    ToolTip = 'Specifies the last item ledger entry no. for this physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(unitAmount; Rec."Unit Amount")
                {
                    Caption = 'Unit Amount';
                    ToolTip = 'Specifies the sum of unit costs for the item quantity on the line.';
                    ApplicationArea = All;
                }
                field(unitCost; Rec."Unit Cost")
                {
                    Caption = 'Unit Cost';
                    ToolTip = 'Specifies the unit costs of the item, which will be used when posting the physical inventory.';
                    ApplicationArea = All;
                }
                field(noFinishedRecLines; Rec."No. Finished Rec.-Lines")
                {
                    Caption = 'No. Finished Rec.-Lines';
                    ToolTip = 'Specifies the no. finished rec.-lines for this physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(qtyRecordedBase; Rec."Qty. Recorded (Base)")
                {
                    Caption = 'Qty. Recorded (Base)';
                    ToolTip = 'Specifies the counted quantity in the base unit of measure on the physical inventory order line.';
                    ApplicationArea = All;
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                    ToolTip = 'Specifies the difference between the Qty. Expected (Base) and the Qty. Recorded (Base) fields.';
                    ApplicationArea = All;
                }
                field(entryType; Rec."Entry Type")
                {
                    Caption = 'Entry Type';
                    ToolTip = 'Specifies if the difference in the Quantity (Base) field on the related closed recording is positive or negative.';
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
                    ToolTip = 'Specifies the without difference for this physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(recordedWithoutOrder; Rec."Recorded Without Order")
                {
                    Caption = 'Recorded Without Order';
                    ToolTip = 'Specifies whether the Inventory Order Line was automatically created by finishing a Phys. Inventory.';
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
                    ToolTip = 'Specifies the shelf number where the item can be found normally.';
                    ApplicationArea = All;
                }
                field(genBusPostingGroup; Rec."Gen. Bus. Posting Group")
                {
                    Caption = 'Gen. Bus. Posting Group';
                    ToolTip = 'Specifies the gen. bus. posting group for this physical inventory order line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(genProdPostingGroup; Rec."Gen. Prod. Posting Group")
                {
                    Caption = 'Gen. Prod. Posting Group';
                    ToolTip = 'Specifies the gen. prod. posting group for this physical inventory order line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(inventoryPostingGroup; Rec."Inventory Posting Group")
                {
                    Caption = 'Inventory Posting Group';
                    ToolTip = 'Specifies the inventory posting group for this physical inventory order line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
                    ToolTip = 'Specifies the dimension set id for this physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(itemCategoryCode; Rec."Item Category Code")
                {
                    Caption = 'Item Category Code';
                    ToolTip = 'Specifies the item category code for this physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(itemReferenceUnitOfMeasure; Rec."Item Reference Unit of Measure")
                {
                    Caption = 'Item Reference Unit of Measure';
                    ToolTip = 'Specifies the item reference unit of measure for this physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(itemReferenceType; Rec."Item Reference Type")
                {
                    Caption = 'Item Reference Type';
                    ToolTip = 'Specifies the item reference type for this physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(itemReferenceTypeNo; Rec."Item Reference Type No.")
                {
                    Caption = 'Item Reference Type No.';
                    ToolTip = 'Specifies the item reference type no. for this physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(physInvtCountingPeriodCode; Rec."Phys Invt Counting Period Code")
                {
                    Caption = 'Phys Invt Counting Period Code';
                    ToolTip = 'Specifies the phys invt counting period code for this physical inventory order line record.';
                    ApplicationArea = All;
                }
                field(physInvtCountingPeriodType; Rec."Phys Invt Counting Period Type")
                {
                    Caption = 'Phys Invt Counting Period Type';
                    ToolTip = 'Specifies the phys invt counting period type for this physical inventory order line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
