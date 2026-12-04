namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Manufacturing.StandardCost;

page 91132 "ocpfStandardCostWorksheetLines"
{
    PageType = API;
    Caption = 'Standard Cost Worksheet Lines — proposed new standard costs, indirect cost % and overhead rates for items, work centers, machine centers and resources, before they are implemented.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_manufacturing';
    APIVersion = 'v3.1';
    EntityName = 'ocpfStandardCostWorksheetLine';
    EntitySetName = 'ocpfStandardCostWorksheetLines';
    SourceTable = "Standard Cost Worksheet";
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
                field(standardCostWorksheetName; Rec."Standard Cost Worksheet Name")
                {
                    Caption = 'Standard Cost Worksheet Name';
                    ToolTip = 'Specifies the standard cost worksheet name for this standard cost worksheet line record.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the type of worksheet line.';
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
                    ToolTip = 'Specifies the description of the worksheet line.';
                    ApplicationArea = All;
                }
                field(implemented; Rec.Implemented)
                {
                    Caption = 'Implemented';
                    ToolTip = 'Specifies that you have run the Implement Standard Cost Changes batch job.';
                    ApplicationArea = All;
                }
                field(replenishmentSystem; Rec."Replenishment System")
                {
                    Caption = 'Replenishment System';
                    ToolTip = 'Specifies the replenishment method for the items, for example, purchase or prod. order.';
                    ApplicationArea = All;
                }
                field(standardCost; Rec."Standard Cost")
                {
                    Caption = 'Standard Cost';
                    ToolTip = 'Specifies the unit cost that is used as an estimation to be adjusted with variances later. It is typically used in assembly and production where costs can vary.';
                    ApplicationArea = All;
                }
                field(newStandardCost; Rec."New Standard Cost")
                {
                    Caption = 'New Standard Cost';
                    ToolTip = 'Specifies the updated value based on either the batch job or what you have entered manually.';
                    ApplicationArea = All;
                }
                field(indirectCostPct; Rec."Indirect Cost %")
                {
                    Caption = 'Indirect Cost %';
                    ToolTip = 'Specifies the percentage of the item''s last purchase cost that includes indirect costs, such as freight that is associated with the purchase of the item.';
                    ApplicationArea = All;
                }
                field(newIndirectCostPct; Rec."New Indirect Cost %")
                {
                    Caption = 'New Indirect Cost %';
                    ToolTip = 'Specifies the updated value based on either the batch job or what you have entered manually.';
                    ApplicationArea = All;
                }
                field(overheadRate; Rec."Overhead Rate")
                {
                    Caption = 'Overhead Rate';
                    ToolTip = 'Specifies the overhead rate.';
                    ApplicationArea = All;
                }
                field(newOverheadRate; Rec."New Overhead Rate")
                {
                    Caption = 'New Overhead Rate';
                    ToolTip = 'Specifies the updated value based on either the batch job or what you have entered manually.';
                    ApplicationArea = All;
                }
                field(singleLvlMaterialCost; Rec."Single-Lvl Material Cost")
                {
                    Caption = 'Single-Lvl Material Cost';
                    ToolTip = 'Specifies the single-level material cost of the item.';
                    ApplicationArea = All;
                }
                field(newSingleLvlMaterialCost; Rec."New Single-Lvl Material Cost")
                {
                    Caption = 'New Single-Lvl Material Cost';
                    ToolTip = 'Specifies the updated value based on either the batch job or what you have entered manually.';
                    ApplicationArea = All;
                }
                field(singleLvlCapCost; Rec."Single-Lvl Cap. Cost")
                {
                    Caption = 'Single-Lvl Cap. Cost';
                    ToolTip = 'Specifies the single-level capacity cost of the item.';
                    ApplicationArea = All;
                }
                field(newSingleLvlCapCost; Rec."New Single-Lvl Cap. Cost")
                {
                    Caption = 'New Single-Lvl Cap. Cost';
                    ToolTip = 'Specifies the updated value based on either the batch job or what you have entered manually.';
                    ApplicationArea = All;
                }
                field(singleLvlSubcontrdCost; Rec."Single-Lvl Subcontrd Cost")
                {
                    Caption = 'Single-Lvl Subcontrd Cost';
                    ToolTip = 'Specifies the single-level subcontracted cost of the item.';
                    ApplicationArea = All;
                }
                field(newSingleLvlSubcontrdCost; Rec."New Single-Lvl Subcontrd Cost")
                {
                    Caption = 'New Single-Lvl Subcontrd Cost';
                    ToolTip = 'Specifies the updated value based on either the batch job or what you have entered manually.';
                    ApplicationArea = All;
                }
                field(singleLvlCapOvhdCost; Rec."Single-Lvl Cap. Ovhd Cost")
                {
                    Caption = 'Single-Lvl Cap. Ovhd Cost';
                    ToolTip = 'Specifies the single-level capacity overhead cost of the item.';
                    ApplicationArea = All;
                }
                field(newSingleLvlCapOvhdCost; Rec."New Single-Lvl Cap. Ovhd Cost")
                {
                    Caption = 'New Single-Lvl Cap. Ovhd Cost';
                    ToolTip = 'Specifies the updated value based on either the batch job or what you have entered manually.';
                    ApplicationArea = All;
                }
                field(singleLvlMfgOvhdCost; Rec."Single-Lvl Mfg. Ovhd Cost")
                {
                    Caption = 'Single-Lvl Mfg. Ovhd Cost';
                    ToolTip = 'Specifies the single-level manufacturing overhead cost of the item.';
                    ApplicationArea = All;
                }
                field(newSingleLvlMfgOvhdCost; Rec."New Single-Lvl Mfg. Ovhd Cost")
                {
                    Caption = 'New Single-Lvl Mfg. Ovhd Cost';
                    ToolTip = 'Specifies the updated value based on either the batch job or what you have entered manually.';
                    ApplicationArea = All;
                }
                field(rolledUpMaterialCost; Rec."Rolled-up Material Cost")
                {
                    Caption = 'Rolled-up Material Cost';
                    ToolTip = 'Specifies the rolled-up material cost of the item.';
                    ApplicationArea = All;
                }
                field(newRolledUpMaterialCost; Rec."New Rolled-up Material Cost")
                {
                    Caption = 'New Rolled-up Material Cost';
                    ToolTip = 'Specifies the updated rolled-up material cost based on either the batch job or what you have entered manually.';
                    ApplicationArea = All;
                }
                field(rolledUpCapCost; Rec."Rolled-up Cap. Cost")
                {
                    Caption = 'Rolled-up Cap. Cost';
                    ToolTip = 'Specifies the rolled-up capacity cost of the item.';
                    ApplicationArea = All;
                }
                field(newRolledUpCapCost; Rec."New Rolled-up Cap. Cost")
                {
                    Caption = 'New Rolled-up Cap. Cost';
                    ToolTip = 'Specifies the updated value based on either the batch job or what you have entered manually.';
                    ApplicationArea = All;
                }
                field(rolledUpSubcontrdCost; Rec."Rolled-up Subcontrd Cost")
                {
                    Caption = 'Rolled-up Subcontrd Cost';
                    ToolTip = 'Specifies the rolled-up subcontracted cost of the item.';
                    ApplicationArea = All;
                }
                field(newRolledUpSubcontrdCost; Rec."New Rolled-up Subcontrd Cost")
                {
                    Caption = 'New Rolled-up Subcontrd Cost';
                    ToolTip = 'Specifies the updated value based on either the batch job or what you have entered manually.';
                    ApplicationArea = All;
                }
                field(rolledUpCapOvhdCost; Rec."Rolled-up Cap. Ovhd Cost")
                {
                    Caption = 'Rolled-up Cap. Ovhd Cost';
                    ToolTip = 'Specifies the rolled-up capacity overhead cost of the item.';
                    ApplicationArea = All;
                }
                field(newRolledUpCapOvhdCost; Rec."New Rolled-up Cap. Ovhd Cost")
                {
                    Caption = 'New Rolled-up Cap. Ovhd Cost';
                    ToolTip = 'Specifies the updated value based on either the batch job or what you have entered manually.';
                    ApplicationArea = All;
                }
                field(rolledUpMfgOvhdCost; Rec."Rolled-up Mfg. Ovhd Cost")
                {
                    Caption = 'Rolled-up Mfg. Ovhd Cost';
                    ToolTip = 'Specifies the rolled-up manufacturing overhead cost of the item.';
                    ApplicationArea = All;
                }
                field(newRolledUpMfgOvhdCost; Rec."New Rolled-up Mfg. Ovhd Cost")
                {
                    Caption = 'New Rolled-up Mfg. Ovhd Cost';
                    ToolTip = 'Specifies the updated value based on either the batch job or what you have entered manually.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
