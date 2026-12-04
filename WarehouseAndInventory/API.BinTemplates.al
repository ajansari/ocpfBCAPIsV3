namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Structure;

page 91079 "ocpfBinTemplates"
{
    PageType = API;
    Caption = 'Bin Templates — default values (location, zone, bin type, warehouse class, special equipment, ranking, blocking) used when bins are created in bulk.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfBinTemplate';
    EntitySetName = 'ocpfBinTemplates';
    SourceTable = "Bin Template";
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
                field(code; Rec.Code)
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies a code for the bin template.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description for the bin creation template.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location code that will apply to all the bins set up with this bin template.';
                    ApplicationArea = All;
                }
                field(binDescription; Rec."Bin Description")
                {
                    Caption = 'Bin Description';
                    ToolTip = 'Specifies a description of the bins that are set up using the bin template.';
                    ApplicationArea = All;
                }
                field(zoneCode; Rec."Zone Code")
                {
                    Caption = 'Zone Code';
                    ToolTip = 'Specifies the code of the zone where the bins created by this template are located.';
                    ApplicationArea = All;
                }
                field(binTypeCode; Rec."Bin Type Code")
                {
                    Caption = 'Bin Type Code';
                    ToolTip = 'Specifies a bin type code that will be copied to all bins created using the template.';
                    ApplicationArea = All;
                }
                field(warehouseClassCode; Rec."Warehouse Class Code")
                {
                    Caption = 'Warehouse Class Code';
                    ToolTip = 'Specifies a warehouse class code that will be copied to all bins created using the template.';
                    ApplicationArea = All;
                }
                field(blockMovement; Rec."Block Movement")
                {
                    Caption = 'Block Movement';
                    ToolTip = 'Specifies how the movement of a particular item, or bin content, into or out of this bin, is blocked.';
                    ApplicationArea = All;
                }
                field(specialEquipmentCode; Rec."Special Equipment Code")
                {
                    Caption = 'Special Equipment Code';
                    ToolTip = 'Specifies a special equipment code that will be copied to all bins created using the template.';
                    ApplicationArea = All;
                }
                field(binRanking; Rec."Bin Ranking")
                {
                    Caption = 'Bin Ranking';
                    ToolTip = 'Specifies the bin ranking that will be copied to all bins created using the template.';
                    ApplicationArea = All;
                }
                field(maximumCubage; Rec."Maximum Cubage")
                {
                    Caption = 'Maximum Cubage';
                    ToolTip = 'Specifies the maximum cubage that will be copied to all bins that are created using the template.';
                    ApplicationArea = All;
                }
                field(maximumWeight; Rec."Maximum Weight")
                {
                    Caption = 'Maximum Weight';
                    ToolTip = 'Specifies the maximum weight that will be copied to all bins that are created using the template.';
                    ApplicationArea = All;
                }
                field(dedicated; Rec.Dedicated)
                {
                    Caption = 'Dedicated';
                    ToolTip = 'Specifies the dedicated for this bin template record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
