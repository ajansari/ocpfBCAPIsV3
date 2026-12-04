namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Planning;

page 91129 "ocpfPlanningComponents"
{
    PageType = API;
    Caption = 'Planning Components — the components of each planning worksheet line, as the planned production order will consume them.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_manufacturing';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPlanningComponent';
    EntitySetName = 'ocpfPlanningComponents';
    SourceTable = "Planning Component";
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
                field(worksheetTemplateName; Rec."Worksheet Template Name")
                {
                    Caption = 'Worksheet Template Name';
                    ToolTip = 'Specifies the name of the requisition worksheet template.';
                    ApplicationArea = All;
                }
                field(worksheetBatchName; Rec."Worksheet Batch Name")
                {
                    Caption = 'Worksheet Batch Name';
                    ToolTip = 'Specifies the worksheet batch name for this planning component record.';
                    ApplicationArea = All;
                }
                field(worksheetLineNo; Rec."Worksheet Line No.")
                {
                    Caption = 'Worksheet Line No.';
                    ToolTip = 'Specifies the worksheet line no. for this planning component record.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the number of the requisition worksheet line.';
                    ApplicationArea = All;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the item number of the component.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the component.';
                    ApplicationArea = All;
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity that will be ordered on the supply order, such as purchase or assembly, that you can create from the planning line.';
                    ApplicationArea = All;
                }
                field(position; Rec.Position)
                {
                    Caption = 'Position';
                    ToolTip = 'Specifies the position of the component on the bill of material.';
                    ApplicationArea = All;
                }
                field(position2; Rec."Position 2")
                {
                    Caption = 'Position 2';
                    ToolTip = 'Specifies the second reference number for the component position, such as the alternate position number of a component on a circuit board.';
                    ApplicationArea = All;
                }
                field(position3; Rec."Position 3")
                {
                    Caption = 'Position 3';
                    ToolTip = 'Specifies the third reference number for the component position on a bill of material, such as the alternate position number of a component on a print card.';
                    ApplicationArea = All;
                }
                field(leadTimeOffset; Rec."Lead-Time Offset")
                {
                    Caption = 'Lead-Time Offset';
                    ToolTip = 'Specifies the lead-time offset for the planning component.';
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecision; Rec."Qty. Rounding Precision")
                {
                    Caption = 'Qty. Rounding Precision';
                    ToolTip = 'Specifies the qty. rounding precision for this planning component record.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecisionBase; Rec."Qty. Rounding Precision (Base)")
                {
                    Caption = 'Qty. Rounding Precision (Base)';
                    ToolTip = 'Specifies the qty. rounding precision (base) for this planning component record.';
                    ApplicationArea = All;
                }
                field(expectedQuantity; Rec."Expected Quantity")
                {
                    Caption = 'Expected Quantity';
                    ToolTip = 'Specifies the expected quantity of this planning component line.';
                    ApplicationArea = All;
                }
                field(flushingMethod; Rec."Flushing Method")
                {
                    Caption = 'Flushing Method';
                    ToolTip = 'Specifies the flushing method for this planning component record.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the code for the inventory location, where the item on the planning component line will be registered.';
                    ApplicationArea = All;
                }
                field(shortcutDimension1Code; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'Shortcut Dimension 1 Code';
                    ToolTip = 'Specifies the code for Shortcut Dimension 1, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                    ApplicationArea = All;
                }
                field(shortcutDimension2Code; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'Shortcut Dimension 2 Code';
                    ToolTip = 'Specifies the code for Shortcut Dimension 2, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the bin of the item on the line.';
                    ApplicationArea = All;
                }
                field(suppliedByLineNo; Rec."Supplied-by Line No.")
                {
                    Caption = 'Supplied-by Line No.';
                    ToolTip = 'Specifies the supplied-by line no. for this planning component record.';
                    ApplicationArea = All;
                }
                field(planningLevelCode; Rec."Planning Level Code")
                {
                    Caption = 'Planning Level Code';
                    ToolTip = 'Specifies the planning level code for this planning component record.';
                    ApplicationArea = All;
                }
                field(refOrderStatus; Rec."Ref. Order Status")
                {
                    Caption = 'Ref. Order Status';
                    ToolTip = 'Specifies the status of the production order.';
                    ApplicationArea = All;
                }
                field(refOrderNo; Rec."Ref. Order No.")
                {
                    Caption = 'Ref. Order No.';
                    ToolTip = 'Specifies the number of the relevant production or purchase order.';
                    ApplicationArea = All;
                }
                field(refOrderLineNo; Rec."Ref. Order Line No.")
                {
                    Caption = 'Ref. Order Line No.';
                    ToolTip = 'Specifies the ref. order line no. for this planning component record.';
                    ApplicationArea = All;
                }
                field(length; Rec.Length)
                {
                    Caption = 'Length';
                    ToolTip = 'Specifies the length of one item unit when measured in the specified unit of measure.';
                    ApplicationArea = All;
                }
                field(width; Rec.Width)
                {
                    Caption = 'Width';
                    ToolTip = 'Specifies the width of one item unit when measured in the specified unit of measure.';
                    ApplicationArea = All;
                }
                field(weight; Rec.Weight)
                {
                    Caption = 'Weight';
                    ToolTip = 'Specifies the weight of one item unit when measured in the specified unit of measure.';
                    ApplicationArea = All;
                }
                field(depth; Rec.Depth)
                {
                    Caption = 'Depth';
                    ToolTip = 'Specifies the depth of one item unit when measured in the specified unit of measure.';
                    ApplicationArea = All;
                }
                field(calculationFormula; Rec."Calculation Formula")
                {
                    Caption = 'Calculation Formula';
                    ToolTip = 'Specifies how to calculate the Quantity field.';
                    ApplicationArea = All;
                }
                field(quantityPer; Rec."Quantity per")
                {
                    Caption = 'Quantity per';
                    ToolTip = 'Specifies how many units of the component are required to produce the parent item.';
                    ApplicationArea = All;
                }
                field(refOrderType; Rec."Ref. Order Type")
                {
                    Caption = 'Ref. Order Type';
                    ToolTip = 'Specifies whether the order is a purchase order, a production order, or a transfer order.';
                    ApplicationArea = All;
                }
                field(unitCost; Rec."Unit Cost")
                {
                    Caption = 'Unit Cost';
                    ToolTip = 'Specifies the cost of one unit of the item or resource on the line.';
                    ApplicationArea = All;
                }
                field(costAmount; Rec."Cost Amount")
                {
                    Caption = 'Cost Amount';
                    ToolTip = 'Specifies the total cost for this planning component line.';
                    ApplicationArea = All;
                }
                field(dueDate; Rec."Due Date")
                {
                    Caption = 'Due Date';
                    ToolTip = 'Specifies the date when this planning component must be finished.';
                    ApplicationArea = All;
                }
                field(dueTime; Rec."Due Time")
                {
                    Caption = 'Due Time';
                    ToolTip = 'Specifies the due time for this planning component record.';
                    ApplicationArea = All;
                }
                field(directUnitCost; Rec."Direct Unit Cost")
                {
                    Caption = 'Direct Unit Cost';
                    ToolTip = 'Specifies the cost of one unit of the selected item or resource.';
                    ApplicationArea = All;
                }
                field(indirectCostPct; Rec."Indirect Cost %")
                {
                    Caption = 'Indirect Cost %';
                    ToolTip = 'Specifies the indirect cost % for this planning component record.';
                    ApplicationArea = All;
                }
                field(overheadRate; Rec."Overhead Rate")
                {
                    Caption = 'Overhead Rate';
                    ToolTip = 'Specifies the overhead rate for this planning component record.';
                    ApplicationArea = All;
                }
                field(directCostAmount; Rec."Direct Cost Amount")
                {
                    Caption = 'Direct Cost Amount';
                    ToolTip = 'Specifies the direct cost amount for this planning component record.';
                    ApplicationArea = All;
                }
                field(overheadAmount; Rec."Overhead Amount")
                {
                    Caption = 'Overhead Amount';
                    ToolTip = 'Specifies the overhead amount for this planning component record.';
                    ApplicationArea = All;
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                    ToolTip = 'Specifies the qty. per unit of measure for this planning component record.';
                    ApplicationArea = All;
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                    ToolTip = 'Specifies the value in the Quantity field on the line.';
                    ApplicationArea = All;
                }
                field(reservedQtyBase; Rec."Reserved Qty. (Base)")
                {
                    Caption = 'Reserved Qty. (Base)';
                    ToolTip = 'Specifies the reserved quantity of the item, in base units of measure.';
                    ApplicationArea = All;
                }
                field(reservedQuantity; Rec."Reserved Quantity")
                {
                    Caption = 'Reserved Quantity';
                    ToolTip = 'Specifies the quantity of units that are reserved.';
                    ApplicationArea = All;
                }
                field(expectedQuantityBase; Rec."Expected Quantity (Base)")
                {
                    Caption = 'Expected Quantity (Base)';
                    ToolTip = 'Specifies the contents of the Expected Quantity field on the line, in base units of measure.';
                    ApplicationArea = All;
                }
                field(originalExpectedQtyBase; Rec."Original Expected Qty. (Base)")
                {
                    Caption = 'Original Expected Qty. (Base)';
                    ToolTip = 'Specifies the original expected qty. (base) for this planning component record.';
                    ApplicationArea = All;
                }
                field(netQuantityBase; Rec."Net Quantity (Base)")
                {
                    Caption = 'Net Quantity (Base)';
                    ToolTip = 'Specifies the net quantity (base) for this planning component record.';
                    ApplicationArea = All;
                }
                field(dueDateTime; Rec."Due Date-Time")
                {
                    Caption = 'Due Date-Time';
                    ToolTip = 'Specifies the due date and the due time, which are combined in a format called "due date-time".';
                    ApplicationArea = All;
                }
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
                    ToolTip = 'Specifies the dimension set id for this planning component record.';
                    ApplicationArea = All;
                }
                field(critical; Rec.Critical)
                {
                    Caption = 'Critical';
                    ToolTip = 'Specifies the critical for this planning component record.';
                    ApplicationArea = All;
                }
                field(planningLineOrigin; Rec."Planning Line Origin")
                {
                    Caption = 'Planning Line Origin';
                    ToolTip = 'Specifies the planning line origin for this planning component record.';
                    ApplicationArea = All;
                }
                field(routingLinkCode; Rec."Routing Link Code")
                {
                    Caption = 'Routing Link Code';
                    ToolTip = 'Specifies the routing link code for this planning component record.';
                    ApplicationArea = All;
                }
                field(scrapPct; Rec."Scrap %")
                {
                    Caption = 'Scrap %';
                    ToolTip = 'Specifies the scrap % for this planning component record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
