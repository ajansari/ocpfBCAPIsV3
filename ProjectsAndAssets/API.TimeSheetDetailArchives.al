namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Projects.TimeSheet;

page 91020 "ocpfTimeSheetDetailArchives"
{
    PageType = API;
    Caption = 'Time Sheet Detail Archives — the per-day quantities of archived time sheet lines. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfTimeSheetDetailArchive';
    EntitySetName = 'ocpfTimeSheetDetailArchives';
    SourceTable = "Time Sheet Detail Archive";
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
                    ToolTip = 'Specifies the time sheet no. for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(timeSheetLineNo; Rec."Time Sheet Line No.")
                {
                    Caption = 'Time Sheet Line No.';
                    ToolTip = 'Specifies the time sheet line no. for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(date; Rec.Date)
                {
                    Caption = 'Date';
                    ToolTip = 'Specifies the date for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the type for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(resourceNo; Rec."Resource No.")
                {
                    Caption = 'Resource No.';
                    ToolTip = 'Specifies the resource no. for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(jobNo; Rec."Job No.")
                {
                    Caption = 'Project No.';
                    ToolTip = 'Specifies the project no. for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(jobTaskNo; Rec."Job Task No.")
                {
                    Caption = 'Project Task No.';
                    ToolTip = 'Specifies the project task no. for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(causeOfAbsenceCode; Rec."Cause of Absence Code")
                {
                    Caption = 'Cause of Absence Code';
                    ToolTip = 'Specifies the cause of absence code for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(postedQuantity; Rec."Posted Quantity")
                {
                    Caption = 'Posted Quantity';
                    ToolTip = 'Specifies the posted quantity for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(assemblyOrderNo; Rec."Assembly Order No.")
                {
                    Caption = 'Assembly Order No.';
                    ToolTip = 'Specifies the assembly order no. for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(assemblyOrderLineNo; Rec."Assembly Order Line No.")
                {
                    Caption = 'Assembly Order Line No.';
                    ToolTip = 'Specifies the assembly order line no. for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the status for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(posted; Rec.Posted)
                {
                    Caption = 'Posted';
                    ToolTip = 'Specifies the posted for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ToolTip = 'Specifies the document no. for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the posting date for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(serviceOrderNo; Rec."Service Order No.")
                {
                    Caption = 'Service Order No.';
                    ToolTip = 'Specifies the service order no. for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
                field(serviceOrderLineNo; Rec."Service Order Line No.")
                {
                    Caption = 'Service Order Line No.';
                    ToolTip = 'Specifies the service order line no. for this time sheet detail archive record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
