namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Projects.TimeSheet;

page 91014 "ocpfTimeSheetLines"
{
    PageType = API;
    Caption = 'Time Sheet Lines — the lines of a time sheet: what the time was spent on (resource, project task, absence, service order or assembly order), its work type, and its approval status. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfTimeSheetLine';
    EntitySetName = 'ocpfTimeSheetLines';
    SourceTable = "Time Sheet Line";
    ODataKeyFields = SystemId;
    Editable = false;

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
                    ToolTip = 'Specifies the line no. for this time sheet line record.';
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
                    ToolTip = 'Specifies the type of time sheet line.';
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
                    ToolTip = 'Specifies a list of standard absence codes, from which you may select one.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the time sheet line.';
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
                    ToolTip = 'Specifies the approver id for this time sheet line record.';
                    ApplicationArea = All;
                }
                field(serviceOrderNo; Rec."Service Order No.")
                {
                    Caption = 'Service Order No.';
                    ToolTip = 'Specifies the service order number that is associated with the time sheet line.';
                    ApplicationArea = All;
                }
                field(serviceOrderLineNo; Rec."Service Order Line No.")
                {
                    Caption = 'Service Order Line No.';
                    ToolTip = 'Specifies the service order line no. for this time sheet line record.';
                    ApplicationArea = All;
                }
                field(totalQuantity; Rec."Total Quantity")
                {
                    Caption = 'Total Quantity';
                    ToolTip = 'Specifies the total number of hours that have been entered on a time sheet.';
                    ApplicationArea = All;
                }
                field(chargeable; Rec.Chargeable)
                {
                    Caption = 'Chargeable';
                    ToolTip = 'Specifies if the usage that you are posting is chargeable.';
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
                    ToolTip = 'Specifies the assembly order line no. for this time sheet line record.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies information about the status of a time sheet line.';
                    ApplicationArea = All;
                }
                field(approvedBy; Rec."Approved By")
                {
                    Caption = 'Approved By';
                    ToolTip = 'Specifies the approved by for this time sheet line record.';
                    ApplicationArea = All;
                }
                field(approvalDate; Rec."Approval Date")
                {
                    Caption = 'Approval Date';
                    ToolTip = 'Specifies the approval date for this time sheet line record.';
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
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
                    ToolTip = 'Specifies the dimension set id for this time sheet line record.';
                    ApplicationArea = All;
                }
                field(jobId; Rec."Job Id")
                {
                    Caption = 'Project Id';
                    ToolTip = 'Specifies the project id for this time sheet line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
