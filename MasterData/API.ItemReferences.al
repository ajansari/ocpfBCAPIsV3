namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Item.Catalog;

page 91090 "ocpfItemReferences"
{
    PageType = API;
    Caption = 'Item References — customer, vendor, barcode and other reference numbers for items, per variant and unit of measure.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfItemReference';
    EntitySetName = 'ocpfItemReferences';
    SourceTable = "Item Reference";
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
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the number on the item card from which you opened the Item Reference Entries window.';
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = All;
                }
                field(unitOfMeasure; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                    ToolTip = 'Specifies the name of the item or resource''s unit of measure, such as piece or hour.';
                    ApplicationArea = All;
                }
                field(referenceType; Rec."Reference Type")
                {
                    Caption = 'Reference Type';
                    ToolTip = 'Specifies the type of the reference entry.';
                    ApplicationArea = All;
                }
                field(referenceTypeNo; Rec."Reference Type No.")
                {
                    Caption = 'Reference Type No.';
                    ToolTip = 'Specifies a customer number, a vendor number, or a bar code, depending on what you have selected in the Type field.';
                    ApplicationArea = All;
                }
                field(referenceNo; Rec."Reference No.")
                {
                    Caption = 'Reference No.';
                    ToolTip = 'Specifies the referenced item number. If you enter a reference between yours and your vendor''s or customer''s item number, then this number will override the standard item number when you enter the reference number on a sales or purchase document.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the item linked to this reference. It will override the standard description when entered on an order.';
                    ApplicationArea = All;
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                    ToolTip = 'Specifies an additional description of the item linked to this reference.';
                    ApplicationArea = All;
                }
                field(startingDate; Rec."Starting Date")
                {
                    Caption = 'Starting Date';
                    ToolTip = 'Specifies the first day from when the item reference is valid.';
                    ApplicationArea = All;
                }
                field(endingDate; Rec."Ending Date")
                {
                    Caption = 'Ending Date';
                    ToolTip = 'Specifies the last day from when the item reference is valid.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
