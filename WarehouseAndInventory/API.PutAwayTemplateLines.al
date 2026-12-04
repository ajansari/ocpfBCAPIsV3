namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Activity;

page 91081 "ocpfPutAwayTemplateLines"
{
    PageType = API;
    Caption = 'Put-away Template Lines — the ordered rules of each put-away template (fixed bin, floating bin, same item, unit of measure match, empty bin, and so on).';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPutAwayTemplateLine';
    EntitySetName = 'ocpfPutAwayTemplateLines';
    SourceTable = "Put-away Template Line";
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
                field(putAwayTemplateCode; Rec."Put-away Template Code")
                {
                    Caption = 'Put-away Template Code';
                    ToolTip = 'Specifies the put-away template code for this put-away template line record.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this put-away template line record.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the set of criteria that is on the put-away template line.';
                    ApplicationArea = All;
                }
                field(findFixedBin; Rec."Find Fixed Bin")
                {
                    Caption = 'Find Fixed Bin';
                    ToolTip = 'Specifies that you must put items in a particular bin. You define the bin by choosing the item on a line on the Bin Contents page and selecting the Fixed checkbox. If you haven''t specified a fixed bin for items, choose the Find Floating Bin checkbox.';
                    ApplicationArea = All;
                }
                field(findFloatingBin; Rec."Find Floating Bin")
                {
                    Caption = 'Find Floating Bin';
                    ToolTip = 'Specifies that you must put items in a bin that is not specifically tied to any particular item. A bin is considered floating when there are no lines in the Bin Contents page where the Fixed, Default, or Dedicated checkbox is selected.';
                    ApplicationArea = All;
                }
                field(findSameItem; Rec."Find Same Item")
                {
                    Caption = 'Find Same Item';
                    ToolTip = 'Specifies that you must put items in bins that already contain the same item. You define the bin for an item by choosing the item on a line on the Bin Contents page. This setting doesn''t consider the quantity that''s currently in the bin.';
                    ApplicationArea = All;
                }
                field(findUnitOfMeasureMatch; Rec."Find Unit of Measure Match")
                {
                    Caption = 'Find Unit of Measure Match';
                    ToolTip = 'Specifies that you must put items in bins that have the same unit of measure as the item. You define the unit of measure for a bin on the Bin Contents page. To use this option, the bin must be assigned to a location where Directed Put-Away and Pick is enabled.';
                    ApplicationArea = All;
                }
                field(findBinWLessThanMinQty; Rec."Find Bin w. Less than Min. Qty")
                {
                    Caption = 'Find Bin w. Less than Min. Qty';
                    ToolTip = 'Specifies that you must put items in bins that are currently below their minimum quantity of items. You define a minimum quantity for bins on the Bin Contents page.';
                    ApplicationArea = All;
                }
                field(findEmptyBin; Rec."Find Empty Bin")
                {
                    Caption = 'Find Empty Bin';
                    ToolTip = 'Specifies that an empty bin must be used in the put-away process.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
