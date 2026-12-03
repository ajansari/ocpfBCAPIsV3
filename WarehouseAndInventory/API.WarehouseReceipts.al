namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Document;

page 91040 "ocpfWarehouseReceipts"
{
    PageType = API;
    Caption = 'Warehouse Receipts — open warehouse receipt documents for inbound source documents (purchase orders, sales return orders, inbound transfers).';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWarehouseReceipt';
    EntitySetName = 'ocpfWarehouseReceipts';
    SourceTable = "Warehouse Receipt Header";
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
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the code of the location in which the items are being received.';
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
                field(sortingMethod; Rec."Sorting Method")
                {
                    Caption = 'Sorting Method';
                    ToolTip = 'Specifies the method by which the receipts are sorted.';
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
                    ToolTip = 'Specifies the zone in which the items are being received if you are using directed put-away and pick.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the bin where the items are picked or put away.';
                    ApplicationArea = All;
                }
                field(documentStatus; Rec."Document Status")
                {
                    Caption = 'Document Status';
                    ToolTip = 'Specifies the status of the warehouse receipt.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies the comment for this warehouse receipt header record.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the posting date of the warehouse receipt.';
                    ApplicationArea = All;
                }
                field(vendorShipmentNo; Rec."Vendor Shipment No.")
                {
                    Caption = 'Vendor Shipment No.';
                    ToolTip = 'Specifies the vendor''s shipment number. It is inserted in the corresponding field on the source document during posting.';
                    ApplicationArea = All;
                }
                field(crossDockZoneCode; Rec."Cross-Dock Zone Code")
                {
                    Caption = 'Cross-Dock Zone Code';
                    ToolTip = 'Specifies the cross-dock zone code for this warehouse receipt header record.';
                    ApplicationArea = All;
                }
                field(crossDockBinCode; Rec."Cross-Dock Bin Code")
                {
                    Caption = 'Cross-Dock Bin Code';
                    ToolTip = 'Specifies the cross-dock bin code for this warehouse receipt header record.';
                    ApplicationArea = All;
                }
                field(createPostedHeader; Rec."Create Posted Header")
                {
                    Caption = 'Create Posted Header';
                    ToolTip = 'Specifies the create posted header for this warehouse receipt header record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(receivingNo; Rec."Receiving No.")
                {
                    Caption = 'Receiving No.';
                    ToolTip = 'Specifies the receiving no. for this warehouse receipt header record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(lastReceivingNo; Rec."Last Receiving No.")
                {
                    Caption = 'Last Receiving No.';
                    ToolTip = 'Specifies the last receiving no. for this warehouse receipt header record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(receivingNoSeries; Rec."Receiving No. Series")
                {
                    Caption = 'Receiving No. Series';
                    ToolTip = 'Specifies the receiving no. series for this warehouse receipt header record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
