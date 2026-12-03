namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Document;

page 91044 "ocpfWarehouseShipments"
{
    PageType = API;
    Caption = 'Warehouse Shipments — open warehouse shipment documents for outbound source documents (sales orders, purchase return orders, outbound transfers).';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWarehouseShipment';
    EntitySetName = 'ocpfWarehouseShipments';
    SourceTable = "Warehouse Shipment Header";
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
                    ToolTip = 'Specifies the code of the location from which the items are being shipped.';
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
                    ToolTip = 'Specifies the method by which the shipments are sorted.';
                    ApplicationArea = All;
                }
                field(noSeries; Rec."No. Series")
                {
                    Caption = 'No. Series';
                    ToolTip = 'Specifies the number series from which entry or record numbers are assigned to new entries or records.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies the comment for this warehouse shipment header record.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the bin where the items are picked or put away.';
                    ApplicationArea = All;
                }
                field(zoneCode; Rec."Zone Code")
                {
                    Caption = 'Zone Code';
                    ToolTip = 'Specifies the code of the zone on this shipment header.';
                    ApplicationArea = All;
                }
                field(documentStatus; Rec."Document Status")
                {
                    Caption = 'Document Status';
                    ToolTip = 'Specifies the progress level of warehouse handling on lines in the warehouse shipment.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies a posting date. If you enter a date, the posting date of the source documents is updated during posting.';
                    ApplicationArea = All;
                }
                field(shippingAgentCode; Rec."Shipping Agent Code")
                {
                    Caption = 'Shipping Agent Code';
                    ToolTip = 'Specifies the code for the shipping agent who is transporting the items. This value is not carried over from the source documents because one warehouse shipment can contain lines from many source documents. If you enter a value, the source document will be updated during posting. If this field is blank, the original shipping agent of the source document is used.';
                    ApplicationArea = All;
                }
                field(shippingAgentServiceCode; Rec."Shipping Agent Service Code")
                {
                    Caption = 'Shipping Agent Service Code';
                    ToolTip = 'Specifies the code for the service, such as a one-day delivery, that is offered by the shipping agent. This value is not carried over from the source documents because one warehouse shipment can contain lines from many source documents. If you enter a value, the source document will be updated during posting. If this field is blank, the original shipping agent service of the source document is used.';
                    ApplicationArea = All;
                }
                field(shipmentMethodCode; Rec."Shipment Method Code")
                {
                    Caption = 'Shipment Method Code';
                    ToolTip = 'Specifies the delivery conditions of the related shipment, such as free on board (FOB). This value is not carried over from the source documents because one warehouse shipment can contain lines from many source documents. If you enter a code, the source document will be updated during posting. If this field is blank, the original shipment method of the source document is used.';
                    ApplicationArea = All;
                }
                field(shipmentDate; Rec."Shipment Date")
                {
                    Caption = 'Shipment Date';
                    ToolTip = 'Specifies the shipment date of the warehouse shipment. If you enter a date, the source document will be updated during posting. If this field is blank, the original shipment date of the source document is used.';
                    ApplicationArea = All;
                }
                field(completelyPicked; Rec."Completely Picked")
                {
                    Caption = 'Completely Picked';
                    ToolTip = 'Specifies whether all items on the warehouse shipment have been completely picked.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the status of the shipment and is filled in by the program.';
                    ApplicationArea = All;
                }
                field(externalDocumentNo; Rec."External Document No.")
                {
                    Caption = 'External Document No.';
                    ToolTip = 'Specifies a document number that refers to the customer''s or vendor''s numbering system. If you enter a value, the source document will be updated during posting. If this field is blank, the original document number is used.';
                    ApplicationArea = All;
                }
                field(createPostedHeader; Rec."Create Posted Header")
                {
                    Caption = 'Create Posted Header';
                    ToolTip = 'Specifies the create posted header for this warehouse shipment header record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(shippingNo; Rec."Shipping No.")
                {
                    Caption = 'Shipping No.';
                    ToolTip = 'Specifies the shipping no. for this warehouse shipment header record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(lastShippingNo; Rec."Last Shipping No.")
                {
                    Caption = 'Last Shipping No.';
                    ToolTip = 'Specifies the last shipping no. for this warehouse shipment header record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(shippingNoSeries; Rec."Shipping No. Series")
                {
                    Caption = 'Shipping No. Series';
                    ToolTip = 'Specifies the shipping no. series for this warehouse shipment header record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
