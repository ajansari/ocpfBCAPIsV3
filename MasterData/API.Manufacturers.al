namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Item.Catalog;

page 91092 "ocpfManufacturers"
{
    PageType = API;
    Caption = 'Manufacturers — manufacturer codes used on items and nonstock items.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfManufacturer';
    EntitySetName = 'ocpfManufacturers';
    SourceTable = "Manufacturer";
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
                    ToolTip = 'Specifies the code you want to use for the manufacturer.';
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                    ToolTip = 'Specifies the name of the manufacturer.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
