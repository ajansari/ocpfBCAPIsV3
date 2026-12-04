namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Tracking;

page 91086 "ocpfPackageNumbers"
{
    PageType = API;
    Caption = 'Package No. Information — per item, variant and package number: description, country/region of origin, tariff number, blocking, and the computed inventory and expiration date.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPackageNumber';
    EntitySetName = 'ocpfPackageNumbers';
    SourceTable = "Package No. Information";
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
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = All;
                }
                field(packageNo; Rec."Package No.")
                {
                    Caption = 'Package No.';
                    ToolTip = 'Specifies the customs declaration number.';
                    ApplicationArea = All;
                }
                field(countryRegionCode; Rec."Country/Region Code")
                {
                    Caption = 'Country/Region Code';
                    ToolTip = 'Specifies the country/region of the address.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description associated with this line.';
                    ApplicationArea = All;
                }
                field(certificateNumber; Rec."Certificate Number")
                {
                    Caption = 'Certificate Number';
                    ToolTip = 'Specifies the number provided by the supplier to indicate that the batch or lot meets the specified requirements.';
                    ApplicationArea = All;
                }
                field(blocked; Rec.Blocked)
                {
                    Caption = 'Blocked';
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example a customer that is declared insolvent or an item that is placed in quarantine.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies the comment associated with this line.';
                    ApplicationArea = All;
                }
                field(inventory; Rec.Inventory)
                {
                    Caption = 'Inventory';
                    ToolTip = 'Specifies the quantity on inventory with this line.';
                    ApplicationArea = All;
                }
                field(dateFilter; Rec."Date Filter")
                {
                    Caption = 'Date Filter';
                    ToolTip = 'Specifies the date filter for this package no. information record.';
                    ApplicationArea = All;
                }
                field(locationFilter; Rec."Location Filter")
                {
                    Caption = 'Location Filter';
                    ToolTip = 'Specifies the location filter for this package no. information record.';
                    ApplicationArea = All;
                }
                field(binFilter; Rec."Bin Filter")
                {
                    Caption = 'Bin Filter';
                    ToolTip = 'Specifies the bin filter for this package no. information record.';
                    ApplicationArea = All;
                }
                field(expiredInventory; Rec."Expired Inventory")
                {
                    Caption = 'Expired Inventory';
                    ToolTip = 'Specifies the inventory of the lot number with an expiration date before the posting date on the associated document.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
