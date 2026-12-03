namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Projects.TimeSheet;

page 91018 "ocpfTimeSheetHeaderArchives"
{
    PageType = API;
    Caption = 'Time Sheet Header Archives — time sheets that were fully posted and moved to the archive. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfTimeSheetHeaderArchive';
    EntitySetName = 'ocpfTimeSheetHeaderArchives';
    SourceTable = "Time Sheet Header Archive";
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
                field(startingDate; Rec."Starting Date")
                {
                    Caption = 'Starting Date';
                    ToolTip = 'Specifies the start date for the archived time sheet.';
                    ApplicationArea = All;
                }
                field(endingDate; Rec."Ending Date")
                {
                    Caption = 'Ending Date';
                    ToolTip = 'Specifies the end date for an archived time sheet.';
                    ApplicationArea = All;
                }
                field(resourceNo; Rec."Resource No.")
                {
                    Caption = 'Resource No.';
                    ToolTip = 'Specifies the list of resource numbers associated with an archived time sheet.';
                    ApplicationArea = All;
                }
                field(ownerUserId; Rec."Owner User ID")
                {
                    Caption = 'Owner User ID';
                    ToolTip = 'Specifies the owner user id for this time sheet header archive record.';
                    ApplicationArea = All;
                }
                field(approverUserId; Rec."Approver User ID")
                {
                    Caption = 'Approver User ID';
                    ToolTip = 'Specifies the ID of the time sheet approver.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description for the time sheet.';
                    ApplicationArea = All;
                }
                field(unitOfMeasure; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                    ToolTip = 'Specifies the unit of measure for this time sheet header archive record.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the total number of hours that are registered on the time sheet.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies that a comment about this document has been entered.';
                    ApplicationArea = All;
                }
                field(statusFilter; Rec."Status Filter")
                {
                    Caption = 'Status Filter';
                    ToolTip = 'Specifies the status filter for this time sheet header archive record.';
                    ApplicationArea = All;
                }
                field(jobNoFilter; Rec."Job No. Filter")
                {
                    Caption = 'Project No. Filter';
                    ToolTip = 'Specifies the project no. filter for this time sheet header archive record.';
                    ApplicationArea = All;
                }
                field(jobTaskNoFilter; Rec."Job Task No. Filter")
                {
                    Caption = 'Project Task No. Filter';
                    ToolTip = 'Specifies the project task no. filter for this time sheet header archive record.';
                    ApplicationArea = All;
                }
                field(dateFilter; Rec."Date Filter")
                {
                    Caption = 'Date Filter';
                    ToolTip = 'Specifies the date filter for this time sheet header archive record.';
                    ApplicationArea = All;
                }
                field(postedFilter; Rec."Posted Filter")
                {
                    Caption = 'Posted Filter';
                    ToolTip = 'Specifies the posted filter for this time sheet header archive record.';
                    ApplicationArea = All;
                }
                field(typeFilter; Rec."Type Filter")
                {
                    Caption = 'Type Filter';
                    ToolTip = 'Specifies the type filter for this time sheet header archive record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
