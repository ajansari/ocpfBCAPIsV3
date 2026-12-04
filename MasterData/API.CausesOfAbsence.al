namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.HumanResources.Absence;

page 90863 "ocpfCausesOfAbsence"
{
    PageType = API;
    Caption = 'Causes of Absence — reasons employees are absent (for example sick or holiday), used on employee absences and time sheets.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfCauseOfAbsence';
    EntitySetName = 'ocpfCausesOfAbsence';
    SourceTable = "Cause of Absence";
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
                field(code; Rec.Code)
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies a cause of absence code.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description for the cause of absence.';
                    ApplicationArea = All;
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                    ApplicationArea = All;
                }
                field(totalAbsenceBase; Rec."Total Absence (Base)")
                {
                    Caption = 'Total Absence (Base)';
                    ToolTip = 'Specifies the total number of absences (calculated in days or hours) for all employees.';
                    ApplicationArea = All;
                }
                field(globalDimension1Filter; Rec."Global Dimension 1 Filter")
                {
                    Caption = 'Global Dimension 1 Filter';
                    ToolTip = 'Specifies the global dimension 1 filter for this cause of absence record.';
                    ApplicationArea = All;
                }
                field(globalDimension2Filter; Rec."Global Dimension 2 Filter")
                {
                    Caption = 'Global Dimension 2 Filter';
                    ToolTip = 'Specifies the global dimension 2 filter for this cause of absence record.';
                    ApplicationArea = All;
                }
                field(employeeNoFilter; Rec."Employee No. Filter")
                {
                    Caption = 'Employee No. Filter';
                    ToolTip = 'Specifies the employee no. filter for this cause of absence record.';
                    ApplicationArea = All;
                }
                field(dateFilter; Rec."Date Filter")
                {
                    Caption = 'Date Filter';
                    ToolTip = 'Specifies the date filter for this cause of absence record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
