namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Requisition;

page 91126 "ocpfRequisitionLines"
{
    PageType = API;
    Caption = 'Requisition Lines — the lines of requisition, planning and subcontracting worksheets: what to buy, produce or transfer, from which vendor or location, when, and the action message.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_purchasing';
    APIVersion = 'v3.1';
    EntityName = 'ocpfRequisitionLine';
    EntitySetName = 'ocpfRequisitionLines';
    SourceTable = "Requisition Line";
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
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                    ToolTip = 'Specifies the name of the journal batch, a personalized journal layout, that the entries were posted from.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the number of the requisition worksheet line.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the type of requisition worksheet line you are creating.';
                    ApplicationArea = All;
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies a code for an inventory location where the items that are being ordered will be registered.';
                    ApplicationArea = All;
                }
                field(replenishmentSystem; Rec."Replenishment System")
                {
                    Caption = 'Replenishment System';
                    ToolTip = 'Specifies which kind of order to use to create replenishment orders and order proposals.';
                    ApplicationArea = All;
                }
                field(supplyFrom; Rec."Supply From")
                {
                    Caption = 'Supply From';
                    ToolTip = 'Specifies a value, according to the selected replenishment system, before a supply order can be created for the line.';
                    ApplicationArea = All;
                }
                field(transferFromCode; Rec."Transfer-from Code")
                {
                    Caption = 'Transfer-from Code';
                    ToolTip = 'Specifies the code of the location that items are transferred from.';
                    ApplicationArea = All;
                }
                field(vendorNo; Rec."Vendor No.")
                {
                    Caption = 'Vendor No.';
                    ToolTip = 'Specifies the number of the vendor who will ship the items in the purchase order.';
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
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies text that describes the entry.';
                    ApplicationArea = All;
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                    ToolTip = 'Specifies additional text describing the entry, or a remark about the requisition worksheet line.';
                    ApplicationArea = All;
                }
                field(directUnitCost; Rec."Direct Unit Cost")
                {
                    Caption = 'Direct Unit Cost';
                    ToolTip = 'Specifies the cost of one unit of the selected item or resource.';
                    ApplicationArea = All;
                }
                field(dueDate; Rec."Due Date")
                {
                    Caption = 'Due Date';
                    ToolTip = 'Specifies the date when you can expect to receive the items.';
                    ApplicationArea = All;
                }
                field(requesterId; Rec."Requester ID")
                {
                    Caption = 'Requester ID';
                    ToolTip = 'Specifies the ID of the user who is ordering the items on the line.';
                    ApplicationArea = All;
                }
                field(confirmed; Rec.Confirmed)
                {
                    Caption = 'Confirmed';
                    ToolTip = 'Specifies whether the items on the line have been approved for purchase.';
                    ApplicationArea = All;
                }
                field(recurringMethod; Rec."Recurring Method")
                {
                    Caption = 'Recurring Method';
                    ToolTip = 'Specifies a recurring method, if you have indicated in the Recurring field that the worksheet is a recurring requisition worksheet.';
                    ApplicationArea = All;
                }
                field(expirationDate; Rec."Expiration Date")
                {
                    Caption = 'Expiration Date';
                    ToolTip = 'Specifies the last date on which the recurring requisition worksheet will be converted to a purchase order.';
                    ApplicationArea = All;
                }
                field(recurringFrequency; Rec."Recurring Frequency")
                {
                    Caption = 'Recurring Frequency';
                    ToolTip = 'Specifies a recurring frequency, if it is indicated in the Recurring field that the worksheet is a recurring requisition worksheet.';
                    ApplicationArea = All;
                }
                field(orderDate; Rec."Order Date")
                {
                    Caption = 'Order Date';
                    ToolTip = 'Specifies the date when the related order was created.';
                    ApplicationArea = All;
                }
                field(vendorItemNo; Rec."Vendor Item No.")
                {
                    Caption = 'Vendor Item No.';
                    ToolTip = 'Specifies the number that the vendor uses for this item.';
                    ApplicationArea = All;
                }
                field(salesOrderNo; Rec."Sales Order No.")
                {
                    Caption = 'Sales Order No.';
                    ToolTip = 'Specifies the sales order no. for this requisition line record.';
                    ApplicationArea = All;
                }
                field(salesOrderLineNo; Rec."Sales Order Line No.")
                {
                    Caption = 'Sales Order Line No.';
                    ToolTip = 'Specifies the sales order line no. for this requisition line record.';
                    ApplicationArea = All;
                }
                field(sellToCustomerNo; Rec."Sell-to Customer No.")
                {
                    Caption = 'Sell-to Customer No.';
                    ToolTip = 'Specifies the number of the customer.';
                    ApplicationArea = All;
                }
                field(shipToCode; Rec."Ship-to Code")
                {
                    Caption = 'Ship-to Code';
                    ToolTip = 'Specifies a code for an alternate shipment address if you want to ship to another address than the one that has been entered automatically. This field is also used in case of drop shipment.';
                    ApplicationArea = All;
                }
                field(orderAddressCode; Rec."Order Address Code")
                {
                    Caption = 'Order Address Code';
                    ToolTip = 'Specifies the order address of the related vendor.';
                    ApplicationArea = All;
                }
                field(currencyCode; Rec."Currency Code")
                {
                    Caption = 'Currency Code';
                    ToolTip = 'Specifies the currency code for the requisition lines.';
                    ApplicationArea = All;
                }
                field(currencyFactor; Rec."Currency Factor")
                {
                    Caption = 'Currency Factor';
                    ToolTip = 'Specifies the currency factor for this requisition line record.';
                    ApplicationArea = All;
                }
                field(reservedQuantity; Rec."Reserved Quantity")
                {
                    Caption = 'Reserved Quantity';
                    ToolTip = 'Specifies how many units of this item have been reserved.';
                    ApplicationArea = All;
                }
                field(purchaserCode; Rec."Purchaser Code")
                {
                    Caption = 'Purchaser Code';
                    ToolTip = 'Specifies which purchaser is assigned to the vendor.';
                    ApplicationArea = All;
                }
                field(dropShipment; Rec."Drop Shipment")
                {
                    Caption = 'Drop Shipment';
                    ToolTip = 'Specifies the drop shipment for this requisition line record.';
                    ApplicationArea = All;
                }
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
                    ToolTip = 'Specifies the dimension set id for this requisition line record.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the bin of the item on the line.';
                    ApplicationArea = All;
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                    ToolTip = 'Specifies the qty. per unit of measure for this requisition line record.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecision; Rec."Qty. Rounding Precision")
                {
                    Caption = 'Qty. Rounding Precision';
                    ToolTip = 'Specifies the qty. rounding precision for this requisition line record.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecisionBase; Rec."Qty. Rounding Precision (Base)")
                {
                    Caption = 'Qty. Rounding Precision (Base)';
                    ToolTip = 'Specifies the qty. rounding precision (base) for this requisition line record.';
                    ApplicationArea = All;
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                    ToolTip = 'Specifies that when the quantity field is updated, this field is updated.';
                    ApplicationArea = All;
                }
                field(reservedQtyBase; Rec."Reserved Qty. (Base)")
                {
                    Caption = 'Reserved Qty. (Base)';
                    ToolTip = 'Specifies that when the reserved quantity field is updated, this field is updated.';
                    ApplicationArea = All;
                }
                field(demandType; Rec."Demand Type")
                {
                    Caption = 'Demand Type';
                    ToolTip = 'Specifies the demand type for this requisition line record.';
                    ApplicationArea = All;
                }
                field(demandSubtype; Rec."Demand Subtype")
                {
                    Caption = 'Demand Subtype';
                    ToolTip = 'Specifies the demand subtype for this requisition line record.';
                    ApplicationArea = All;
                }
                field(demandOrderNo; Rec."Demand Order No.")
                {
                    Caption = 'Demand Order No.';
                    ToolTip = 'Specifies the number of the demanded order that represents the planning line.';
                    ApplicationArea = All;
                }
                field(demandLineNo; Rec."Demand Line No.")
                {
                    Caption = 'Demand Line No.';
                    ToolTip = 'Specifies the line number of the demand, such as a sales order line.';
                    ApplicationArea = All;
                }
                field(demandRefNo; Rec."Demand Ref. No.")
                {
                    Caption = 'Demand Ref. No.';
                    ToolTip = 'Specifies the demand ref. no. for this requisition line record.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the status for this requisition line record.';
                    ApplicationArea = All;
                }
                field(demandDate; Rec."Demand Date")
                {
                    Caption = 'Demand Date';
                    ToolTip = 'Specifies the demanded date of the demand that the planning line represents.';
                    ApplicationArea = All;
                }
                field(demandQuantity; Rec."Demand Quantity")
                {
                    Caption = 'Demand Quantity';
                    ToolTip = 'Specifies the quantity on the demand that the planning line represents.';
                    ApplicationArea = All;
                }
                field(demandQuantityBase; Rec."Demand Quantity (Base)")
                {
                    Caption = 'Demand Quantity (Base)';
                    ToolTip = 'Specifies the demand quantity (base) for this requisition line record.';
                    ApplicationArea = All;
                }
                field(neededQuantity; Rec."Needed Quantity")
                {
                    Caption = 'Needed Quantity';
                    ToolTip = 'Specifies the demand quantity that is not available and must be ordered to meet the demand represented on the planning line.';
                    ApplicationArea = All;
                }
                field(neededQuantityBase; Rec."Needed Quantity (Base)")
                {
                    Caption = 'Needed Quantity (Base)';
                    ToolTip = 'Specifies the needed quantity (base) for this requisition line record.';
                    ApplicationArea = All;
                }
                field(reserve; Rec.Reserve)
                {
                    Caption = 'Reserve';
                    ToolTip = 'Specifies whether the item on the planning line has a setting of Always in the Reserve field on its item card.';
                    ApplicationArea = All;
                }
                field(qtyPerUomDemand; Rec."Qty. per UOM (Demand)")
                {
                    Caption = 'Qty. per UOM (Demand)';
                    ToolTip = 'Specifies the qty. per uom (demand) for this requisition line record.';
                    ApplicationArea = All;
                }
                field(unitOfMeasureCodeDemand; Rec."Unit Of Measure Code (Demand)")
                {
                    Caption = 'Unit Of Measure Code (Demand)';
                    ToolTip = 'Specifies the unit of measure code (demand) for this requisition line record.';
                    ApplicationArea = All;
                }
                field(originalItemNo; Rec."Original Item No.")
                {
                    Caption = 'Original Item No.';
                    ToolTip = 'Specifies the original item no. for this requisition line record.';
                    ApplicationArea = All;
                }
                field(originalVariantCode; Rec."Original Variant Code")
                {
                    Caption = 'Original Variant Code';
                    ToolTip = 'Specifies the original variant code for this requisition line record.';
                    ApplicationArea = All;
                }
                field(level; Rec.Level)
                {
                    Caption = 'Level';
                    ToolTip = 'Specifies the level for this requisition line record.';
                    ApplicationArea = All;
                }
                field(demandQtyAvailable; Rec."Demand Qty. Available")
                {
                    Caption = 'Demand Qty. Available';
                    ToolTip = 'Specifies how many of the demand quantity are available.';
                    ApplicationArea = All;
                }
                field(userId; Rec."User ID")
                {
                    Caption = 'User ID';
                    ToolTip = 'Specifies the user id for this requisition line record.';
                    ApplicationArea = All;
                }
                field(itemCategoryCode; Rec."Item Category Code")
                {
                    Caption = 'Item Category Code';
                    ToolTip = 'Specifies the item category code for this requisition line record.';
                    ApplicationArea = All;
                }
                field(nonstock; Rec.Nonstock)
                {
                    Caption = 'Catalog';
                    ToolTip = 'Specifies the catalog for this requisition line record.';
                    ApplicationArea = All;
                }
                field(purchasingCode; Rec."Purchasing Code")
                {
                    Caption = 'Purchasing Code';
                    ToolTip = 'Specifies the code for a special procurement method, such as drop shipment.';
                    ApplicationArea = All;
                }
                field(transferShipmentDate; Rec."Transfer Shipment Date")
                {
                    Caption = 'Transfer Shipment Date';
                    ToolTip = 'Specifies the shipment date of the transfer order proposal.';
                    ApplicationArea = All;
                }
                field(priceCalculationMethod; Rec."Price Calculation Method")
                {
                    Caption = 'Price Calculation Method';
                    ToolTip = 'Specifies the method that will be used for price calculation in the requisition line.';
                    ApplicationArea = All;
                }
                field(lineDiscountPct; Rec."Line Discount %")
                {
                    Caption = 'Line Discount %';
                    ToolTip = 'Specifies the discount percentage that is granted for the item on the line.';
                    ApplicationArea = All;
                }
                field(blanketPurchOrderExists; Rec."Blanket Purch. Order Exists")
                {
                    Caption = 'Blanket Purch. Order Exists';
                    ToolTip = 'Specifies if a blanket purchase order exists for the item on the requisition line.';
                    ApplicationArea = All;
                }
                field(customSortingOrder; Rec."Custom Sorting Order")
                {
                    Caption = 'Custom Sorting Order';
                    ToolTip = 'Specifies the custom sorting order for this requisition line record.';
                    ApplicationArea = All;
                }
                field(mpsOrder; Rec."MPS Order")
                {
                    Caption = 'MPS Order';
                    ToolTip = 'Specifies whether the requisition worksheet line is an MPS order, that is, whether it is linked to a demand forecast or a sales order.';
                    ApplicationArea = All;
                }
                field(planningFlexibility; Rec."Planning Flexibility")
                {
                    Caption = 'Planning Flexibility';
                    ToolTip = 'Specifies whether the supply, represented by the requisition worksheet line, is considered by the planning system, when calculating action messages.';
                    ApplicationArea = All;
                }
                field(routingReferenceNo; Rec."Routing Reference No.")
                {
                    Caption = 'Routing Reference No.';
                    ToolTip = 'Specifies the routing reference no. for this requisition line record.';
                    ApplicationArea = All;
                }
                field(genProdPostingGroup; Rec."Gen. Prod. Posting Group")
                {
                    Caption = 'Gen. Prod. Posting Group';
                    ToolTip = 'Specifies the item''s product type to link transactions made for this item with the appropriate general ledger account according to the general posting setup.';
                    ApplicationArea = All;
                }
                field(genBusinessPostingGroup; Rec."Gen. Business Posting Group")
                {
                    Caption = 'Gen. Business Posting Group';
                    ToolTip = 'Specifies the code of the general business posting group to be used for the item when you post the planning worksheet.';
                    ApplicationArea = All;
                }
                field(lowLevelCode; Rec."Low-Level Code")
                {
                    Caption = 'Low-Level Code';
                    ToolTip = 'Specifies the planning level of this item entry in the planning worksheet.';
                    ApplicationArea = All;
                }
                field(originalQuantity; Rec."Original Quantity")
                {
                    Caption = 'Original Quantity';
                    ToolTip = 'Specifies the quantity stated on the production or purchase order, when an action message proposes to change the quantity on an order.';
                    ApplicationArea = All;
                }
                field(finishedQuantity; Rec."Finished Quantity")
                {
                    Caption = 'Finished Quantity';
                    ToolTip = 'Specifies the finished quantity for this requisition line record.';
                    ApplicationArea = All;
                }
                field(remainingQuantity; Rec."Remaining Quantity")
                {
                    Caption = 'Remaining Quantity';
                    ToolTip = 'Specifies the remaining quantity for this requisition line record.';
                    ApplicationArea = All;
                }
                field(originalDueDate; Rec."Original Due Date")
                {
                    Caption = 'Original Due Date';
                    ToolTip = 'Specifies the due date stated on the production or purchase order, when an action message proposes to reschedule an order.';
                    ApplicationArea = All;
                }
                field(startingDate; Rec."Starting Date")
                {
                    Caption = 'Starting Date';
                    ToolTip = 'Specifies the starting date of the manufacturing process, if the planned supply is a production order.';
                    ApplicationArea = All;
                }
                field(startingTime; Rec."Starting Time")
                {
                    Caption = 'Starting Time';
                    ToolTip = 'Specifies the starting time of the manufacturing process.';
                    ApplicationArea = All;
                }
                field(endingDate; Rec."Ending Date")
                {
                    Caption = 'Ending Date';
                    ToolTip = 'Specifies the ending date of the manufacturing process, if the planned supply is a production order.';
                    ApplicationArea = All;
                }
                field(endingTime; Rec."Ending Time")
                {
                    Caption = 'Ending Time';
                    ToolTip = 'Specifies the ending time for the manufacturing process.';
                    ApplicationArea = All;
                }
                field(indirectCostPct; Rec."Indirect Cost %")
                {
                    Caption = 'Indirect Cost %';
                    ToolTip = 'Specifies the indirect cost % for this requisition line record.';
                    ApplicationArea = All;
                }
                field(overheadRate; Rec."Overhead Rate")
                {
                    Caption = 'Overhead Rate';
                    ToolTip = 'Specifies the overhead rate for this requisition line record.';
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
                    ToolTip = 'Specifies the total costs for the requisition worksheet line.';
                    ApplicationArea = All;
                }
                field(refOrderNo; Rec."Ref. Order No.")
                {
                    Caption = 'Ref. Order No.';
                    ToolTip = 'Specifies the number of the relevant production or purchase order.';
                    ApplicationArea = All;
                }
                field(refOrderType; Rec."Ref. Order Type")
                {
                    Caption = 'Ref. Order Type';
                    ToolTip = 'Specifies whether the order is a purchase order, a production order, or a transfer order.';
                    ApplicationArea = All;
                }
                field(refOrderStatus; Rec."Ref. Order Status")
                {
                    Caption = 'Ref. Order Status';
                    ToolTip = 'Specifies the status of the production order.';
                    ApplicationArea = All;
                }
                field(refLineNo; Rec."Ref. Line No.")
                {
                    Caption = 'Ref. Line No.';
                    ToolTip = 'Specifies the number of the purchase or production order line.';
                    ApplicationArea = All;
                }
                field(noSeries; Rec."No. Series")
                {
                    Caption = 'No. Series';
                    ToolTip = 'Specifies the no. series for this requisition line record.';
                    ApplicationArea = All;
                }
                field(expectedComponentCostAmt; Rec."Expected Component Cost Amt.")
                {
                    Caption = 'Expected Component Cost Amt.';
                    ToolTip = 'Specifies the expected component cost amt. for this requisition line record.';
                    ApplicationArea = All;
                }
                field(finishedQtyBase; Rec."Finished Qty. (Base)")
                {
                    Caption = 'Finished Qty. (Base)';
                    ToolTip = 'Specifies the finished qty. (base) for this requisition line record.';
                    ApplicationArea = All;
                }
                field(remainingQtyBase; Rec."Remaining Qty. (Base)")
                {
                    Caption = 'Remaining Qty. (Base)';
                    ToolTip = 'Specifies the remaining qty. (base) for this requisition line record.';
                    ApplicationArea = All;
                }
                field(relatedToPlanningLine; Rec."Related to Planning Line")
                {
                    Caption = 'Related to Planning Line';
                    ToolTip = 'Specifies the related to planning line for this requisition line record.';
                    ApplicationArea = All;
                }
                field(planningLevel; Rec."Planning Level")
                {
                    Caption = 'Planning Level';
                    ToolTip = 'Indicates the planning level of the item in multi-level production orders. The planning level is calculated only for items that have Make-to-Order specified in the Manufacturing Policy field.';
                    ApplicationArea = All;
                }
                field(planningLineOrigin; Rec."Planning Line Origin")
                {
                    Caption = 'Planning Line Origin';
                    ToolTip = 'Specifies the planning line origin for this requisition line record.';
                    ApplicationArea = All;
                }
                field(actionMessage; Rec."Action Message")
                {
                    Caption = 'Action Message';
                    ToolTip = 'Specifies an action to take to rebalance the demand-supply situation.';
                    ApplicationArea = All;
                }
                field(acceptActionMessage; Rec."Accept Action Message")
                {
                    Caption = 'Accept Action Message';
                    ToolTip = 'Specifies whether to accept the action message proposed for the line.';
                    ApplicationArea = All;
                }
                field(netQuantityBase; Rec."Net Quantity (Base)")
                {
                    Caption = 'Net Quantity (Base)';
                    ToolTip = 'Specifies the net quantity (base) for this requisition line record.';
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
                field(orderPromisingId; Rec."Order Promising ID")
                {
                    Caption = 'Order Promising ID';
                    ToolTip = 'Specifies the order promising id for this requisition line record.';
                    ApplicationArea = All;
                }
                field(orderPromisingLineNo; Rec."Order Promising Line No.")
                {
                    Caption = 'Order Promising Line No.';
                    ToolTip = 'Specifies the order promising line no. for this requisition line record.';
                    ApplicationArea = All;
                }
                field(orderPromisingLineId; Rec."Order Promising Line ID")
                {
                    Caption = 'Order Promising Line ID';
                    ToolTip = 'Specifies the order promising line id for this requisition line record.';
                    ApplicationArea = All;
                }
                field(prodOrderNo; Rec."Prod. Order No.")
                {
                    Caption = 'Prod. Order No.';
                    ToolTip = 'Specifies the number of the related production order.';
                    ApplicationArea = All;
                }
                field(routingNo; Rec."Routing No.")
                {
                    Caption = 'Routing No.';
                    ToolTip = 'Specifies the routing no. for this requisition line record.';
                    ApplicationArea = All;
                }
                field(operationNo; Rec."Operation No.")
                {
                    Caption = 'Operation No.';
                    ToolTip = 'Specifies the operation number for this routing line.';
                    ApplicationArea = All;
                }
                field(workCenterNo; Rec."Work Center No.")
                {
                    Caption = 'Work Center No.';
                    ToolTip = 'Specifies the work center number of the journal line.';
                    ApplicationArea = All;
                }
                field(prodOrderLineNo; Rec."Prod. Order Line No.")
                {
                    Caption = 'Prod. Order Line No.';
                    ToolTip = 'Specifies the prod. order line no. for this requisition line record.';
                    ApplicationArea = All;
                }
                field(productionBomVersionCode; Rec."Production BOM Version Code")
                {
                    Caption = 'Production BOM Version Code';
                    ToolTip = 'Specifies the production bom version code for this requisition line record.';
                    ApplicationArea = All;
                }
                field(routingVersionCode; Rec."Routing Version Code")
                {
                    Caption = 'Routing Version Code';
                    ToolTip = 'Specifies the routing version code for this requisition line record.';
                    ApplicationArea = All;
                }
                field(routingType; Rec."Routing Type")
                {
                    Caption = 'Routing Type';
                    ToolTip = 'Specifies the routing type for this requisition line record.';
                    ApplicationArea = All;
                }
                field(scrapPct; Rec."Scrap %")
                {
                    Caption = 'Scrap %';
                    ToolTip = 'Specifies the scrap % for this requisition line record.';
                    ApplicationArea = All;
                }
                field(productionBomNo; Rec."Production BOM No.")
                {
                    Caption = 'Production BOM No.';
                    ToolTip = 'Specifies the production bom no. for this requisition line record.';
                    ApplicationArea = All;
                }
                field(expectedOperationCostAmt; Rec."Expected Operation Cost Amt.")
                {
                    Caption = 'Expected Operation Cost Amt.';
                    ToolTip = 'Specifies the expected operation cost amt. for this requisition line record.';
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
            }
        }
    }
}
