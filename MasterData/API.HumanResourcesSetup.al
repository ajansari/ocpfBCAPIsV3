namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.HumanResources.Setup;

page 91007 "ocpfHumanResourcesSetup"
{
    PageType = API;
    Caption = 'Human Resources Setup — company-wide settings for employees: employee number series, base unit of measure, automatic resource creation for new employees, and multiple employee posting groups. Always returns a single record.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfHumanResourcesSetup';
    EntitySetName = 'ocpfHumanResourcesSetup';
    SourceTable = "Human Resources Setup";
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
                    ToolTip = 'Specifies the primary key for this human resources setup record.';
                    ApplicationArea = All;
                }
                field(employeeNos; Rec."Employee Nos.")
                {
                    Caption = 'Employee Nos.';
                    ToolTip = 'Specifies the number series code to use when assigning numbers to employees.';
                    ApplicationArea = All;
                }
                field(baseUnitOfMeasure; Rec."Base Unit of Measure")
                {
                    Caption = 'Base Unit of Measure';
                    ToolTip = 'Specifies the base unit of measure, such as hour or day.';
                    ApplicationArea = All;
                }
                field(automaticallyCreateResource; Rec."Automatically Create Resource")
                {
                    Caption = 'Automatically Create Resource';
                    ToolTip = 'Specifies if a resource card is automatically created for an employee that is added to a project, service, or assembly activity.';
                    ApplicationArea = All;
                }
                field(allowMultiplePostingGroups; Rec."Allow Multiple Posting Groups")
                {
                    Caption = 'Allow Multiple Posting Groups';
                    ToolTip = 'Specifies if multiple posting groups can be used for the same employee in a general journal or payment document.';
                    ApplicationArea = All;
                }
                field(checkMultiplePostingGroups; Rec."Check Multiple Posting Groups")
                {
                    Caption = 'Check Multiple Posting Groups';
                    ToolTip = 'Specifies implementation method of checking which posting groups can be used for the employee.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
