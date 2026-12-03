namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Projects.Resources.Setup;

page 91006 "ocpfResourcesSetup"
{
    PageType = API;
    Caption = 'Resources Setup — company-wide settings for resources and time sheets: resource number series, time sheet number series, the time sheet first weekday, approval by project manager, and the submission policy. Always returns a single record.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfResourcesSetup';
    EntitySetName = 'ocpfResourcesSetup';
    SourceTable = "Resources Setup";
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
                field(primaryKey; Rec."Primary Key")
                {
                    Caption = 'Primary Key';
                    ToolTip = 'Specifies the primary key for this resources setup record.';
                    ApplicationArea = All;
                }
                field(resourceNos; Rec."Resource Nos.")
                {
                    Caption = 'Resource Nos.';
                    ToolTip = 'Specifies the number series code you can use to assign numbers to resources.';
                    ApplicationArea = All;
                }
                field(timeSheetNos; Rec."Time Sheet Nos.")
                {
                    Caption = 'Time Sheet Nos.';
                    ToolTip = 'Specifies the number series code you can use to assign document numbers to time sheets.';
                    ApplicationArea = All;
                }
                field(timeSheetFirstWeekday; Rec."Time Sheet First Weekday")
                {
                    Caption = 'Time Sheet First Weekday';
                    ToolTip = 'Specifies the first weekday to use on a time sheet. The default is Monday.';
                    ApplicationArea = All;
                }
                field(timeSheetByJobApproval; Rec."Time Sheet by Job Approval")
                {
                    Caption = 'Time Sheet by Project Approval';
                    ToolTip = 'Specifies whether time sheets must be approved on a per job basis by the user specified for the job.';
                    ApplicationArea = All;
                }
                field(timeSheetSubmissionPolicy; Rec."Time Sheet Submission Policy")
                {
                    Caption = 'Time Sheet Submission Policy';
                    ToolTip = 'Specifies the policy for submitting time sheets.';
                    ApplicationArea = All;
                }
                field(inclTimeSheetDateInJnl; Rec."Incl. Time Sheet Date in Jnl.")
                {
                    Caption = 'Include Time Sheet Date in Project Journal Line';
                    ToolTip = 'Specifies whether the date of the time sheets entry is included in the description in project journal line.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
