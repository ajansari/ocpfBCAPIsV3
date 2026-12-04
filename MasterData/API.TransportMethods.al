namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Intrastat;

page 90827 "ocpfTransportMethods"
{
    PageType = API;
    Caption = 'Transport Methods — Intrastat modes of transport. Used for Intrastat reporting on item ledger entries, item journals and sales/purchase documents.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfTransportMethod';
    EntitySetName = 'ocpfTransportMethods';
    SourceTable = "Transport Method";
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
                    ToolTip = 'Specifies a code for the transport method.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the transport method.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
