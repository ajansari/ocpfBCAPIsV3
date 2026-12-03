namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Activity.History;

page 91050 "ocpfRegWhseActivityHeaders"
{
    PageType = API;
    Caption = 'Registered Warehouse Activity Headers — registered warehouse put-aways, picks and movements. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfRegWhseActivityHeader';
    EntitySetName = 'ocpfRegWhseActivityHeaders';
    SourceTable = "Registered Whse. Activity Hdr.";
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
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the type of activity that the warehouse performed on the lines attached to the header, such as put-away, pick or movement.';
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
                    ToolTip = 'Specifies the code of the location in which the registered warehouse activity occurred.';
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
                    ToolTip = 'Specifies the method by which the lines were sorted on the warehouse header, such as by item, or bin code.';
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
                    ToolTip = 'Specifies the comment for this registered warehouse activity header record.';
                    ApplicationArea = All;
                }
                field(whseActivityNo; Rec."Whse. Activity No.")
                {
                    Caption = 'Whse. Activity No.';
                    ToolTip = 'Specifies the warehouse activity number from which the activity was registered.';
                    ApplicationArea = All;
                }
                field(noPrinted; Rec."No. Printed")
                {
                    Caption = 'No. Printed';
                    ToolTip = 'Specifies how many times the document has been printed.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
