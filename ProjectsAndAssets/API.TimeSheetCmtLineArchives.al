namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Projects.TimeSheet;

page 91021 "ocpfTimeSheetCmtLineArchives"
{
    PageType = API;
    Caption = 'Time Sheet Comment Line Archives — the comments of archived time sheets and their lines. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfTimeSheetCmtLineArchive';
    EntitySetName = 'ocpfTimeSheetCmtLineArchives';
    SourceTable = "Time Sheet Cmt. Line Archive";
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
                    ToolTip = 'Specifies the no. for this time sheet comment line archive record.';
                    ApplicationArea = All;
                }
                field(timeSheetLineNo; Rec."Time Sheet Line No.")
                {
                    Caption = 'Time Sheet Line No.';
                    ToolTip = 'Specifies the time sheet line no. for this time sheet comment line archive record.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this time sheet comment line archive record.';
                    ApplicationArea = All;
                }
                field(date; Rec.Date)
                {
                    Caption = 'Date';
                    ToolTip = 'Specifies the date when a comment was entered for an archived time sheet.';
                    ApplicationArea = All;
                }
                field(code; Rec.Code)
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies a code for a comment for an archived time sheet.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies the comment relating to an archived time sheet or time sheet line.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
