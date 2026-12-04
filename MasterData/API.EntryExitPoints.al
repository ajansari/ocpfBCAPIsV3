namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Intrastat;

page 90828 "ocpfEntryExitPoints"
{
    PageType = API;
    Caption = 'Entry/Exit Points — Intrastat ports or other points where goods enter or leave the country. Used for Intrastat reporting on item ledger entries, item journals and sales/purchase documents.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfEntryExitPoint';
    EntitySetName = 'ocpfEntryExitPoints';
    SourceTable = "Entry/Exit Point";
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
                    ToolTip = 'Specifies the code for the shipping location (Entry/Exit Point).';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the shipping location (Entry/Exit Point).';
                    ApplicationArea = All;
                }
            }
        }
    }
}
