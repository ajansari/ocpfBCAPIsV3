namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.History;

page 91042 "ocpfPostedWhseReceipts"
{
    PageType = API;
    Caption = 'Posted Warehouse Receipts — posted warehouse receipt documents. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPostedWhseReceipt';
    EntitySetName = 'ocpfPostedWhseReceipts';
    SourceTable = "Posted Whse. Receipt Header";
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
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the code of the location where the items were received.';
                    ApplicationArea = All;
                }
                field(assignedUserId; Rec."Assigned User ID")
                {
                    Caption = 'Assigned User ID';
                    ToolTip = 'Specifies the ID of the user who is responsible for the document.';
                    ApplicationArea = All;
                }
                field(assignmentDate; Rec."Assignment Date")
                {
                    Caption = 'Assignment Date';
                    ToolTip = 'Specifies the date when the user was assigned the activity.';
                    ApplicationArea = All;
                }
                field(assignmentTime; Rec."Assignment Time")
                {
                    Caption = 'Assignment Time';
                    ToolTip = 'Specifies the time when the user was assigned the activity.';
                    ApplicationArea = All;
                }
                field(noSeries; Rec."No. Series")
                {
                    Caption = 'No. Series';
                    ToolTip = 'Specifies the number series from which entry or record numbers are assigned to new entries or records.';
                    ApplicationArea = All;
                }
                field(zoneCode; Rec."Zone Code")
                {
                    Caption = 'Zone Code';
                    ToolTip = 'Specifies the code of the zone on this posted receipt header.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the bin where the items are picked or put away.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies the comment for this posted warehouse receipt record.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the posting date of the receipt.';
                    ApplicationArea = All;
                }
                field(vendorShipmentNo; Rec."Vendor Shipment No.")
                {
                    Caption = 'Vendor Shipment No.';
                    ToolTip = 'Specifies the vendor''s shipment number. It is inserted in the corresponding field on the source document during posting.';
                    ApplicationArea = All;
                }
                field(whseReceiptNo; Rec."Whse. Receipt No.")
                {
                    Caption = 'Whse. Receipt No.';
                    ToolTip = 'Specifies the number of the warehouse receipt that the posted warehouse receipt concerns.';
                    ApplicationArea = All;
                }
                field(documentStatus; Rec."Document Status")
                {
                    Caption = 'Document Status';
                    ToolTip = 'Specifies the status of the posted warehouse receipt.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
