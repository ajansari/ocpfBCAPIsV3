namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Intrastat;

page 90825 "ocpfTariffNumbers"
{
    PageType = API;
    Caption = 'Tariff Numbers — customs tariff (commodity) codes assigned to items, with supplementary unit settings. Used for Intrastat reporting on item ledger entries, item journals and sales/purchase documents.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfTariffNumber';
    EntitySetName = 'ocpfTariffNumbers';
    SourceTable = "Tariff Number";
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
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the item.';
                    ApplicationArea = All;
                }
                field(supplementaryUnits; Rec."Supplementary Units")
                {
                    Caption = 'Supplementary Units';
                    ToolTip = 'Specifies whether the customs and tax authorities require information about quantity and unit of measure for this item.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
