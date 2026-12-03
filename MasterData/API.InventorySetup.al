namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Setup;

page 91005 "ocpfInventorySetup"
{
    PageType = API;
    Caption = 'Inventory Setup — company-wide settings for inventory: costing and cost adjustment, location and variant rules, warehouse handling times, and number series for items, transfers, inventory documents and physical inventory orders. Always returns a single record.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfInventorySetup';
    EntitySetName = 'ocpfInventorySetup';
    SourceTable = "Inventory Setup";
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
                field(primaryKey; Rec."Primary Key")
                {
                    Caption = 'Primary Key';
                    ToolTip = 'Specifies the primary key for this inventory setup record.';
                    ApplicationArea = All;
                }
                field(automaticCostPosting; Rec."Automatic Cost Posting")
                {
                    Caption = 'Automatic Cost Posting';
                    ToolTip = 'Specifies if value entries are automatically posted to the inventory account, adjustment account, and COGS account in the general ledger when an item transaction is posted. Alternatively, you can manually post the values at regular intervals with the Post Inventory Cost to G/L batch job. Note that costs must be adjusted before posting to the general ledger.';
                    ApplicationArea = All;
                }
                field(locationMandatory; Rec."Location Mandatory")
                {
                    Caption = 'Location Mandatory';
                    ToolTip = 'Specifies if a location code is required when posting item transactions. This field, together with the Components at Location field in the Manufacturing Setup window, is very important in governing how the planning system handles demand lines with/without location codes. For more information, see "Planning with or without Locations" in Help.';
                    ApplicationArea = All;
                }
                field(itemNos; Rec."Item Nos.")
                {
                    Caption = 'Item Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to items.';
                    ApplicationArea = All;
                }
                field(automaticCostAdjustment; Rec."Automatic Cost Adjustment")
                {
                    Caption = 'Automatic Cost Adjustment';
                    ToolTip = 'Specifies if item value entries are automatically adjusted when an item transaction is posted. This ensures correct inventory valuation in the general ledger, so that sales and profit statistics are up to date. The cost adjustment forwards any cost changes from inbound entries, such as those for purchases or production output, to the related outbound entries, such as sales or transfers. To minimize reduced performance during posting, select a time option to define how far back in time from the work date an inbound transaction can occur to potentially trigger adjustment of related outbound value entries. Alternatively, you can manually adjust costs at regular intervals with the Adjust Cost - Item Entries batch job.';
                    ApplicationArea = All;
                }
                field(costAdjustmentLogging; Rec."Cost Adjustment Logging")
                {
                    Caption = 'Cost Adjustment Logging';
                    ToolTip = 'Specifies if you want to log cost adjustments runs. Disabled: No logging. Errors Only: The program will only log cost adjustment runs that have errors. All: The program will log all cost adjustment runs.';
                    ApplicationArea = All;
                }
                field(currentDemandForecast; Rec."Current Demand Forecast")
                {
                    Caption = 'Current Demand Forecast';
                    ToolTip = 'Specifies the name of the relevant demand forecast to use to calculate a plan.';
                    ApplicationArea = All;
                }
                field(useForecastOnVariants; Rec."Use Forecast on Variants")
                {
                    Caption = 'Use forecast on variants';
                    ToolTip = 'Specifies that actual demand for the selected demand forecast is nettet for the specified item variant. If you leave the check box empty, the program regards the demand forecast as valid for all variants.';
                    ApplicationArea = All;
                }
                field(useForecastOnLocations; Rec."Use Forecast on Locations")
                {
                    Caption = 'Use forecast on locations';
                    ToolTip = 'Specifies that actual demand for the selected demand forecast is nettet for the specified location only. If you leave the check box empty, the program regards the demand forecast as valid for all locations.';
                    ApplicationArea = All;
                }
                field(combinedMpsMrpCalculation; Rec."Combined MPS/MRP Calculation")
                {
                    Caption = 'Combined MPS/MRP Calculation';
                    ToolTip = 'Specifies if both master production schedule and material requirements plan are run when you choose the Calc. Regenerative Plan action in the planning worksheet.';
                    ApplicationArea = All;
                }
                field(preventNegativeInventory; Rec."Prevent Negative Inventory")
                {
                    Caption = 'Prevent Negative Inventory';
                    ToolTip = 'Specifies whether you can post a transaction that will bring the item''s inventory below zero. Negative inventory is always prevented for Consumption and Transfer type transactions.';
                    ApplicationArea = All;
                }
                field(defaultDampenerPct; Rec."Default Dampener %")
                {
                    Caption = 'Default Dampener %';
                    ToolTip = 'Specifies a percentage of an item''s lot size by which an existing supply must change before a planning suggestion is made.';
                    ApplicationArea = All;
                }
                field(defaultSafetyLeadTime; Rec."Default Safety Lead Time")
                {
                    Caption = 'Default Safety Lead Time';
                    ToolTip = 'Specifies a time period that is added to the lead time of all items that do not have another value specified in the Safety Lead Time field.';
                    ApplicationArea = All;
                }
                field(blankOverflowLevel; Rec."Blank Overflow Level")
                {
                    Caption = 'Blank Overflow Level';
                    ToolTip = 'Specifies how the planning system should react if the Overflow Level field on the item or SKU card is empty.';
                    ApplicationArea = All;
                }
                field(defaultDampenerPeriod; Rec."Default Dampener Period")
                {
                    Caption = 'Default Dampener Period';
                    ToolTip = 'Specifies a period of time during which you do not want the planning system to propose to reschedule existing supply order''s forward. This value in this field applies to all items except for items that have a different value in the Dampener Period field on the item card. When a dampener time is set, an order is only rescheduled when the defined dampener time has passed since the order s original due date. Note: The dampener time that is applied to an item can never be higher than the value in the item''s Lot Accumulation Period field. This is because the inventory build-up time that occurs during a dampener period would conflict with the build-up period defined by the item''s lot accumulation period. Accordingly, the default dampener period generally applies to all items. However, if an item''s lot accumulation period is shorter than the default dampener period, then the item''s dampener time equals its lot accumulation period.';
                    ApplicationArea = All;
                }
                field(variantMandatoryIfExists; Rec."Variant Mandatory if Exists")
                {
                    Caption = 'Variant Mandatory if Exists';
                    ToolTip = 'Specifies whether a variant must be selected if variants exist for an item. This is the default setting for all items. However, the same option is available on the Item Card page for items. That setting applies to the specific item. ';
                    ApplicationArea = All;
                }
                field(skipPromptToCreateItem; Rec."Skip Prompt to Create Item")
                {
                    Caption = 'Skip Prompt to Create Item';
                    ToolTip = 'Specifies if a message about creating a new item card appears when you enter an item number that does not exist.';
                    ApplicationArea = All;
                }
                field(copyItemDescrToEntries; Rec."Copy Item Descr. to Entries")
                {
                    Caption = 'Copy Item Descr. to Entries';
                    ToolTip = 'Specifies if you want the description on item cards to be copied to item ledger entries during posting.';
                    ApplicationArea = All;
                }
                field(allowInventoryAdjustment; Rec."Allow Inventory Adjustment")
                {
                    Caption = 'Allow Inventory Adjustment';
                    ToolTip = 'Specifies if you want to allow manual adjustment of the inventory in the item card.';
                    ApplicationArea = All;
                }
                field(invtCostJnlTemplateName; Rec."Invt. Cost Jnl. Template Name")
                {
                    Caption = 'Invt. Cost Jnl. Template Name';
                    ToolTip = 'Specifies the invt. cost jnl. template name for this inventory setup record.';
                    ApplicationArea = All;
                }
                field(invtCostJnlBatchName; Rec."Invt. Cost Jnl. Batch Name")
                {
                    Caption = 'Jnl. Batch Name Cost Posting';
                    ToolTip = 'Specifies the name of the journal batch to use for automatic and expected cost posting.';
                    ApplicationArea = All;
                }
                field(transferOrderNos; Rec."Transfer Order Nos.")
                {
                    Caption = 'Transfer Order Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to transfer orders.';
                    ApplicationArea = All;
                }
                field(postedTransferShptNos; Rec."Posted Transfer Shpt. Nos.")
                {
                    Caption = 'Posted Transfer Shpt. Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to posted transfer shipments.';
                    ApplicationArea = All;
                }
                field(postedTransferRcptNos; Rec."Posted Transfer Rcpt. Nos.")
                {
                    Caption = 'Posted Transfer Rcpt. Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to posted transfer receipts.';
                    ApplicationArea = All;
                }
                field(copyCommentsOrderToShpt; Rec."Copy Comments Order to Shpt.")
                {
                    Caption = 'Copy Comments Order to Shpt.';
                    ToolTip = 'Specifies that you want to copy the comments entered on the transfer order to the transfer shipment.';
                    ApplicationArea = All;
                }
                field(copyCommentsOrderToRcpt; Rec."Copy Comments Order to Rcpt.")
                {
                    Caption = 'Copy Comments Order to Rcpt.';
                    ToolTip = 'Specifies that you want to copy the comments entered on the transfer order to the transfer receipt.';
                    ApplicationArea = All;
                }
                field(nonstockItemNos; Rec."Nonstock Item Nos.")
                {
                    Caption = 'Catalog Item Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to catalog items.';
                    ApplicationArea = All;
                }
                field(outboundWhseHandlingTime; Rec."Outbound Whse. Handling Time")
                {
                    Caption = 'Outbound Whse. Handling Time';
                    ToolTip = 'Specifies a date formula that calculates the time it takes to get items ready to ship. The time element is used to calculate the delivery date as follows: Shipment Date + Outbound Warehouse Handling Time = Planned Shipment Date + Shipping Time = Planned Delivery Date.';
                    ApplicationArea = All;
                }
                field(inboundWhseHandlingTime; Rec."Inbound Whse. Handling Time")
                {
                    Caption = 'Inbound Whse. Handling Time';
                    ToolTip = 'Specifies a date formula that calculates the time it takes to make items available in inventory after they have been received. The time element is used to calculate the expected receipt date as follows: Order Date + Lead Time Calculation = Planned Receipt Date + Inbound Warehouse Handling Time + Safety Lead Time = Expected Receipt Date.';
                    ApplicationArea = All;
                }
                field(expectedCostPostingToGL; Rec."Expected Cost Posting to G/L")
                {
                    Caption = 'Expected Cost Posting to G/L';
                    ToolTip = 'Specifies if value entries originating from receipt or shipment posting, but not from invoice posting are recoded in the general ledger. Expected costs represent the estimation of, for example, a purchased item''s cost that you record before you receive the invoice for the item. To post expected costs, interim accounts must exist in the general ledger for the relevant posting groups. Expected costs are only managed for item transactions, not for immaterial transaction types, such as capacity and item charges.';
                    ApplicationArea = All;
                }
                field(defaultCostingMethod; Rec."Default Costing Method")
                {
                    Caption = 'Default Costing Method';
                    ToolTip = 'Change costing method.';
                    ApplicationArea = All;
                }
                field(averageCostCalcType; Rec."Average Cost Calc. Type")
                {
                    Caption = 'Average Cost Calc. Type';
                    ToolTip = 'Specifies how costs are calculated for items using the Average costing method. Item: One average cost per item in the company is calculated. Item & Location & Variant: An average cost per item for each location and for each variant of the item in the company is calculated. This means that the average cost of this item depends on where it is stored and which variant, such as color, of the item you have selected.';
                    ApplicationArea = All;
                }
                field(averageCostPeriod; Rec."Average Cost Period")
                {
                    Caption = 'Average Cost Period';
                    ToolTip = 'Specifies the period of time used to calculate the weighted average cost of items that apply the average costing method. All inventory decreases that were posted within an average cost period will receive the average cost calculated for that period. If you change the average cost period, only open fiscal years will be affected.';
                    ApplicationArea = All;
                }
                field(allowInvtDocReservation; Rec."Allow Invt. Doc. Reservation")
                {
                    Caption = 'Allow Invt. Doc. Reservation';
                    ToolTip = 'Specifies if you want to allow reservation for inventory receipts and shipments.';
                    ApplicationArea = All;
                }
                field(invtReceiptNos; Rec."Invt. Receipt Nos.")
                {
                    Caption = 'Invt. Receipt Nos.';
                    ToolTip = 'Specifies the number series from which numbers are assigned to new records.';
                    ApplicationArea = All;
                }
                field(postedInvtReceiptNos; Rec."Posted Invt. Receipt Nos.")
                {
                    Caption = 'Posted Invt. Receipt Nos.';
                    ToolTip = 'Specifies the number series from which numbers are assigned to new records.';
                    ApplicationArea = All;
                }
                field(invtShipmentNos; Rec."Invt. Shipment Nos.")
                {
                    Caption = 'Invt. Shipment Nos.';
                    ToolTip = 'Specifies the number series from which numbers are assigned to new records.';
                    ApplicationArea = All;
                }
                field(postedInvtShipmentNos; Rec."Posted Invt. Shipment Nos.")
                {
                    Caption = 'Posted Invt. Shipment Nos.';
                    ToolTip = 'Specifies the number series from which numbers are assigned to new records.';
                    ApplicationArea = All;
                }
                field(copyCommentsToInvtDoc; Rec."Copy Comments to Invt. Doc.")
                {
                    Caption = 'Copy Comments to Invt. Doc.';
                    ToolTip = 'Specifies that you want to copy the comments entered on the inventory document to the posted document.';
                    ApplicationArea = All;
                }
                field(directTransferPosting; Rec."Direct Transfer Posting")
                {
                    Caption = 'Direct Transfer Posting';
                    ToolTip = 'Specifies if Direct Transfer will be posted as Shipment and Receipt or as single Direct Transfer document. There are different restrictions associated with different modes, for example Directed Transfer document does not support partial posting.';
                    ApplicationArea = All;
                }
                field(postedDirectTransNos; Rec."Posted Direct Trans. Nos.")
                {
                    Caption = 'Posted Direct Trans. Nos.';
                    ToolTip = 'Specifies the number series from which numbers are assigned to new records.';
                    ApplicationArea = All;
                }
                field(packageNos; Rec."Package Nos.")
                {
                    Caption = 'Package Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to item tracking packages.';
                    ApplicationArea = All;
                }
                field(physInvtOrderNos; Rec."Phys. Invt. Order Nos.")
                {
                    Caption = 'Phys. Invt. Order Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to physical inventory orders.';
                    ApplicationArea = All;
                }
                field(postedPhysInvtOrderNos; Rec."Posted Phys. Invt. Order Nos.")
                {
                    Caption = 'Posted Phys. Invt. Order Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to physical inventory orders when they are posted.';
                    ApplicationArea = All;
                }
                field(packageCaption; Rec."Package Caption")
                {
                    Caption = 'Package Caption';
                    ToolTip = 'Specifies the alternative caption of Package tracking dimension that you want to use for captions for this dimension. For example, Size.';
                    ApplicationArea = All;
                }
                field(itemGroupDimensionCode; Rec."Item Group Dimension Code")
                {
                    Caption = 'Item Group Dimension Code';
                    ToolTip = 'Specifies the dimension code that you want to use for product groups in analysis reports.';
                    ApplicationArea = All;
                }
                field(inventoryPutAwayNos; Rec."Inventory Put-away Nos.")
                {
                    Caption = 'Inventory Put-away Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to inventory put-always.';
                    ApplicationArea = All;
                }
                field(inventoryPickNos; Rec."Inventory Pick Nos.")
                {
                    Caption = 'Inventory Pick Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to inventory picks.';
                    ApplicationArea = All;
                }
                field(postedInvtPutAwayNos; Rec."Posted Invt. Put-away Nos.")
                {
                    Caption = 'Posted Invt. Put-away Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to posted inventory put-always.';
                    ApplicationArea = All;
                }
                field(postedInvtPickNos; Rec."Posted Invt. Pick Nos.")
                {
                    Caption = 'Posted Invt. Pick Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to posted inventory picks.';
                    ApplicationArea = All;
                }
                field(inventoryMovementNos; Rec."Inventory Movement Nos.")
                {
                    Caption = 'Inventory Movement Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to inventory movements.';
                    ApplicationArea = All;
                }
                field(registeredInvtMovementNos; Rec."Registered Invt. Movement Nos.")
                {
                    Caption = 'Registered Invt. Movement Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to registered inventory movements.';
                    ApplicationArea = All;
                }
                field(internalMovementNos; Rec."Internal Movement Nos.")
                {
                    Caption = 'Internal Movement Nos.';
                    ToolTip = 'Specifies the number series that will be used to assign numbers to internal movements.';
                    ApplicationArea = All;
                }
                field(disableCostAdjmtSignals; Rec."Disable Cost Adjmt. Signals")
                {
                    Caption = 'Disable cost adjustment signals logging';
                    ToolTip = 'Specifies whether cost adjustment signals logging should be disabled.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
