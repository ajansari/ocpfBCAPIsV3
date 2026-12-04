namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Item.Substitution;

page 91091 "ocpfItemSubstitutions"
{
    PageType = API;
    Caption = 'Item Substitutions — items (or nonstock items) that can be sold instead of another item, and whether the substitution works both ways.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfItemSubstitution';
    EntitySetName = 'ocpfItemSubstitutions';
    SourceTable = "Item Substitution";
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
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the type for this item substitution record.';
                    ApplicationArea = All;
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the no. for this item substitution record.';
                    ApplicationArea = All;
                }
                field(substituteType; Rec."Substitute Type")
                {
                    Caption = 'Substitute Type';
                    ToolTip = 'Specifies the type of the item that can be used as a substitute.';
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = All;
                }
                field(substituteNo; Rec."Substitute No.")
                {
                    Caption = 'Substitute No.';
                    ToolTip = 'Specifies the number of the item that can be used as a substitute in case the original item is unavailable.';
                    ApplicationArea = All;
                }
                field(substituteVariantCode; Rec."Substitute Variant Code")
                {
                    Caption = 'Substitute Variant Code';
                    ToolTip = 'Specifies the code of the variant that can be used as a substitute.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the substitute item.';
                    ApplicationArea = All;
                }
                field(inventory; Rec.Inventory)
                {
                    Caption = 'Inventory';
                    ToolTip = 'Specifies how many units (such as pieces, boxes, or cans) of the item are available.';
                    ApplicationArea = All;
                }
                field(interchangeable; Rec.Interchangeable)
                {
                    Caption = 'Interchangeable';
                    ToolTip = 'Specifies that the item and the substitute item are interchangeable.';
                    ApplicationArea = All;
                }
                field(condition; Rec.Condition)
                {
                    Caption = 'Condition';
                    ToolTip = 'Specifies that a condition exists for this substitution.';
                    ApplicationArea = All;
                }
                field(locationFilter; Rec."Location Filter")
                {
                    Caption = 'Location Filter';
                    ToolTip = 'Specifies the location filter for this item substitution record.';
                    ApplicationArea = All;
                }
                field(subItemNo; Rec."Sub. Item No.")
                {
                    Caption = 'Sub. Item No.';
                    ToolTip = 'Specifies the item number of the catalog substitute item.';
                    ApplicationArea = All;
                }
                field(relationsLevel; Rec."Relations Level")
                {
                    Caption = 'Relations Level';
                    ToolTip = 'Specifies the priority level of this substitute item.';
                    ApplicationArea = All;
                }
                field(quantityAvailOnShptDate; Rec."Quantity Avail. on Shpt. Date")
                {
                    Caption = 'Quantity Avail. on Shpt. Date';
                    ToolTip = 'Specifies the substitute item quantity available on the shipment date.';
                    ApplicationArea = All;
                }
                field(shipmentDate; Rec."Shipment Date")
                {
                    Caption = 'Shipment Date';
                    ToolTip = 'Specifies when items on the document are shipped or were shipped. A shipment date is usually calculated from a requested delivery date plus lead time.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
