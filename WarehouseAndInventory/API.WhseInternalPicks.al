namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.InternalDocument;

page 91054 "ocpfWhseInternalPicks"
{
    PageType = API;
    Caption = 'Warehouse Internal Picks — internal documents that request a pick to a bin, outside any source document.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWhseInternalPick';
    EntitySetName = 'ocpfWhseInternalPicks';
    SourceTable = "Whse. Internal Pick Header";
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
                    ToolTip = 'Specifies the code of the location where the internal pick is being performed.';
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
                    ToolTip = 'Specifies the method by which the warehouse internal pick lines are sorted.';
                    ApplicationArea = All;
                }
                field(noSeries; Rec."No. Series")
                {
                    Caption = 'No. Series';
                    ToolTip = 'Specifies the no. series for this internal pick header record.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies the comment for this internal pick header record.';
                    ApplicationArea = All;
                }
                field(toBinCode; Rec."To Bin Code")
                {
                    Caption = 'To Bin Code';
                    ToolTip = 'Specifies the bin in which you want the items to be placed when they are picked.';
                    ApplicationArea = All;
                }
                field(toZoneCode; Rec."To Zone Code")
                {
                    Caption = 'To Zone Code';
                    ToolTip = 'Specifies the zone in which you want the items to be placed when they are picked.';
                    ApplicationArea = All;
                }
                field(documentStatus; Rec."Document Status")
                {
                    Caption = 'Document Status';
                    ToolTip = 'Specifies the document status of the internal pick.';
                    ApplicationArea = All;
                }
                field(dueDate; Rec."Due Date")
                {
                    Caption = 'Due Date';
                    ToolTip = 'Specifies the date when the warehouse activity must be completed.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies whether the internal pick is open or released.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
