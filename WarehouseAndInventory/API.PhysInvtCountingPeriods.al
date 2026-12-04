namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Counting.Journal;

page 91088 "ocpfPhysInvtCountingPeriods"
{
    PageType = API;
    Caption = 'Physical Inventory Counting Periods — how often items and SKUs are counted (counts per year), used by cycle counting.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPhysInvtCountingPeriod';
    EntitySetName = 'ocpfPhysInvtCountingPeriods';
    SourceTable = "Phys. Invt. Counting Period";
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
                    ToolTip = 'Specifies a code for physical inventory counting period.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the physical inventory counting period.';
                    ApplicationArea = All;
                }
                field(countFrequencyPerYear; Rec."Count Frequency per Year")
                {
                    Caption = 'Count Frequency per Year';
                    ToolTip = 'Specifies the number of times you want the item or stockkeeping unit to be counted each year.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
