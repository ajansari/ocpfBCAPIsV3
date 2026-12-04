namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Setup;

page 91077 "ocpfWarehouseClasses"
{
    PageType = API;
    Caption = 'Warehouse Classes — storage classes (for example frozen or hazardous) that restrict which bins and zones can hold an item.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWarehouseClass';
    EntitySetName = 'ocpfWarehouseClasses';
    SourceTable = "Warehouse Class";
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
                    ToolTip = 'Specifies the code of the warehouse class.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the warehouse class.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
