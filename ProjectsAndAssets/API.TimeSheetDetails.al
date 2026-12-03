namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Projects.TimeSheet;

page 91015 "ocpfTimeSheetDetails"
{
    PageType = API;
    Caption = 'Time Sheet Details — the quantity recorded per day for each time sheet line; this is where the hours are stored. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfTimeSheetDetail';
    EntitySetName = 'ocpfTimeSheetDetails';
    SourceTable = "Time Sheet Detail";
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
                    ToolTip = 'Specifies the time sheet no. for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(timeSheetLineNo; Rec."Time Sheet Line No.")
                {
                    Caption = 'Time Sheet Line No.';
                    ToolTip = 'Specifies the time sheet line no. for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(date; Rec.Date)
                {
                    Caption = 'Date';
                    ToolTip = 'Specifies the date for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the type for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(resourceNo; Rec."Resource No.")
                {
                    Caption = 'Resource No.';
                    ToolTip = 'Specifies the resource no. for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(jobNo; Rec."Job No.")
                {
                    Caption = 'Project No.';
                    ToolTip = 'Specifies the project no. for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(jobTaskNo; Rec."Job Task No.")
                {
                    Caption = 'Project Task No.';
                    ToolTip = 'Specifies the project task no. for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(causeOfAbsenceCode; Rec."Cause of Absence Code")
                {
                    Caption = 'Cause of Absence Code';
                    ToolTip = 'Specifies the cause of absence code for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(postedQuantity; Rec."Posted Quantity")
                {
                    Caption = 'Posted Quantity';
                    ToolTip = 'Specifies the posted quantity for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(assemblyOrderNo; Rec."Assembly Order No.")
                {
                    Caption = 'Assembly Order No.';
                    ToolTip = 'Specifies the assembly order no. for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(assemblyOrderLineNo; Rec."Assembly Order Line No.")
                {
                    Caption = 'Assembly Order Line No.';
                    ToolTip = 'Specifies the assembly order line no. for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the status for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(posted; Rec.Posted)
                {
                    Caption = 'Posted';
                    ToolTip = 'Specifies the posted for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
                    ToolTip = 'Specifies the dimension set id for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(lastModifiedDatetime; Rec."Last Modified DateTime")
                {
                    Caption = 'Last Modified DateTime';
                    ToolTip = 'Specifies the last modified datetime for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(jobId; Rec."Job Id")
                {
                    Caption = 'Project Id';
                    ToolTip = 'Specifies the project id for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(serviceOrderNo; Rec."Service Order No.")
                {
                    Caption = 'Service Order No.';
                    ToolTip = 'Specifies the service order no. for this time sheet detail record.';
                    ApplicationArea = All;
                }
                field(serviceOrderLineNo; Rec."Service Order Line No.")
                {
                    Caption = 'Service Order Line No.';
                    ToolTip = 'Specifies the service order line no. for this time sheet detail record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
