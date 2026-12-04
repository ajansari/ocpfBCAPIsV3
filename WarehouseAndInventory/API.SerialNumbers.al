namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Tracking;

page 91085 "ocpfSerialNumbers"
{
    PageType = API;
    Caption = 'Serial No. Information — per item, variant and serial number: description, blocking, and the computed inventory and expiration date.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfSerialNumber';
    EntitySetName = 'ocpfSerialNumbers';
    SourceTable = "Serial No. Information";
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
                    ToolTip = 'Specifies the number that is copied from the Tracking Specification table, when a serial number information record is created.';
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = All;
                }
                field(serialNo; Rec."Serial No.")
                {
                    Caption = 'Serial No.';
                    ToolTip = 'Specifies this number from the Tracking Specification table when a serial number information record is created.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the serial no. information record.';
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
                    ToolTip = 'Specifies that a comment has been recorded for the serial number.';
                    ApplicationArea = All;
                }
                field(inventory; Rec.Inventory)
                {
                    Caption = 'Inventory';
                    ToolTip = 'Specifies the inventory quantity of the specified serial number.';
                    ApplicationArea = All;
                }
                field(dateFilter; Rec."Date Filter")
                {
                    Caption = 'Date Filter';
                    ToolTip = 'Specifies the date filter for this serial no. information record.';
                    ApplicationArea = All;
                }
                field(locationFilter; Rec."Location Filter")
                {
                    Caption = 'Location Filter';
                    ToolTip = 'Specifies the location filter for this serial no. information record.';
                    ApplicationArea = All;
                }
                field(binFilter; Rec."Bin Filter")
                {
                    Caption = 'Bin Filter';
                    ToolTip = 'Specifies the bin filter for this serial no. information record.';
                    ApplicationArea = All;
                }
                field(expiredInventory; Rec."Expired Inventory")
                {
                    Caption = 'Expired Inventory';
                    ToolTip = 'Specifies the inventory of the serial number with an expiration date before the posting date on the associated document.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
