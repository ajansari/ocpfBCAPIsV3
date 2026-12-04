namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Counting.History;

page 91120 "ocpfPostedPhysInvtRecLines"
{
    PageType = API;
    Caption = 'Posted Physical Inventory Recording Lines — the counted quantities of posted recordings. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPostedPhysInvtRecLine';
    EntitySetName = 'ocpfPostedPhysInvtRecLines';
    SourceTable = "Pstd. Phys. Invt. Record Line";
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
                field(orderNo; Rec."Order No.")
                {
                    Caption = 'Order No.';
                    ToolTip = 'Specifies the Order No. of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(recordingNo; Rec."Recording No.")
                {
                    Caption = 'Recording No.';
                    ToolTip = 'Specifies the Recording No. of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the Line No. of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(orderLineNo; Rec."Order Line No.")
                {
                    Caption = 'Order Line No.';
                    ToolTip = 'Specifies the Order Line No. of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(recordedWithoutOrder; Rec."Recorded without Order")
                {
                    Caption = 'Recorded without Order';
                    ToolTip = 'Specifies the recorded without order for this posted physical inventory recording line record.';
                    ApplicationArea = All;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the Item No. of the table physical inventory recording line.';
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
                    ToolTip = 'Specifies the Location Code of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the Bin Code of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the Description of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                    ToolTip = 'Specifies the Description 2 of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(unitOfMeasure; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                    ToolTip = 'Specifies the unit of measure used for the item, for example bottle or piece.';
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
                    ToolTip = 'Specifies the Quantity of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                    ToolTip = 'Specifies the Quantity (Base) of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                    ToolTip = 'Specifies the qty. per unit of measure for this posted physical inventory recording line record.';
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
                }
                field(shelfNo; Rec."Shelf No.")
                {
                    Caption = 'Shelf No.';
                    ToolTip = 'Specifies the shelf no. for this posted physical inventory recording line record.';
                    ApplicationArea = All;
                }
                field(dateRecorded; Rec."Date Recorded")
                {
                    Caption = 'Date Recorded';
                    ToolTip = 'Specifies the Date Recorded of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(timeRecorded; Rec."Time Recorded")
                {
                    Caption = 'Time Recorded';
                    ToolTip = 'Specifies the Time Recorded of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(personRecorded; Rec."Person Recorded")
                {
                    Caption = 'Person Recorded';
                    ToolTip = 'Specifies the Person Recorded of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(serialNo; Rec."Serial No.")
                {
                    Caption = 'Serial No.';
                    ToolTip = 'Specifies the Serial No. of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(lotNo; Rec."Lot No.")
                {
                    Caption = 'Lot No.';
                    ToolTip = 'Specifies the Lot No. of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
                field(packageNo; Rec."Package No.")
                {
                    Caption = 'Package No.';
                    ToolTip = 'Specifies the Package No. of the table physical inventory recording line.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
