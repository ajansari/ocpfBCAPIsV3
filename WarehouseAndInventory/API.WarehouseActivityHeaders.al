namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Activity;

page 91048 "ocpfWarehouseActivityHeaders"
{
    PageType = API;
    Caption = 'Warehouse Activity Headers — open put-aways, picks and movements, both warehouse and inventory (the type field tells them apart). Activities are created by Business Central actions; the API can update and delete them but not insert them.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWarehouseActivityHeader';
    EntitySetName = 'ocpfWarehouseActivityHeaders';
    SourceTable = "Warehouse Activity Header";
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
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the type of activity, such as Put-away, that the warehouse performs on the lines that are attached to the header.';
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
                    ToolTip = 'Specifies the code for the location where the warehouse activity takes place.';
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
                    ToolTip = 'Specifies the method by which the lines are sorted on the warehouse header, such as Item or Document.';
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
                    ToolTip = 'Specifies the comment for this warehouse activity header record.';
                    ApplicationArea = All;
                }
                field(noPrinted; Rec."No. Printed")
                {
                    Caption = 'No. Printed';
                    ToolTip = 'Specifies how many times the document has been printed.';
                    ApplicationArea = All;
                }
                field(noOfLines; Rec."No. of Lines")
                {
                    Caption = 'No. of Lines';
                    ToolTip = 'Specifies the number of lines in the warehouse activity document.';
                    ApplicationArea = All;
                }
                field(sourceTypeFilter; Rec."Source Type Filter")
                {
                    Caption = 'Source Type Filter';
                    ToolTip = 'Specifies the source type filter for this warehouse activity header record.';
                    ApplicationArea = All;
                }
                field(sourceSubtypeFilter; Rec."Source Subtype Filter")
                {
                    Caption = 'Source Subtype Filter';
                    ToolTip = 'Specifies the source subtype filter for this warehouse activity header record.';
                    ApplicationArea = All;
                }
                field(sourceNoFilter; Rec."Source No. Filter")
                {
                    Caption = 'Source No. Filter';
                    ToolTip = 'Specifies the source no. filter for this warehouse activity header record.';
                    ApplicationArea = All;
                }
                field(locationFilter; Rec."Location Filter")
                {
                    Caption = 'Location Filter';
                    ToolTip = 'Specifies the location filter for this warehouse activity header record.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the date when the warehouse activity should be recorded as being posted.';
                    ApplicationArea = All;
                }
                field(registeringNo; Rec."Registering No.")
                {
                    Caption = 'Registering No.';
                    ToolTip = 'Specifies the registering no. for this warehouse activity header record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(lastRegisteringNo; Rec."Last Registering No.")
                {
                    Caption = 'Last Registering No.';
                    ToolTip = 'Specifies the last registering no. for this warehouse activity header record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(registeringNoSeries; Rec."Registering No. Series")
                {
                    Caption = 'Registering No. Series';
                    ToolTip = 'Specifies the registering no. series for this warehouse activity header record.';
                    ApplicationArea = All;
                }
                field(dateOfLastPrinting; Rec."Date of Last Printing")
                {
                    Caption = 'Date of Last Printing';
                    ToolTip = 'Specifies the date of last printing for this warehouse activity header record.';
                    ApplicationArea = All;
                }
                field(timeOfLastPrinting; Rec."Time of Last Printing")
                {
                    Caption = 'Time of Last Printing';
                    ToolTip = 'Specifies the time of last printing for this warehouse activity header record.';
                    ApplicationArea = All;
                }
                field(breakbulkFilter; Rec."Breakbulk Filter")
                {
                    Caption = 'Breakbulk Filter';
                    ToolTip = 'Specifies that the intermediate Take and Place lines will not show as put-away, pick, or movement lines, when the quantity in the larger unit of measure is being put-away, picked or moved completely.';
                    ApplicationArea = All;
                }
                field(sourceNo; Rec."Source No.")
                {
                    Caption = 'Source No.';
                    ToolTip = 'Specifies the number of the source document that the entry originates from.';
                    ApplicationArea = All;
                }
                field(sourceDocument; Rec."Source Document")
                {
                    Caption = 'Source Document';
                    ToolTip = 'Specifies the type of document that the line relates to.';
                    ApplicationArea = All;
                }
                field(sourceType; Rec."Source Type")
                {
                    Caption = 'Source Type';
                    ToolTip = 'Specifies the source type for this warehouse activity header record.';
                    ApplicationArea = All;
                }
                field(sourceSubtype; Rec."Source Subtype")
                {
                    Caption = 'Source Subtype';
                    ToolTip = 'Specifies the source subtype for this warehouse activity header record.';
                    ApplicationArea = All;
                }
                field(destinationType; Rec."Destination Type")
                {
                    Caption = 'Destination Type';
                    ToolTip = 'Specifies information about the type of destination, such as customer or vendor, associated with the warehouse activity.';
                    ApplicationArea = All;
                }
                field(destinationNo; Rec."Destination No.")
                {
                    Caption = 'Destination No.';
                    ToolTip = 'Specifies the number or the code of the customer or vendor that the line is linked to.';
                    ApplicationArea = All;
                }
                field(externalDocumentNo; Rec."External Document No.")
                {
                    Caption = 'External Document No.';
                    ToolTip = 'Specifies a document number that refers to the customer''s or vendor''s numbering system.';
                    ApplicationArea = All;
                }
                field(expectedReceiptDate; Rec."Expected Receipt Date")
                {
                    Caption = 'Expected Receipt Date';
                    ToolTip = 'Specifies the date you expect the items to be available in your warehouse. If you leave the field blank, it will be calculated as follows: Planned Receipt Date + Safety Lead Time + Inbound Warehouse Handling Time = Expected Receipt Date.';
                    ApplicationArea = All;
                }
                field(shipmentDate; Rec."Shipment Date")
                {
                    Caption = 'Shipment Date';
                    ToolTip = 'Specifies when items on the document are shipped or were shipped. A shipment date is usually calculated from a requested delivery date plus lead time.';
                    ApplicationArea = All;
                }
                field(externalDocumentNo2; Rec."External Document No.2")
                {
                    Caption = 'External Document No.2';
                    ToolTip = 'Specifies an additional part of the document number that refers to the customer''s or vendor''s numbering system.';
                    ApplicationArea = All;
                }
                field(doNotFillQtyToHandle; Rec."Do Not Fill Qty. to Handle")
                {
                    Caption = 'Do Not Fill Qty. to Handle';
                    ToolTip = 'Specifies the do not fill qty. to handle for this warehouse activity header record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
