namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Structure;

page 91106 "ocpfBinCreationWorksheetLines"
{
    PageType = API;
    Caption = 'Bin Creation Worksheet Lines — bins to be created: location, zone, bin code, bin type, warehouse class, ranking and capacity. A filtered view of bin creation worksheet lines with Type Bin.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfBinCreationWorksheetLine';
    EntitySetName = 'ocpfBinCreationWorksheetLines';
    SourceTable = "Bin Creation Worksheet Line";
    SourceTableView = where(Type = const(Bin));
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
                    ToolTip = 'Specifies the worksheet template name for this bin creation worksheet line record.';
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                    ToolTip = 'Specifies the name for this bin creation worksheet line record.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location code for this bin creation worksheet line record.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this bin creation worksheet line record.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the type for this bin creation worksheet line record.';
                    ApplicationArea = All;
                }
                field(zoneCode; Rec."Zone Code")
                {
                    Caption = 'Zone Code';
                    ToolTip = 'Specifies the code of the zone where the bin on the worksheet will be located.';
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
                    ToolTip = 'Specifies the item number for which bin content should be created.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description for the bin that should be created.';
                    ApplicationArea = All;
                }
                field(binTypeCode; Rec."Bin Type Code")
                {
                    Caption = 'Bin Type Code';
                    ToolTip = 'Specifies the bin type or bin content that should be created.';
                    ApplicationArea = All;
                }
                field(warehouseClassCode; Rec."Warehouse Class Code")
                {
                    Caption = 'Warehouse Class Code';
                    ToolTip = 'Specifies the warehouse class of the bin or bin content that should be created.';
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
                    ToolTip = 'Specifies the minimum quantity for the bin content that should be created.';
                    ApplicationArea = All;
                }
                field(maxQty; Rec."Max. Qty.")
                {
                    Caption = 'Max. Qty.';
                    ToolTip = 'Specifies the maximum quantity for the bin content that should be created.';
                    ApplicationArea = All;
                }
                field(specialEquipmentCode; Rec."Special Equipment Code")
                {
                    Caption = 'Special Equipment Code';
                    ToolTip = 'Specifies the special equipment code of the bin or bin content that should be created.';
                    ApplicationArea = All;
                }
                field(binRanking; Rec."Bin Ranking")
                {
                    Caption = 'Bin Ranking';
                    ToolTip = 'Specifies the ranking of the bin or bin content that should be created.';
                    ApplicationArea = All;
                }
                field(maximumCubage; Rec."Maximum Cubage")
                {
                    Caption = 'Maximum Cubage';
                    ToolTip = 'Specifies the maximum cubage of the bin that should be created.';
                    ApplicationArea = All;
                }
                field(maximumWeight; Rec."Maximum Weight")
                {
                    Caption = 'Maximum Weight';
                    ToolTip = 'Specifies the maximum weight of the bin that should be created.';
                    ApplicationArea = All;
                }
                field(fixed; Rec.Fixed)
                {
                    Caption = 'Fixed';
                    ToolTip = 'Specifies whether the bin content that is to be created will be fixed for the item.';
                    ApplicationArea = All;
                }
                field(default; Rec.Default)
                {
                    Caption = 'Default';
                    ToolTip = 'Specifies if the bin is to be the default bin for the item on the bin worksheet line.';
                    ApplicationArea = All;
                }
                field(crossDockBin; Rec."Cross-Dock Bin")
                {
                    Caption = 'Cross-Dock Bin';
                    ToolTip = 'Specifies new cross-dock bins.';
                    ApplicationArea = All;
                }
                field(userId; Rec."User ID")
                {
                    Caption = 'User ID';
                    ToolTip = 'Specifies the user id for this bin creation worksheet line record.';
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
                    ToolTip = 'Specifies the qty. per unit of measure for this bin creation worksheet line record.';
                    ApplicationArea = All;
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                    ApplicationArea = All;
                }
                field(dedicated; Rec.Dedicated)
                {
                    Caption = 'Dedicated';
                    ToolTip = 'Specifies the dedicated for this bin creation worksheet line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
