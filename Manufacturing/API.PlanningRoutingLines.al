namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Manufacturing.Routing;

page 91130 "ocpfPlanningRoutingLines"
{
    PageType = API;
    Caption = 'Planning Routing Lines — the operations of each planning worksheet line, with work or machine center, times and dates.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_manufacturing';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPlanningRoutingLine';
    EntitySetName = 'ocpfPlanningRoutingLines';
    SourceTable = "Planning Routing Line";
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
                    Editable = true;
                }
                field(worksheetBatchName; Rec."Worksheet Batch Name")
                {
                    Caption = 'Worksheet Batch Name';
                    ToolTip = 'Specifies the worksheet batch name for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(worksheetLineNo; Rec."Worksheet Line No.")
                {
                    Caption = 'Worksheet Line No.';
                    ToolTip = 'Specifies the worksheet line no. for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(operationNo; Rec."Operation No.")
                {
                    Caption = 'Operation No.';
                    ToolTip = 'Specifies the operation number for this planning routing line.';
                    ApplicationArea = All;
                }
                field(nextOperationNo; Rec."Next Operation No.")
                {
                    Caption = 'Next Operation No.';
                    ToolTip = 'Specifies the next operation number if you use parallel routings.';
                    ApplicationArea = All;
                }
                field(previousOperationNo; Rec."Previous Operation No.")
                {
                    Caption = 'Previous Operation No.';
                    ToolTip = 'Specifies the previous operation number and shows the operation that is run directly before the operation.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the type of operation.';
                    ApplicationArea = All;
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(workCenterNo; Rec."Work Center No.")
                {
                    Caption = 'Work Center No.';
                    ToolTip = 'Specifies the work center number of the journal line.';
                    ApplicationArea = All;
                }
                field(workCenterGroupCode; Rec."Work Center Group Code")
                {
                    Caption = 'Work Center Group Code';
                    ToolTip = 'Specifies the work center group code for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(setupTime; Rec."Setup Time")
                {
                    Caption = 'Setup Time';
                    ToolTip = 'Specifies the setup time using the unit of measure from the Setup Time Unit of Measure field on the work or machine center card.';
                    ApplicationArea = All;
                }
                field(runTime; Rec."Run Time")
                {
                    Caption = 'Run Time';
                    ToolTip = 'Specifies the run time of the operation.';
                    ApplicationArea = All;
                }
                field(waitTime; Rec."Wait Time")
                {
                    Caption = 'Wait Time';
                    ToolTip = 'Specifies the wait time.';
                    ApplicationArea = All;
                }
                field(moveTime; Rec."Move Time")
                {
                    Caption = 'Move Time';
                    ToolTip = 'Specifies the move time using the unit of measure in the Move Time Unit of Measure field on the machine or work center card.';
                    ApplicationArea = All;
                }
                field(fixedScrapQuantity; Rec."Fixed Scrap Quantity")
                {
                    Caption = 'Fixed Scrap Quantity';
                    ToolTip = 'Specifies a fixed scrap quantity for this routing line.';
                    ApplicationArea = All;
                }
                field(lotSize; Rec."Lot Size")
                {
                    Caption = 'Lot Size';
                    ToolTip = 'Specifies the number of items that are included in the same operation at the same time. The run time on routing lines is reduced proportionally to the lot size. For example, if the lot size is two pieces, the run time will be reduced by half.';
                    ApplicationArea = All;
                }
                field(scrapFactorPct; Rec."Scrap Factor %")
                {
                    Caption = 'Scrap Factor %';
                    ToolTip = 'Specifies the scrap factor as a percentage.';
                    ApplicationArea = All;
                }
                field(setupTimeUnitOfMeasCode; Rec."Setup Time Unit of Meas. Code")
                {
                    Caption = 'Setup Time Unit of Meas. Code';
                    ToolTip = 'Specifies the setup time unit of meas. code for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(runTimeUnitOfMeasCode; Rec."Run Time Unit of Meas. Code")
                {
                    Caption = 'Run Time Unit of Meas. Code';
                    ToolTip = 'Specifies the run time unit of meas. code for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(waitTimeUnitOfMeasCode; Rec."Wait Time Unit of Meas. Code")
                {
                    Caption = 'Wait Time Unit of Meas. Code';
                    ToolTip = 'Specifies the wait time unit of meas. code for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(moveTimeUnitOfMeasCode; Rec."Move Time Unit of Meas. Code")
                {
                    Caption = 'Move Time Unit of Meas. Code';
                    ToolTip = 'Specifies the move time unit of meas. code for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(minimumProcessTime; Rec."Minimum Process Time")
                {
                    Caption = 'Minimum Process Time';
                    ToolTip = 'Specifies the minimum process time for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(maximumProcessTime; Rec."Maximum Process Time")
                {
                    Caption = 'Maximum Process Time';
                    ToolTip = 'Specifies the maximum process time for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(concurrentCapacities; Rec."Concurrent Capacities")
                {
                    Caption = 'Concurrent Capacities';
                    ToolTip = 'Specifies the quantity of machines or personnel that can perform their expected functions simultaneously.';
                    ApplicationArea = All;
                }
                field(sendAheadQuantity; Rec."Send-Ahead Quantity")
                {
                    Caption = 'Send-Ahead Quantity';
                    ToolTip = 'Specifies the output of the operation that must be completed before the next operation can be started.';
                    ApplicationArea = All;
                }
                field(routingLinkCode; Rec."Routing Link Code")
                {
                    Caption = 'Routing Link Code';
                    ToolTip = 'Specifies the routing link code for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(standardTaskCode; Rec."Standard Task Code")
                {
                    Caption = 'Standard Task Code';
                    ToolTip = 'Specifies the standard task code for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the task related to this routing line.';
                    ApplicationArea = All;
                }
                field(recalculate; Rec.Recalculate)
                {
                    Caption = 'Recalculate';
                    ToolTip = 'Specifies the recalculate for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(sequenceNoForward; Rec."Sequence No.(Forward)")
                {
                    Caption = 'Sequence No.(Forward)';
                    ToolTip = 'Specifies the sequence no.(forward) for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(sequenceNoBackward; Rec."Sequence No.(Backward)")
                {
                    Caption = 'Sequence No.(Backward)';
                    ToolTip = 'Specifies the sequence no.(backward) for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(fixedScrapQtyAccum; Rec."Fixed Scrap Qty. (Accum.)")
                {
                    Caption = 'Fixed Scrap Qty. (Accum.)';
                    ToolTip = 'Specifies the fixed scrap qty. (accum.) for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(scrapFactorPctAccumulated; Rec."Scrap Factor % (Accumulated)")
                {
                    Caption = 'Scrap Factor % (Accumulated)';
                    ToolTip = 'Specifies the scrap factor % (accumulated) for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(sequenceNoActual; Rec."Sequence No. (Actual)")
                {
                    Caption = 'Sequence No. (Actual)';
                    ToolTip = 'Specifies the sequence no. (actual) for this planning routing line record.';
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
                    ToolTip = 'Specifies the indirect cost % for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(overheadRate; Rec."Overhead Rate")
                {
                    Caption = 'Overhead Rate';
                    ToolTip = 'Specifies the overhead rate for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(unitCostPer; Rec."Unit Cost per")
                {
                    Caption = 'Unit Cost per';
                    ToolTip = 'Specifies the unit cost for this operation if it is different than the unit cost on the work center or machine center card.';
                    ApplicationArea = All;
                }
                field(outputQuantity; Rec."Output Quantity")
                {
                    Caption = 'Output Quantity';
                    ToolTip = 'Specifies the output quantity for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(startingTime; Rec."Starting Time")
                {
                    Caption = 'Starting Time';
                    ToolTip = 'Specifies the starting time for the operation for this planning routing line.';
                    ApplicationArea = All;
                }
                field(startingDate; Rec."Starting Date")
                {
                    Caption = 'Starting Date';
                    ToolTip = 'Specifies the starting date for the operation for this planning routing line.';
                    ApplicationArea = All;
                }
                field(endingTime; Rec."Ending Time")
                {
                    Caption = 'Ending Time';
                    ToolTip = 'Specifies the ending time of the operation for this planning routing line.';
                    ApplicationArea = All;
                }
                field(endingDate; Rec."Ending Date")
                {
                    Caption = 'Ending Date';
                    ToolTip = 'Specifies the ending date of the operation for this planning routing line.';
                    ApplicationArea = All;
                }
                field(unitCostCalculation; Rec."Unit Cost Calculation")
                {
                    Caption = 'Unit Cost Calculation';
                    ToolTip = 'Specifies the unit cost calculation for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(inputQuantity; Rec."Input Quantity")
                {
                    Caption = 'Input Quantity';
                    ToolTip = 'Specifies the input quantity for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(criticalPath; Rec."Critical Path")
                {
                    Caption = 'Critical Path';
                    ToolTip = 'Specifies the critical path for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(startingDateTime; Rec."Starting Date-Time")
                {
                    Caption = 'Starting Date-Time';
                    ToolTip = 'Specifies the starting date and the starting time, which are combined in a format called "starting date-time".';
                    ApplicationArea = All;
                }
                field(endingDateTime; Rec."Ending Date-Time")
                {
                    Caption = 'Ending Date-Time';
                    ToolTip = 'Specifies the ending date and the ending time, which are combined in a format called "ending date-time".';
                    ApplicationArea = All;
                }
                field(expectedOperationCostAmt; Rec."Expected Operation Cost Amt.")
                {
                    Caption = 'Expected Operation Cost Amt.';
                    ToolTip = 'Specifies the expected operation cost amt. for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(expectedCapacityOvhdCost; Rec."Expected Capacity Ovhd. Cost")
                {
                    Caption = 'Expected Capacity Ovhd. Cost';
                    ToolTip = 'Specifies the expected capacity ovhd. cost for this planning routing line record.';
                    ApplicationArea = All;
                }
                field(expectedCapacityNeed; Rec."Expected Capacity Need")
                {
                    Caption = 'Expected Capacity Need';
                    ToolTip = 'Specifies the expected capacity need for this planning routing line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
