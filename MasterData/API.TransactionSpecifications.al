namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Intrastat;

page 90861 "ocpfTransactionSpecifications"
{
    PageType = API;
    Caption = 'Transaction Specifications — Intrastat delivery-terms codes. Used for Intrastat reporting on item ledger entries, item journals and sales/purchase documents.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfTransactionSpecification';
    EntitySetName = 'ocpfTransactionSpecifications';
    SourceTable = "Transaction Specification";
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
                    ToolTip = 'Specifies a code for the transaction specification.';
                    ApplicationArea = All;
                }
                field(text; Rec.Text)
                {
                    Caption = 'Text';
                    ToolTip = 'Specifies a description of the transaction specification.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
