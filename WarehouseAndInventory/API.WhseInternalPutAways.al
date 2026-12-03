namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.InternalDocument;

page 91052 "ocpfWhseInternalPutAways"
{
    PageType = API;
    Caption = 'Warehouse Internal Put-aways — internal documents that request put-away of items from a bin, outside any source document.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWhseInternalPutAway';
    EntitySetName = 'ocpfWhseInternalPutAways';
    SourceTable = "Whse. Internal Put-away Header";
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
                    ToolTip = 'Specifies the code of the location where the internal put-away is being performed.';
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
                    ToolTip = 'Specifies the no. series for this internal put-away header record.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies the comment for this internal put-away header record.';
                    ApplicationArea = All;
                }
                field(fromBinCode; Rec."From Bin Code")
                {
                    Caption = 'From Bin Code';
                    ToolTip = 'Specifies the bin from which the items to be put away should be taken.';
                    ApplicationArea = All;
                }
                field(fromZoneCode; Rec."From Zone Code")
                {
                    Caption = 'From Zone Code';
                    ToolTip = 'Specifies the zone from which the items to be put away should be taken.';
                    ApplicationArea = All;
                }
                field(dueDate; Rec."Due Date")
                {
                    Caption = 'Due Date';
                    ToolTip = 'Specifies the date when the warehouse activity must be completed.';
                    ApplicationArea = All;
                }
                field(documentStatus; Rec."Document Status")
                {
                    Caption = 'Document Status';
                    ToolTip = 'Specifies the status of the internal put-away.';
                    ApplicationArea = All;
                }
                field(sortingMethod; Rec."Sorting Method")
                {
                    Caption = 'Sorting Method';
                    ToolTip = 'Specifies the method by which the warehouse internal put-always are sorted.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the status of the internal put-away.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
