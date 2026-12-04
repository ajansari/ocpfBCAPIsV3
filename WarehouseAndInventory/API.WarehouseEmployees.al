namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Setup;

page 91075 "ocpfWarehouseEmployees"
{
    PageType = API;
    Caption = 'Warehouse Employees — which users may work with warehouse documents at which locations, and each user''s default location.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWarehouseEmployee';
    EntitySetName = 'ocpfWarehouseEmployees';
    SourceTable = "Warehouse Employee";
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
                field(userId; Rec."User ID")
                {
                    Caption = 'User ID';
                    ToolTip = 'Specifies the ID of the user who posted the entry, to be used, for example, in the change log.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the code of the location in which the employee works.';
                    ApplicationArea = All;
                }
                field(default; Rec.Default)
                {
                    Caption = 'Default';
                    ToolTip = 'Specifies that the location code that is defined as the default location for this employee''s activities.';
                    ApplicationArea = All;
                }
                field(adcsUser; Rec."ADCS User")
                {
                    Caption = 'ADCS User';
                    ToolTip = 'Specifies the ADCS user name of a warehouse employee.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
