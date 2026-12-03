namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Projects.TimeSheet;

page 91013 "ocpfTimeSheetHeaders"
{
    PageType = API;
    Caption = 'Time Sheet Headers — one time sheet per resource and period, with its owner, approver, and quantity totals by status. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfTimeSheetHeader';
    EntitySetName = 'ocpfTimeSheetHeaders';
    SourceTable = "Time Sheet Header";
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
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(startingDate; Rec."Starting Date")
                {
                    Caption = 'Starting Date';
                    ToolTip = 'Specifies the starting date for a time sheet.';
                    ApplicationArea = All;
                }
                field(endingDate; Rec."Ending Date")
                {
                    Caption = 'Ending Date';
                    ToolTip = 'Specifies the ending date for a time sheet.';
                    ApplicationArea = All;
                }
                field(resourceNo; Rec."Resource No.")
                {
                    Caption = 'Resource No.';
                    ToolTip = 'Specifies the number of the resource for the time sheet.';
                    ApplicationArea = All;
                }
                field(resourceName; Rec."Resource Name")
                {
                    Caption = 'Resource Name';
                    ToolTip = 'Specifies the name of the resource for the time sheet.';
                    ApplicationArea = All;
                }
                field(ownerUserId; Rec."Owner User ID")
                {
                    Caption = 'Owner User ID';
                    ToolTip = 'Specifies the owner user id for this time sheet header record.';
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
                    ToolTip = 'Specifies the description for a time sheet.';
                    ApplicationArea = All;
                }
                field(unitOfMeasure; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                    ToolTip = 'Specifies the unit of measure for this time sheet header record.';
                    ApplicationArea = All;
                }
                field(openExists; Rec."Open Exists")
                {
                    Caption = 'Open Exists';
                    ToolTip = 'Specifies if there are time sheet lines with the status Open.';
                    ApplicationArea = All;
                }
                field(submittedExists; Rec."Submitted Exists")
                {
                    Caption = 'Submitted Exists';
                    ToolTip = 'Specifies if there are time sheet lines with the status Submitted.';
                    ApplicationArea = All;
                }
                field(rejectedExists; Rec."Rejected Exists")
                {
                    Caption = 'Rejected Exists';
                    ToolTip = 'Specifies whether there are time sheet lines with the status Rejected.';
                    ApplicationArea = All;
                }
                field(approvedExists; Rec."Approved Exists")
                {
                    Caption = 'Approved Exists';
                    ToolTip = 'Specifies whether there are time sheet lines with the status Approved.';
                    ApplicationArea = All;
                }
                field(postedExists; Rec."Posted Exists")
                {
                    Caption = 'Posted Exists';
                    ToolTip = 'Specifies whether there are time sheet lines with the status Posted.';
                    ApplicationArea = All;
                }
                field(linesExist; Rec."Lines Exist")
                {
                    Caption = 'Lines Exist';
                    ToolTip = 'Specifies the lines exist for this time sheet header record.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the total number of hours that are registered on the time sheet.';
                    ApplicationArea = All;
                }
                field(postedQuantity; Rec."Posted Quantity")
                {
                    Caption = 'Posted Quantity';
                    ToolTip = 'Specifies the posted quantity for this time sheet header record.';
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
                    ToolTip = 'Specifies the status filter for this time sheet header record.';
                    ApplicationArea = All;
                }
                field(jobNoFilter; Rec."Job No. Filter")
                {
                    Caption = 'Project No. Filter';
                    ToolTip = 'Specifies the project no. filter for this time sheet header record.';
                    ApplicationArea = All;
                }
                field(jobTaskNoFilter; Rec."Job Task No. Filter")
                {
                    Caption = 'Project Task No. Filter';
                    ToolTip = 'Specifies the project task no. filter for this time sheet header record.';
                    ApplicationArea = All;
                }
                field(dateFilter; Rec."Date Filter")
                {
                    Caption = 'Date Filter';
                    ToolTip = 'Specifies the date filter for this time sheet header record.';
                    ApplicationArea = All;
                }
                field(postedFilter; Rec."Posted Filter")
                {
                    Caption = 'Posted Filter';
                    ToolTip = 'Specifies the posted filter for this time sheet header record.';
                    ApplicationArea = All;
                }
                field(typeFilter; Rec."Type Filter")
                {
                    Caption = 'Type Filter';
                    ToolTip = 'Specifies the type filter for this time sheet header record.';
                    ApplicationArea = All;
                }
                field(quantityOpen; Rec."Quantity Open")
                {
                    Caption = 'Quantity Open';
                    ToolTip = 'Specifies the total number of hours with the status Open on the time sheet.';
                    ApplicationArea = All;
                }
                field(quantitySubmitted; Rec."Quantity Submitted")
                {
                    Caption = 'Quantity Submitted';
                    ToolTip = 'Specifies the total number of hours with the status Submitted on the time sheet.';
                    ApplicationArea = All;
                }
                field(quantityApproved; Rec."Quantity Approved")
                {
                    Caption = 'Quantity Approved';
                    ToolTip = 'Specifies the total number of hours with the status Approved on the time sheet.';
                    ApplicationArea = All;
                }
                field(quantityRejected; Rec."Quantity Rejected")
                {
                    Caption = 'Quantity Rejected';
                    ToolTip = 'Specifies the total number of hours with the status Rejected on the time sheet.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
