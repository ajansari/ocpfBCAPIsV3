namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Projects.TimeSheet;

page 91019 "ocpfTimeSheetLineArchives"
{
    PageType = API;
    Caption = 'Time Sheet Line Archives — the lines of archived time sheets. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfTimeSheetLineArchive';
    EntitySetName = 'ocpfTimeSheetLineArchives';
    SourceTable = "Time Sheet Line Archive";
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
                field(timeSheetNo; Rec."Time Sheet No.")
                {
                    Caption = 'Time Sheet No.';
                    ToolTip = 'Specifies the number of the time sheet.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this time sheet line archive record.';
                    ApplicationArea = All;
                }
                field(timeSheetStartingDate; Rec."Time Sheet Starting Date")
                {
                    Caption = 'Time Sheet Starting Date';
                    ToolTip = 'Specifies the starting date for a time sheet.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies information about the type of resource that the time sheet line applies to.';
                    ApplicationArea = All;
                }
                field(jobNo; Rec."Job No.")
                {
                    Caption = 'Project No.';
                    ToolTip = 'Specifies the number for the project that is associated with the time sheet line.';
                    ApplicationArea = All;
                }
                field(jobTaskNo; Rec."Job Task No.")
                {
                    Caption = 'Project Task No.';
                    ToolTip = 'Specifies the number of the related project task.';
                    ApplicationArea = All;
                }
                field(causeOfAbsenceCode; Rec."Cause of Absence Code")
                {
                    Caption = 'Cause of Absence Code';
                    ToolTip = 'Specifies the codes that you can use to describe the type of absence from work.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the archived time sheet line.';
                    ApplicationArea = All;
                }
                field(workTypeCode; Rec."Work Type Code")
                {
                    Caption = 'Work Type Code';
                    ToolTip = 'Specifies which work type the resource applies to. Prices are updated based on this entry.';
                    ApplicationArea = All;
                }
                field(approverId; Rec."Approver ID")
                {
                    Caption = 'Approver ID';
                    ToolTip = 'Specifies the approver id for this time sheet line archive record.';
                    ApplicationArea = All;
                }
                field(serviceOrderNo; Rec."Service Order No.")
                {
                    Caption = 'Service Order No.';
                    ToolTip = 'Specifies the service order number that is associated with the time sheet line.';
                    ApplicationArea = All;
                }
                field(totalQuantity; Rec."Total Quantity")
                {
                    Caption = 'Total Quantity';
                    ToolTip = 'Specifies the total number of hours that have been entered on an archived time sheet.';
                    ApplicationArea = All;
                }
                field(chargeable; Rec.Chargeable)
                {
                    Caption = 'Chargeable';
                    ToolTip = 'Specifies whether the time associated with an archived time sheet is chargeable.';
                    ApplicationArea = All;
                }
                field(assemblyOrderNo; Rec."Assembly Order No.")
                {
                    Caption = 'Assembly Order No.';
                    ToolTip = 'Specifies the assembly order number that is associated with the time sheet line.';
                    ApplicationArea = All;
                }
                field(assemblyOrderLineNo; Rec."Assembly Order Line No.")
                {
                    Caption = 'Assembly Order Line No.';
                    ToolTip = 'Specifies the assembly order line no. for this time sheet line archive record.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies information about the status of an archived time sheet.';
                    ApplicationArea = All;
                }
                field(approvedBy; Rec."Approved By")
                {
                    Caption = 'Approved By';
                    ToolTip = 'Specifies the approved by for this time sheet line archive record.';
                    ApplicationArea = All;
                }
                field(approvalDate; Rec."Approval Date")
                {
                    Caption = 'Approval Date';
                    ToolTip = 'Specifies the approval date for this time sheet line archive record.';
                    ApplicationArea = All;
                }
                field(posted; Rec.Posted)
                {
                    Caption = 'Posted';
                    ToolTip = 'Specifies whether a time sheet line has been posted completely.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies that a comment about this document has been entered.';
                    ApplicationArea = All;
                }
                field(serviceOrderLineNo; Rec."Service Order Line No.")
                {
                    Caption = 'Service Order Line No.';
                    ToolTip = 'Specifies the service order line no. for this time sheet line archive record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
