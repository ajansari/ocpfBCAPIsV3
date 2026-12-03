namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Journal;

page 91035 "ocpfItemReclassJournalLines"
{
    PageType = API;
    Caption = 'Item Reclassification Journal Lines — item journal lines with Entry Type Transfer, which move items between locations, bins, dimensions, or lot and serial numbers. A filtered view of ocpfItemJournalLines.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfItemReclassJournalLine';
    EntitySetName = 'ocpfItemReclassJournalLines';
    SourceTable = "Item Journal Line";
    SourceTableView = where("Entry Type" = const(Transfer));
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
                field(journalTemplateName; Rec."Journal Template Name")
                {
                    Caption = 'Journal Template Name';
                    ToolTip = 'Specifies the name of the journal template, the basis of the journal batch, that the entries were posted from.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the number of the journal line.';
                    ApplicationArea = All;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the number of the item on the journal line.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the posting date for the entry.';
                    ApplicationArea = All;
                }
                field(entryType; Rec."Entry Type")
                {
                    Caption = 'Entry Type';
                    ToolTip = 'Specifies the type of transaction that will be posted from the item journal line.';
                    ApplicationArea = All;
                }
                field(sourceNo; Rec."Source No.")
                {
                    Caption = 'Source No.';
                    ToolTip = 'Specifies the source no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ToolTip = 'Specifies a document number for the journal line.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the item on the journal line.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the code for the inventory location where the item on the journal line will be registered.';
                    ApplicationArea = All;
                }
                field(inventoryPostingGroup; Rec."Inventory Posting Group")
                {
                    Caption = 'Inventory Posting Group';
                    ToolTip = 'Specifies the inventory posting group for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(sourcePostingGroup; Rec."Source Posting Group")
                {
                    Caption = 'Source Posting Group';
                    ToolTip = 'Specifies the source posting group for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the number of units of the item to be included on the journal line.';
                    ApplicationArea = All;
                }
                field(invoicedQuantity; Rec."Invoiced Quantity")
                {
                    Caption = 'Invoiced Quantity';
                    ToolTip = 'Specifies the invoiced quantity for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(unitAmount; Rec."Unit Amount")
                {
                    Caption = 'Unit Amount';
                    ToolTip = 'Specifies the price of one unit of the item on the journal line.';
                    ApplicationArea = All;
                }
                field(unitCost; Rec."Unit Cost")
                {
                    Caption = 'Unit Cost';
                    ToolTip = 'Specifies the cost of one unit of the item or resource on the line.';
                    ApplicationArea = All;
                }
                field(amount; Rec.Amount)
                {
                    Caption = 'Amount';
                    ToolTip = 'Specifies the line''s net amount.';
                    ApplicationArea = All;
                }
                field(discountAmount; Rec."Discount Amount")
                {
                    Caption = 'Discount Amount';
                    ToolTip = 'Specifies the discount amount of this entry on the line.';
                    ApplicationArea = All;
                }
                field(salespersPurchCode; Rec."Salespers./Purch. Code")
                {
                    Caption = 'Salespers./Purch. Code';
                    ToolTip = 'Specifies the code for the salesperson or purchaser who is linked to the sale or purchase on the journal line.';
                    ApplicationArea = All;
                }
                field(sourceCode; Rec."Source Code")
                {
                    Caption = 'Source Code';
                    ToolTip = 'Specifies the source code for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(appliesToEntry; Rec."Applies-to Entry")
                {
                    Caption = 'Applies-to Entry';
                    ToolTip = 'Specifies if the quantity on the journal line must be applied to an already-posted entry. In that case, enter the entry number that the quantity will be applied to.';
                    ApplicationArea = All;
                }
                field(itemShptEntryNo; Rec."Item Shpt. Entry No.")
                {
                    Caption = 'Item Shpt. Entry No.';
                    ToolTip = 'Specifies the item shpt. entry no. for this item reclassification journal line record.';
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
                field(indirectCostPct; Rec."Indirect Cost %")
                {
                    Caption = 'Indirect Cost %';
                    ToolTip = 'Specifies the percentage of the item''s last purchase cost that includes indirect costs, such as freight that is associated with the purchase of the item.';
                    ApplicationArea = All;
                }
                field(sourceType; Rec."Source Type")
                {
                    Caption = 'Source Type';
                    ToolTip = 'Specifies the source type for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(shptMethodCode; Rec."Shpt. Method Code")
                {
                    Caption = 'Shpt. Method Code';
                    ToolTip = 'Specifies the shpt. method code for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                    ToolTip = 'Specifies the name of the journal batch, a personalized journal layout, that the entries were posted from.';
                    ApplicationArea = All;
                }
                field(reasonCode; Rec."Reason Code")
                {
                    Caption = 'Reason Code';
                    ToolTip = 'Specifies the reason code, a supplementary source code that enables you to trace the entry.';
                    ApplicationArea = All;
                }
                field(recurringMethod; Rec."Recurring Method")
                {
                    Caption = 'Recurring Method';
                    ToolTip = 'Specifies a recurring method, if you have indicated that the journal is recurring.';
                    ApplicationArea = All;
                }
                field(expirationDate; Rec."Expiration Date")
                {
                    Caption = 'Expiration Date';
                    ToolTip = 'Specifies the expiration date, if any, of the item carrying the item tracking number.';
                    ApplicationArea = All;
                }
                field(recurringFrequency; Rec."Recurring Frequency")
                {
                    Caption = 'Recurring Frequency';
                    ToolTip = 'Specifies a recurring frequency if you have indicated that the journal is recurring.';
                    ApplicationArea = All;
                }
                field(dropShipment; Rec."Drop Shipment")
                {
                    Caption = 'Drop Shipment';
                    ToolTip = 'Specifies the drop shipment for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(transactionType; Rec."Transaction Type")
                {
                    Caption = 'Transaction Type';
                    ToolTip = 'Specifies the type of transaction that the document represents, for the purpose of reporting to INTRASTAT.';
                    ApplicationArea = All;
                }
                field(transportMethod; Rec."Transport Method")
                {
                    Caption = 'Transport Method';
                    ToolTip = 'Specifies the transport method, for the purpose of reporting to INTRASTAT.';
                    ApplicationArea = All;
                }
                field(countryRegionCode; Rec."Country/Region Code")
                {
                    Caption = 'Country/Region Code';
                    ToolTip = 'Specifies the country/region of the address.';
                    ApplicationArea = All;
                }
                field(newLocationCode; Rec."New Location Code")
                {
                    Caption = 'New Location Code';
                    ToolTip = 'Specifies the new location to link the items on this journal line.';
                    ApplicationArea = All;
                }
                field(newShortcutDimension1Code; Rec."New Shortcut Dimension 1 Code")
                {
                    Caption = 'New Shortcut Dimension 1 Code';
                    ToolTip = 'Specifies the new dimension value code that will link to the items on the journal line.';
                    ApplicationArea = All;
                }
                field(newShortcutDimension2Code; Rec."New Shortcut Dimension 2 Code")
                {
                    Caption = 'New Shortcut Dimension 2 Code';
                    ToolTip = 'Specifies the new dimension value code that will link to the items on the journal line.';
                    ApplicationArea = All;
                }
                field(qtyCalculated; Rec."Qty. (Calculated)")
                {
                    Caption = 'Qty. (Calculated)';
                    ToolTip = 'Specifies the quantity on hand of the item.';
                    ApplicationArea = All;
                }
                field(qtyPhysInventory; Rec."Qty. (Phys. Inventory)")
                {
                    Caption = 'Qty. (Phys. Inventory)';
                    ToolTip = 'Specifies the quantity on hand of the item as determined from a physical count.';
                    ApplicationArea = All;
                }
                field(lastItemLedgerEntryNo; Rec."Last Item Ledger Entry No.")
                {
                    Caption = 'Last Item Ledger Entry No.';
                    ToolTip = 'Specifies the last item ledger entry no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(physInventory; Rec."Phys. Inventory")
                {
                    Caption = 'Phys. Inventory';
                    ToolTip = 'Specifies the phys. inventory for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(genBusPostingGroup; Rec."Gen. Bus. Posting Group")
                {
                    Caption = 'Gen. Bus. Posting Group';
                    ToolTip = 'Specifies the vendor''s or customer''s trade type to link transactions made for this business partner with the appropriate general ledger account according to the general posting setup.';
                    ApplicationArea = All;
                }
                field(genProdPostingGroup; Rec."Gen. Prod. Posting Group")
                {
                    Caption = 'Gen. Prod. Posting Group';
                    ToolTip = 'Specifies the item''s product type to link transactions made for this item with the appropriate general ledger account according to the general posting setup.';
                    ApplicationArea = All;
                }
                field(entryExitPoint; Rec."Entry/Exit Point")
                {
                    Caption = 'Entry/Exit Point';
                    ToolTip = 'Specifies the entry/exit point for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(documentDate; Rec."Document Date")
                {
                    Caption = 'Document Date';
                    ToolTip = 'Specifies the date when the related document was created.';
                    ApplicationArea = All;
                }
                field(externalDocumentNo; Rec."External Document No.")
                {
                    Caption = 'External Document No.';
                    ToolTip = 'Specifies a document number that refers to the customer''s or vendor''s numbering system.';
                    ApplicationArea = All;
                }
                field("area"; Rec.Area)
                {
                    Caption = 'Area';
                    ToolTip = 'Specifies the area for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(transactionSpecification; Rec."Transaction Specification")
                {
                    Caption = 'Transaction Specification';
                    ToolTip = 'Specifies the transaction specification for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(postingNoSeries; Rec."Posting No. Series")
                {
                    Caption = 'Posting No. Series';
                    ToolTip = 'Specifies the posting no. series for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(reservedQuantity; Rec."Reserved Quantity")
                {
                    Caption = 'Reserved Quantity';
                    ToolTip = 'Specifies the reserved quantity for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(unitCostAcy; Rec."Unit Cost (ACY)")
                {
                    Caption = 'Unit Cost (ACY)';
                    ToolTip = 'Specifies the unit cost (acy) for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(sourceCurrencyCode; Rec."Source Currency Code")
                {
                    Caption = 'Source Currency Code';
                    ToolTip = 'Specifies the source currency code for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(documentType; Rec."Document Type")
                {
                    Caption = 'Document Type';
                    ToolTip = 'Specifies the document type for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(documentLineNo; Rec."Document Line No.")
                {
                    Caption = 'Document Line No.';
                    ToolTip = 'Specifies the document line no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(vatReportingDate; Rec."VAT Reporting Date")
                {
                    Caption = 'VAT Date';
                    ToolTip = 'Specifies the vat date for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(orderType; Rec."Order Type")
                {
                    Caption = 'Order Type';
                    ToolTip = 'Specifies the order type for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(orderNo; Rec."Order No.")
                {
                    Caption = 'Order No.';
                    ToolTip = 'Specifies the number of the order that created the entry.';
                    ApplicationArea = All;
                }
                field(orderLineNo; Rec."Order Line No.")
                {
                    Caption = 'Order Line No.';
                    ToolTip = 'Specifies the line number of the order that created the entry.';
                    ApplicationArea = All;
                }
                field(appliesToRemQuantity; Rec."Applies-to Rem. Quantity")
                {
                    Caption = 'Applies-to Remaining Quantity';
                    ToolTip = 'Specifies the applies-to remaining quantity for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
                    ToolTip = 'Specifies the dimension set id for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(newDimensionSetId; Rec."New Dimension Set ID")
                {
                    Caption = 'New Dimension Set ID';
                    ToolTip = 'Specifies the new dimension set id for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(assembleToOrder; Rec."Assemble to Order")
                {
                    Caption = 'Assemble to Order';
                    ToolTip = 'Specifies the assemble to order for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(jobNo; Rec."Job No.")
                {
                    Caption = 'Project No.';
                    ToolTip = 'Specifies the project no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(jobTaskNo; Rec."Job Task No.")
                {
                    Caption = 'Project Task No.';
                    ToolTip = 'Specifies the project task no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(jobPurchase; Rec."Job Purchase")
                {
                    Caption = 'Project Purchase';
                    ToolTip = 'Specifies the project purchase for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(jobContractEntryNo; Rec."Job Contract Entry No.")
                {
                    Caption = 'Project Contract Entry No.';
                    ToolTip = 'Specifies the project contract entry no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(variantCode; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the bin where the items are picked or put away.';
                    ApplicationArea = All;
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                    ToolTip = 'Specifies the number of base units of measure in the unit of measure specified for the item on the journal line.';
                    ApplicationArea = All;
                }
                field(newBinCode; Rec."New Bin Code")
                {
                    Caption = 'New Bin Code';
                    ToolTip = 'Specifies the new bin code to link to the items on this journal line.';
                    ApplicationArea = All;
                }
                field(unitOfMeasureCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                    ApplicationArea = All;
                }
                field(derivedFromBlanketOrder; Rec."Derived from Blanket Order")
                {
                    Caption = 'Derived from Blanket Order';
                    ToolTip = 'Specifies the derived from blanket order for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecision; Rec."Qty. Rounding Precision")
                {
                    Caption = 'Qty. Rounding Precision';
                    ToolTip = 'Specifies the qty. rounding precision for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(qtyRoundingPrecisionBase; Rec."Qty. Rounding Precision (Base)")
                {
                    Caption = 'Qty. Rounding Precision (Base)';
                    ToolTip = 'Specifies the qty. rounding precision (base) for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                    ToolTip = 'Specifies the quantity (base) for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(invoicedQtyBase; Rec."Invoiced Qty. (Base)")
                {
                    Caption = 'Invoiced Qty. (Base)';
                    ToolTip = 'Specifies the invoiced qty. (base) for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(reservedQtyBase; Rec."Reserved Qty. (Base)")
                {
                    Caption = 'Reserved Qty. (Base)';
                    ToolTip = 'Specifies the quantity of the item reserved for the line.';
                    ApplicationArea = All;
                }
                field(level; Rec.Level)
                {
                    Caption = 'Level';
                    ToolTip = 'Specifies the level for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(flushingMethod; Rec."Flushing Method")
                {
                    Caption = 'Flushing Method';
                    ToolTip = 'Specifies how consumption of the item (component) is calculated and handled in production processes. Manual: Enter and post consumption in the consumption journal manually. Forward: Automatically posts consumption according to the production order component lines when the first operation starts. Backward: Automatically calculates and posts consumption according to the production order component lines when the production order is finished. Pick + Forward / Pick + Backward: Variations with warehousing.';
                    ApplicationArea = All;
                }
                field(changedByUser; Rec."Changed by User")
                {
                    Caption = 'Changed by User';
                    ToolTip = 'Specifies the changed by user for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(originallyOrderedNo; Rec."Originally Ordered No.")
                {
                    Caption = 'Originally Ordered No.';
                    ToolTip = 'Specifies the originally ordered no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(originallyOrderedVarCode; Rec."Originally Ordered Var. Code")
                {
                    Caption = 'Originally Ordered Var. Code';
                    ToolTip = 'Specifies the originally ordered var. code for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(outOfStockSubstitution; Rec."Out-of-Stock Substitution")
                {
                    Caption = 'Out-of-Stock Substitution';
                    ToolTip = 'Specifies the out-of-stock substitution for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(itemCategoryCode; Rec."Item Category Code")
                {
                    Caption = 'Item Category Code';
                    ToolTip = 'Specifies the item category code for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(nonstock; Rec.Nonstock)
                {
                    Caption = 'Catalog';
                    ToolTip = 'Specifies the catalog for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(purchasingCode; Rec."Purchasing Code")
                {
                    Caption = 'Purchasing Code';
                    ToolTip = 'Specifies the purchasing code for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(itemReferenceNo; Rec."Item Reference No.")
                {
                    Caption = 'Item Reference No.';
                    ToolTip = 'Specifies a reference to the item number as defined by the item''s barcode.';
                    ApplicationArea = All;
                }
                field(itemReferenceUnitOfMeasure; Rec."Item Reference Unit of Measure")
                {
                    Caption = 'Item Reference Unit of Measure';
                    ToolTip = 'Specifies the item reference unit of measure for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(itemReferenceType; Rec."Item Reference Type")
                {
                    Caption = 'Item Reference Type';
                    ToolTip = 'Specifies the item reference type for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(itemReferenceTypeNo; Rec."Item Reference Type No.")
                {
                    Caption = 'Item Reference Type No.';
                    ToolTip = 'Specifies the item reference type no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(plannedDeliveryDate; Rec."Planned Delivery Date")
                {
                    Caption = 'Planned Delivery Date';
                    ToolTip = 'Specifies the planned delivery date for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(orderDate; Rec."Order Date")
                {
                    Caption = 'Order Date';
                    ToolTip = 'Specifies the order date for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(valueEntryType; Rec."Value Entry Type")
                {
                    Caption = 'Value Entry Type';
                    ToolTip = 'Specifies the value entry type for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(itemChargeNo; Rec."Item Charge No.")
                {
                    Caption = 'Item Charge No.';
                    ToolTip = 'Specifies the item charge no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(inventoryValueCalculated; Rec."Inventory Value (Calculated)")
                {
                    Caption = 'Inventory Value (Calculated)';
                    ToolTip = 'Specifies the calculated inventory value of the item at the specified posting date.';
                    ApplicationArea = All;
                }
                field(inventoryValueRevalued; Rec."Inventory Value (Revalued)")
                {
                    Caption = 'Inventory Value (Revalued)';
                    ToolTip = 'Specifies the new inventory value.';
                    ApplicationArea = All;
                }
                field(varianceType; Rec."Variance Type")
                {
                    Caption = 'Variance Type';
                    ToolTip = 'Specifies the variance type for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(inventoryValuePer; Rec."Inventory Value Per")
                {
                    Caption = 'Inventory Value Per';
                    ToolTip = 'Specifies the inventory value per for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(partialRevaluation; Rec."Partial Revaluation")
                {
                    Caption = 'Partial Revaluation';
                    ToolTip = 'Specifies the partial revaluation for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(appliesFromEntry; Rec."Applies-from Entry")
                {
                    Caption = 'Applies-from Entry';
                    ToolTip = 'Specifies the number of the outbound item ledger entry, whose cost is forwarded to the inbound item ledger entry.';
                    ApplicationArea = All;
                }
                field(invoiceNo; Rec."Invoice No.")
                {
                    Caption = 'Invoice No.';
                    ToolTip = 'Specifies the invoice no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(unitCostCalculated; Rec."Unit Cost (Calculated)")
                {
                    Caption = 'Unit Cost (Calculated)';
                    ToolTip = 'Specifies the current unit cost of this item before revaluation.';
                    ApplicationArea = All;
                }
                field(unitCostRevalued; Rec."Unit Cost (Revalued)")
                {
                    Caption = 'Unit Cost (Revalued)';
                    ToolTip = 'Specifies the revalued unit cost of this item.';
                    ApplicationArea = All;
                }
                field(appliedAmount; Rec."Applied Amount")
                {
                    Caption = 'Applied Amount';
                    ToolTip = 'Specifies the applied amount for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(updateStandardCost; Rec."Update Standard Cost")
                {
                    Caption = 'Update Standard Cost';
                    ToolTip = 'Specifies the update standard cost for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(amountAcy; Rec."Amount (ACY)")
                {
                    Caption = 'Amount (ACY)';
                    ToolTip = 'Specifies the amount (acy) for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(correction; Rec.Correction)
                {
                    Caption = 'Correction';
                    ToolTip = 'Specifies the correction for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(adjustment; Rec.Adjustment)
                {
                    Caption = 'Adjustment';
                    ToolTip = 'Specifies the adjustment for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(appliesToValueEntry; Rec."Applies-to Value Entry")
                {
                    Caption = 'Applies-to Value Entry';
                    ToolTip = 'Specifies the applies-to value entry for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(invoiceToSourceNo; Rec."Invoice-to Source No.")
                {
                    Caption = 'Invoice-to Source No.';
                    ToolTip = 'Specifies the invoice-to source no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the journal type, which is either Work Center or Machine Center.';
                    ApplicationArea = All;
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(capUnitOfMeasureCode; Rec."Cap. Unit of Measure Code")
                {
                    Caption = 'Cap. Unit of Measure Code';
                    ToolTip = 'Specifies the unit of measure code for the capacity usage.';
                    ApplicationArea = All;
                }
                field(qtyPerCapUnitOfMeasure; Rec."Qty. per Cap. Unit of Measure")
                {
                    Caption = 'Qty. per Cap. Unit of Measure';
                    ToolTip = 'Specifies the qty. per cap. unit of measure for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(unitCostCalculation; Rec."Unit Cost Calculation")
                {
                    Caption = 'Unit Cost Calculation';
                    ToolTip = 'Specifies the unit cost calculation for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(subcontracting; Rec.Subcontracting)
                {
                    Caption = 'Subcontracting';
                    ToolTip = 'Specifies the subcontracting for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(serialNo; Rec."Serial No.")
                {
                    Caption = 'Serial No.';
                    ToolTip = 'Specifies the serial number of the item.';
                    ApplicationArea = All;
                }
                field(lotNo; Rec."Lot No.")
                {
                    Caption = 'Lot No.';
                    ToolTip = 'Specifies the lot number of the item.';
                    ApplicationArea = All;
                }
                field(warrantyDate; Rec."Warranty Date")
                {
                    Caption = 'Warranty Date';
                    ToolTip = 'Specifies the warranty expiration date of the item.';
                    ApplicationArea = All;
                }
                field(newSerialNo; Rec."New Serial No.")
                {
                    Caption = 'New Serial No.';
                    ToolTip = 'Specifies the new serial no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(newLotNo; Rec."New Lot No.")
                {
                    Caption = 'New Lot No.';
                    ToolTip = 'Specifies the new lot no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(newItemExpirationDate; Rec."New Item Expiration Date")
                {
                    Caption = 'New Item Expiration Date';
                    ToolTip = 'Specifies the new item expiration date for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(itemExpirationDate; Rec."Item Expiration Date")
                {
                    Caption = 'Item Expiration Date';
                    ToolTip = 'Specifies the item expiration date for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(packageNo; Rec."Package No.")
                {
                    Caption = 'Package No.';
                    ToolTip = 'Specifies the package number of the item.';
                    ApplicationArea = All;
                }
                field(newPackageNo; Rec."New Package No.")
                {
                    Caption = 'New Package No.';
                    ToolTip = 'Specifies the new package no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(returnReasonCode; Rec."Return Reason Code")
                {
                    Caption = 'Return Reason Code';
                    ToolTip = 'Specifies the return reason code for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(priceCalculationMethod; Rec."Price Calculation Method")
                {
                    Caption = 'Price Calculation Method';
                    ToolTip = 'Specifies the method that will be used for price calculation in the journal line.';
                    ApplicationArea = All;
                }
                field(warehouseAdjustment; Rec."Warehouse Adjustment")
                {
                    Caption = 'Warehouse Adjustment';
                    ToolTip = 'Specifies the warehouse adjustment for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(directTransfer; Rec."Direct Transfer")
                {
                    Caption = 'Direct Transfer';
                    ToolTip = 'Specifies the direct transfer for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(physInvtCountingPeriodCode; Rec."Phys Invt Counting Period Code")
                {
                    Caption = 'Phys Invt Counting Period Code';
                    ToolTip = 'Specifies a code for the physical inventory counting period, if the counting period functionality was used when the line was created.';
                    ApplicationArea = All;
                }
                field(physInvtCountingPeriodType; Rec."Phys Invt Counting Period Type")
                {
                    Caption = 'Phys Invt Counting Period Type';
                    ToolTip = 'Specifies whether the physical inventory counting period was assigned to a stockkeeping unit or an item.';
                    ApplicationArea = All;
                }
                field(overheadRate; Rec."Overhead Rate")
                {
                    Caption = 'Overhead Rate';
                    ToolTip = 'Specifies the overhead rate for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(singleLevelMaterialCost; Rec."Single-Level Material Cost")
                {
                    Caption = 'Single-Level Material Cost';
                    ToolTip = 'Specifies the single-level material cost for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(singleLevelCapacityCost; Rec."Single-Level Capacity Cost")
                {
                    Caption = 'Single-Level Capacity Cost';
                    ToolTip = 'Specifies the single-level capacity cost for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(singleLevelSubcontrdCost; Rec."Single-Level Subcontrd. Cost")
                {
                    Caption = 'Single-Level Subcontrd. Cost';
                    ToolTip = 'Specifies the single-level subcontrd. cost for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(singleLevelCapOvhdCost; Rec."Single-Level Cap. Ovhd Cost")
                {
                    Caption = 'Single-Level Cap. Ovhd Cost';
                    ToolTip = 'Specifies the single-level cap. ovhd cost for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(singleLevelMfgOvhdCost; Rec."Single-Level Mfg. Ovhd Cost")
                {
                    Caption = 'Single-Level Mfg. Ovhd Cost';
                    ToolTip = 'Specifies the single-level mfg. ovhd cost for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(rolledUpMaterialCost; Rec."Rolled-up Material Cost")
                {
                    Caption = 'Rolled-up Material Cost';
                    ToolTip = 'Specifies the rolled-up material cost for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(rolledUpCapacityCost; Rec."Rolled-up Capacity Cost")
                {
                    Caption = 'Rolled-up Capacity Cost';
                    ToolTip = 'Specifies the rolled-up capacity cost for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(rolledUpSubcontractedCost; Rec."Rolled-up Subcontracted Cost")
                {
                    Caption = 'Rolled-up Subcontracted Cost';
                    ToolTip = 'Specifies the rolled-up subcontracted cost for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(rolledUpMfgOvhdCost; Rec."Rolled-up Mfg. Ovhd Cost")
                {
                    Caption = 'Rolled-up Mfg. Ovhd Cost';
                    ToolTip = 'Specifies the rolled-up mfg. ovhd cost for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(rolledUpCapOverheadCost; Rec."Rolled-up Cap. Overhead Cost")
                {
                    Caption = 'Rolled-up Cap. Overhead Cost';
                    ToolTip = 'Specifies the rolled-up cap. overhead cost for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(singleLvlMatNonInvtCost; Rec."Single-Lvl Mat. Non-Invt. Cost")
                {
                    Caption = 'Single-Level Material Non-Inventory Cost';
                    ToolTip = 'Specifies the single-level material non-inventory cost for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(rolledUpMatNonInvtCost; Rec."Rolled-up Mat. Non-Invt. Cost")
                {
                    Caption = 'Rolled-up Material Non-Inventory Cost';
                    ToolTip = 'Specifies the rolled-up material non-inventory cost for this item reclassification journal line record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(operationNo; Rec."Operation No.")
                {
                    Caption = 'Operation No.';
                    ToolTip = 'Specifies the number of the production operation on the item journal line when the journal functions as an output journal.';
                    ApplicationArea = All;
                }
                field(concurrentCapacity; Rec."Concurrent Capacity")
                {
                    Caption = 'Concurrent Capacity';
                    ToolTip = 'Specifies the concurrent capacity.';
                    ApplicationArea = All;
                }
                field(workCenterNo; Rec."Work Center No.")
                {
                    Caption = 'Work Center No.';
                    ToolTip = 'Specifies the work center no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(setupTime; Rec."Setup Time")
                {
                    Caption = 'Setup Time';
                    ToolTip = 'Specifies the time required to set up the machines for this journal line.';
                    ApplicationArea = All;
                }
                field(runTime; Rec."Run Time")
                {
                    Caption = 'Run Time';
                    ToolTip = 'Specifies the run time of the operations represented by this journal line.';
                    ApplicationArea = All;
                }
                field(stopTime; Rec."Stop Time")
                {
                    Caption = 'Stop Time';
                    ToolTip = 'Specifies the stop time of this capacity ledger entry.';
                    ApplicationArea = All;
                }
                field(outputQuantity; Rec."Output Quantity")
                {
                    Caption = 'Output Quantity';
                    ToolTip = 'Specifies the quantity of the produced item that can be posted as output on the journal line.';
                    ApplicationArea = All;
                }
                field(scrapQuantity; Rec."Scrap Quantity")
                {
                    Caption = 'Scrap Quantity';
                    ToolTip = 'Specifies the number of units produced incorrectly, and therefore cannot be used.';
                    ApplicationArea = All;
                }
                field(setupTimeBase; Rec."Setup Time (Base)")
                {
                    Caption = 'Setup Time (Base)';
                    ToolTip = 'Specifies the setup time (base) for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(runTimeBase; Rec."Run Time (Base)")
                {
                    Caption = 'Run Time (Base)';
                    ToolTip = 'Specifies the run time (base) for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(stopTimeBase; Rec."Stop Time (Base)")
                {
                    Caption = 'Stop Time (Base)';
                    ToolTip = 'Specifies the stop time (base) for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(outputQuantityBase; Rec."Output Quantity (Base)")
                {
                    Caption = 'Output Quantity (Base)';
                    ToolTip = 'Specifies the output quantity (base) for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(scrapQuantityBase; Rec."Scrap Quantity (Base)")
                {
                    Caption = 'Scrap Quantity (Base)';
                    ToolTip = 'Specifies the scrap quantity (base) for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(startingTime; Rec."Starting Time")
                {
                    Caption = 'Starting Time';
                    ToolTip = 'Specifies the starting time of the operation on the item journal line.';
                    ApplicationArea = All;
                }
                field(endingTime; Rec."Ending Time")
                {
                    Caption = 'Ending Time';
                    ToolTip = 'Specifies the ending time of the operation on the item journal line.';
                    ApplicationArea = All;
                }
                field(routingNo; Rec."Routing No.")
                {
                    Caption = 'Routing No.';
                    ToolTip = 'Specifies the routing no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(routingReferenceNo; Rec."Routing Reference No.")
                {
                    Caption = 'Routing Reference No.';
                    ToolTip = 'Specifies the routing reference no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(prodOrderCompLineNo; Rec."Prod. Order Comp. Line No.")
                {
                    Caption = 'Prod. Order Comp. Line No.';
                    ToolTip = 'Specifies the production order component line number.';
                    ApplicationArea = All;
                }
                field(finished; Rec.Finished)
                {
                    Caption = 'Finished';
                    ToolTip = 'Specifies that the operation represented by the output journal line is finished.';
                    ApplicationArea = All;
                }
                field(stopCode; Rec."Stop Code")
                {
                    Caption = 'Stop Code';
                    ToolTip = 'Specifies the stop code.';
                    ApplicationArea = All;
                }
                field(scrapCode; Rec."Scrap Code")
                {
                    Caption = 'Scrap Code';
                    ToolTip = 'Specifies the scrap code.';
                    ApplicationArea = All;
                }
                field(workCenterGroupCode; Rec."Work Center Group Code")
                {
                    Caption = 'Work Center Group Code';
                    ToolTip = 'Specifies the work center group code for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(workShiftCode; Rec."Work Shift Code")
                {
                    Caption = 'Work Shift Code';
                    ToolTip = 'Specifies the work shift code for this Journal line.';
                    ApplicationArea = All;
                }
                field(revCapacityLedgerEntryNo; Rec."Rev. Capacity Ledger Entry No.")
                {
                    Caption = 'Reversed Capacity Ledger Entry No.';
                    ToolTip = 'Specifies the reversed capacity ledger entry no. for this item reclassification journal line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
