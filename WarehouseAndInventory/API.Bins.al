namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Structure;

page 91064 "ocpfBins"
{
    PageType = API;
    Caption = 'Bins — storage positions within a location, with their zone, bin type, ranking, capacity limits and blocking. Bins are created from the location (or zone) in Business Central; the API can update and delete them.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfBin';
    EntitySetName = 'ocpfBins';
    SourceTable = "Bin";
    ODataKeyFields = SystemId;
    DelayedInsert = true;
    InsertAllowed = false;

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
                    ToolTip = 'Specifies the location from which you opened the Bins window.';
                    ApplicationArea = All;
                }
                field(code; Rec.Code)
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies a code that uniquely describes the bin.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the bin.';
                    ApplicationArea = All;
                }
                field(zoneCode; Rec."Zone Code")
                {
                    Caption = 'Zone Code';
                    ToolTip = 'Specifies the code of the zone in which the bin is located.';
                    ApplicationArea = All;
                    Editable = true;
                }
                field(adjustmentBin; Rec."Adjustment Bin")
                {
                    Caption = 'Adjustment Bin';
                    ToolTip = 'Specifies the adjustment bin for this bin record.';
                    ApplicationArea = All;
                }
                field(binTypeCode; Rec."Bin Type Code")
                {
                    Caption = 'Bin Type Code';
                    ToolTip = 'Specifies the code of the bin type that applies to the bin.';
                    ApplicationArea = All;
                }
                field(warehouseClassCode; Rec."Warehouse Class Code")
                {
                    Caption = 'Warehouse Class Code';
                    ToolTip = 'Specifies the code of the warehouse class that applies to the bin.';
                    ApplicationArea = All;
                }
                field(blockMovement; Rec."Block Movement")
                {
                    Caption = 'Block Movement';
                    ToolTip = 'Specifies how the movement of an item, or bin content, into or out of this bin, is blocked.';
                    ApplicationArea = All;
                }
                field(specialEquipmentCode; Rec."Special Equipment Code")
                {
                    Caption = 'Special Equipment Code';
                    ToolTip = 'Specifies the code of the equipment needed when working in the bin.';
                    ApplicationArea = All;
                }
                field(binRanking; Rec."Bin Ranking")
                {
                    Caption = 'Bin Ranking';
                    ToolTip = 'Specifies the ranking of the bin. Items in the highest-ranking bins (with the highest number in the field) will be picked first.';
                    ApplicationArea = All;
                }
                field(maximumCubage; Rec."Maximum Cubage")
                {
                    Caption = 'Maximum Cubage';
                    ToolTip = 'Specifies the maximum cubage (volume) that the bin can hold.';
                    ApplicationArea = All;
                }
                field(maximumWeight; Rec."Maximum Weight")
                {
                    Caption = 'Maximum Weight';
                    ToolTip = 'Specifies the maximum weight that this bin can hold.';
                    ApplicationArea = All;
                }
                field(empty; Rec.Empty)
                {
                    Caption = 'Empty';
                    ToolTip = 'Specifies that the bin Specifies no items.';
                    ApplicationArea = All;
                }
                field(itemFilter; Rec."Item Filter")
                {
                    Caption = 'Item Filter';
                    ToolTip = 'Specifies the item filter for this bin record.';
                    ApplicationArea = All;
                }
                field(variantFilter; Rec."Variant Filter")
                {
                    Caption = 'Variant Filter';
                    ToolTip = 'Specifies the variant filter for this bin record.';
                    ApplicationArea = All;
                }
                field(default; Rec.Default)
                {
                    Caption = 'Default';
                    ToolTip = 'Specifies if the bin is the default bin for an item.';
                    ApplicationArea = All;
                }
                field(crossDockBin; Rec."Cross-Dock Bin")
                {
                    Caption = 'Cross-Dock Bin';
                    ToolTip = 'Specifies if the bin is considered a cross-dock bin.';
                    ApplicationArea = All;
                }
                field(dedicated; Rec.Dedicated)
                {
                    Caption = 'Dedicated';
                    ToolTip = 'Specifies that quantities in the bin are protected from being picked for other demands.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
