namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.InventoryDocument;

page 91056 "ocpfPostedInvtPutAways"
{
    PageType = API;
    Caption = 'Posted Inventory Put-aways — posted inventory put-aways at locations without directed put-away and pick. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPostedInvtPutAway';
    EntitySetName = 'ocpfPostedInvtPutAways';
    SourceTable = "Posted Invt. Put-away Header";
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
                    ToolTip = 'Specifies the code of the location in which the posted inventory put-away occurred.';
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
                field(registeringDate; Rec."Registering Date")
                {
                    Caption = 'Registering Date';
                    ToolTip = 'Specifies the date the line is registered.';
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
                    ToolTip = 'Specifies the comment for this posted inventory put-away record.';
                    ApplicationArea = All;
                }
                field(invtPutAwayNo; Rec."Invt. Put-away No.")
                {
                    Caption = 'Invt. Put-away No.';
                    ToolTip = 'Specifies the inventory put-away number from which the put-away was posted.';
                    ApplicationArea = All;
                }
                field(noPrinted; Rec."No. Printed")
                {
                    Caption = 'No. Printed';
                    ToolTip = 'Specifies how many times the document has been printed.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the posting date from the inventory put-away.';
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
                    ToolTip = 'Specifies the source type for this posted inventory put-away record.';
                    ApplicationArea = All;
                }
                field(sourceSubtype; Rec."Source Subtype")
                {
                    Caption = 'Source Subtype';
                    ToolTip = 'Specifies the source subtype for this posted inventory put-away record.';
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
                    ToolTip = 'Specifies the number or the code of the customer, vendor, location, item, family, or sales order linked to the posted inventory put-away.';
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
                    ToolTip = 'Specifies the date on which the receipt of the items on the posted inventory put-away was expected.';
                    ApplicationArea = All;
                }
                field(externalDocumentNo2; Rec."External Document No.2")
                {
                    Caption = 'External Document No.2';
                    ToolTip = 'Specifies an additional part of the document number that refers to the customer''s or vendor''s numbering system.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
