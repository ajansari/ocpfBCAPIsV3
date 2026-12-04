namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Counting.Recording;

page 91113 "ocpfPhysInvtRecordingLines"
{
    PageType = API;
    Caption = 'Physical Inventory Recording Lines — the counted quantities on each recording, per item, variant, bin and serial, lot or package number.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPhysInvtRecordingLine';
    EntitySetName = 'ocpfPhysInvtRecordingLines';
    SourceTable = "Phys. Invt. Record Line";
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
                field(orderNo; Rec."Order No.")
                {
                    Caption = 'Order No.';
                    ToolTip = 'Specifies the order number.';
                    ApplicationArea = All;
                }
                field(recordingNo; Rec."Recording No.")
                {
                    Caption = 'Recording No.';
                    ToolTip = 'Specifies a number that is assigned to the physical inventory recording.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the number of the line.';
                    ApplicationArea = All;
                }
                field(orderLineNo; Rec."Order Line No.")
                {
                    Caption = 'Order Line No.';
                    ToolTip = 'Specifies the Line No. of the linked physical inventory order line.';
                    ApplicationArea = All;
                }
                field(recordedWithoutOrder; Rec."Recorded Without Order")
                {
                    Caption = 'Recorded Without Order';
                    ToolTip = 'Specifies the recorded without order for this physical inventory recording line record.';
                    ApplicationArea = All;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the number of the item that was counted when taking the physical inventory.';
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
                    ToolTip = 'Specifies the code of the location where the item was counted during taking the physical inventory.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the code of the bin where the item was counted while performing the physical inventory.';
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
                    ToolTip = 'Specifies the additional description of the item.';
                    ApplicationArea = All;
                }
                field(unitOfMeasure; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                    ToolTip = 'Specifies the unit of measure used for the item, for example bottle or piece.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecision; Rec."Qty. Rounding Precision")
                {
                    Caption = 'Qty. Rounding Precision';
                    ToolTip = 'Specifies the qty. rounding precision for this physical inventory recording line record.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecisionBase; Rec."Qty. Rounding Precision (Base)")
                {
                    Caption = 'Qty. Rounding Precision (Base)';
                    ToolTip = 'Specifies the qty. rounding precision (base) for this physical inventory recording line record.';
                    ApplicationArea = All;
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity of the item of the physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                    ToolTip = 'Specifies the Quantity on the line, expressed in base units of measure.';
                    ApplicationArea = All;
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                    ToolTip = 'Specifies the qty. per unit of measure for this physical inventory recording line record.';
                    ApplicationArea = All;
                }
                field(recorded; Rec.Recorded)
                {
                    Caption = 'Recorded';
                    ToolTip = 'Specifies if a value was entered in Quantity of the physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(useItemTracking; Rec."Use Item Tracking")
                {
                    Caption = 'Use Item Tracking';
                    ToolTip = 'Specifies if it is necessary to record the item using serial, lot or package numbers.';
                    ApplicationArea = All;
                    Editable = true;
                }
                field(shelfNo; Rec."Shelf No.")
                {
                    Caption = 'Shelf No.';
                    ToolTip = 'Specifies the shelf no. for this physical inventory recording line record.';
                    ApplicationArea = All;
                }
                field(dateRecorded; Rec."Date Recorded")
                {
                    Caption = 'Date Recorded';
                    ToolTip = 'Specifies the date when the physical inventory was taken.';
                    ApplicationArea = All;
                }
                field(timeRecorded; Rec."Time Recorded")
                {
                    Caption = 'Time Recorded';
                    ToolTip = 'Specifies the time when the physical inventory was taken.';
                    ApplicationArea = All;
                }
                field(personRecorded; Rec."Person Recorded")
                {
                    Caption = 'Person Recorded';
                    ToolTip = 'Specifies the code of the person who performed the physical inventory.';
                    ApplicationArea = All;
                }
                field(recordedByUserId; Rec."Recorded by User ID")
                {
                    Caption = 'Created by User';
                    ToolTip = 'Specifies the created by user for this physical inventory recording line record.';
                    ApplicationArea = All;
                }
                field(serialNo; Rec."Serial No.")
                {
                    Caption = 'Serial No.';
                    ToolTip = 'Specifies the serial number of the entered item.';
                    ApplicationArea = All;
                }
                field(lotNo; Rec."Lot No.")
                {
                    Caption = 'Lot No.';
                    ToolTip = 'Specifies the lot number of the entered item.';
                    ApplicationArea = All;
                }
                field(packageNo; Rec."Package No.")
                {
                    Caption = 'Package No.';
                    ToolTip = 'Specifies the package number of the entered item.';
                    ApplicationArea = All;
                }
                field(itemReferenceUnitOfMeasure; Rec."Item Reference Unit of Measure")
                {
                    Caption = 'Reference Unit of Measure';
                    ToolTip = 'Specifies the reference unit of measure for this physical inventory recording line record.';
                    ApplicationArea = All;
                }
                field(itemReferenceType; Rec."Item Reference Type")
                {
                    Caption = 'Item Reference Type';
                    ToolTip = 'Specifies the item reference type for this physical inventory recording line record.';
                    ApplicationArea = All;
                }
                field(itemReferenceTypeNo; Rec."Item Reference Type No.")
                {
                    Caption = 'Item Reference Type No.';
                    ToolTip = 'Specifies the item reference type no. for this physical inventory recording line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
