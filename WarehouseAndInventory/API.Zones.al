namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Structure;

page 91063 "ocpfZones"
{
    PageType = API;
    Caption = 'Zones — areas within a location that uses directed put-away and pick, grouping bins of the same type and warehouse class. Zones are created from the location in Business Central; the API can update and delete them.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfZone';
    EntitySetName = 'ocpfZones';
    SourceTable = "Zone";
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
                    ToolTip = 'Specifies the location code of the zone.';
                    ApplicationArea = All;
                }
                field(code; Rec.Code)
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies the code of the zone.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the zone.';
                    ApplicationArea = All;
                }
                field(binTypeCode; Rec."Bin Type Code")
                {
                    Caption = 'Bin Type Code';
                    ToolTip = 'Specifies the bin type code for the zone. The bin type determines the inbound and outbound flow of items.';
                    ApplicationArea = All;
                }
                field(warehouseClassCode; Rec."Warehouse Class Code")
                {
                    Caption = 'Warehouse Class Code';
                    ToolTip = 'Specifies the warehouse class code of the zone. You can store items with the same warehouse class code in this zone.';
                    ApplicationArea = All;
                }
                field(specialEquipmentCode; Rec."Special Equipment Code")
                {
                    Caption = 'Special Equipment Code';
                    ToolTip = 'Specifies the code of the special equipment to be used when you work in this zone.';
                    ApplicationArea = All;
                }
                field(zoneRanking; Rec."Zone Ranking")
                {
                    Caption = 'Zone Ranking';
                    ToolTip = 'Specifies the ranking of the zone, which is copied to all bins created within the zone.';
                    ApplicationArea = All;
                }
                field(crossDockBinZone; Rec."Cross-Dock Bin Zone")
                {
                    Caption = 'Cross-Dock Bin Zone';
                    ToolTip = 'Specifies if this is a cross-dock zone.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
