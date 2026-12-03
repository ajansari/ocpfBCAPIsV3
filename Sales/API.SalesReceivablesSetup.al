namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Sales.Setup;

page 91009 "ocpfSalesReceivablesSetup"
{
    PageType = API;
    Caption = 'Sales & Receivables Setup — company-wide settings for sales: document number series, posting and invoicing rules, credit warnings, archiving, and default values for sales documents. Always returns a single record.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_sales';
    APIVersion = 'v3.1';
    EntityName = 'ocpfSalesReceivablesSetup';
    EntitySetName = 'ocpfSalesReceivablesSetup';
    SourceTable = "Sales & Receivables Setup";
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
                    ToolTip = 'Specifies the primary key for this sales & receivables setup record.';
                    ApplicationArea = All;
                }
                field(discountPosting; Rec."Discount Posting")
                {
                    Caption = 'Discount Posting';
                    ToolTip = 'Specifies the type of sales discounts to post separately. No Discounts: Discounts are not posted separately but instead will subtract the discount before posting. Invoice Discounts: The invoice discount and invoice amount are posted simultaneously, based on the Sales Inv. Disc. Account field in the General Posting Setup window. Line Discounts: The line discount and the invoice amount will be posted simultaneously, based on Sales Line Disc. Account field in the General Posting Setup window. All Discounts: The invoice and line discounts and the invoice amount will be posted simultaneously, based on the Sales Inv. Disc. Account field and Sales Line. Disc. Account fields in the General Posting Setup window.';
                    ApplicationArea = All;
                }
                field(creditWarnings; Rec."Credit Warnings")
                {
                    Caption = 'Credit Warnings';
                    ToolTip = 'Specifies whether to warn about the customer''s status when you create a sales order or invoice.';
                    ApplicationArea = All;
                }
                field(stockoutWarning; Rec."Stockout Warning")
                {
                    Caption = 'Stockout Warning';
                    ToolTip = 'Specifies if a warning is displayed when you enter a quantity on a sales document that brings the item''s inventory level below zero.';
                    ApplicationArea = All;
                }
                field(shipmentOnInvoice; Rec."Shipment on Invoice")
                {
                    Caption = 'Shipment on Invoice';
                    ToolTip = 'Specifies if a posted shipment and a posted invoice are automatically created when you post an invoice.';
                    ApplicationArea = All;
                }
                field(invoiceRounding; Rec."Invoice Rounding")
                {
                    Caption = 'Invoice Rounding';
                    ToolTip = 'Specifies if amounts are rounded for sales invoices. Rounding is applied as specified in the Inv. Rounding Precision (LCY) field in the General Ledger Setup window. ';
                    ApplicationArea = All;
                }
                field(extDocNoMandatory; Rec."Ext. Doc. No. Mandatory")
                {
                    Caption = 'Ext. Doc. No. Mandatory';
                    ToolTip = 'Specifies if it is mandatory to enter an external document number in the External Document No. field on a sales header or the External Document No. field on a general journal line.';
                    ApplicationArea = All;
                }
                field(customerNos; Rec."Customer Nos.")
                {
                    Caption = 'Customer Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to customers.';
                    ApplicationArea = All;
                }
                field(quoteNos; Rec."Quote Nos.")
                {
                    Caption = 'Quote Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to sales quotes.';
                    ApplicationArea = All;
                }
                field(orderNos; Rec."Order Nos.")
                {
                    Caption = 'Order Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to sales orders.';
                    ApplicationArea = All;
                }
                field(invoiceNos; Rec."Invoice Nos.")
                {
                    Caption = 'Invoice Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to sales invoices.';
                    ApplicationArea = All;
                }
                field(postedInvoiceNos; Rec."Posted Invoice Nos.")
                {
                    Caption = 'Posted Invoice Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to posted sales invoices.';
                    ApplicationArea = All;
                }
                field(creditMemoNos; Rec."Credit Memo Nos.")
                {
                    Caption = 'Credit Memo Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to sales credit memos.';
                    ApplicationArea = All;
                }
                field(postedCreditMemoNos; Rec."Posted Credit Memo Nos.")
                {
                    Caption = 'Posted Credit Memo Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to posted sales credit memos.';
                    ApplicationArea = All;
                }
                field(postedShipmentNos; Rec."Posted Shipment Nos.")
                {
                    Caption = 'Posted Shipment Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to posted shipments.';
                    ApplicationArea = All;
                }
                field(reminderNos; Rec."Reminder Nos.")
                {
                    Caption = 'Reminder Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to reminders.';
                    ApplicationArea = All;
                }
                field(issuedReminderNos; Rec."Issued Reminder Nos.")
                {
                    Caption = 'Issued Reminder Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to issued reminders.';
                    ApplicationArea = All;
                }
                field(finChrgMemoNos; Rec."Fin. Chrg. Memo Nos.")
                {
                    Caption = 'Fin. Chrg. Memo Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to finance charge memos.';
                    ApplicationArea = All;
                }
                field(issuedFinChrgMNos; Rec."Issued Fin. Chrg. M. Nos.")
                {
                    Caption = 'Issued Fin. Chrg. M. Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to issued finance charge memos.';
                    ApplicationArea = All;
                }
                field(postedPrepmtInvNos; Rec."Posted Prepmt. Inv. Nos.")
                {
                    Caption = 'Posted Prepmt. Inv. Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to posted sales prepayment invoices.';
                    ApplicationArea = All;
                }
                field(postedPrepmtCrMemoNos; Rec."Posted Prepmt. Cr. Memo Nos.")
                {
                    Caption = 'Posted Prepmt. Cr. Memo Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to posted sales prepayment credit memos.';
                    ApplicationArea = All;
                }
                field(blanketOrderNos; Rec."Blanket Order Nos.")
                {
                    Caption = 'Blanket Order Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to blanket sales orders.';
                    ApplicationArea = All;
                }
                field(calcInvDiscount; Rec."Calc. Inv. Discount")
                {
                    Caption = 'Calc. Inv. Discount';
                    ToolTip = 'Specifies if the invoice discount amount is automatically calculated with sales documents. If this check box is selected, then the invoice discount amount is calculated automatically, based on sales lines where the Allow Invoice Disc. field is selected.';
                    ApplicationArea = All;
                }
                field(applnBetweenCurrencies; Rec."Appln. between Currencies")
                {
                    Caption = 'Appln. between Currencies';
                    ToolTip = 'Specifies whether it is allowed to apply customer payments in different currencies. None: All entries involved in one application must be in the same currency. EMU: You can apply entries in euro and one of the old national currencies (for EMU countries/regions) to one another. All: You can apply entries in different currencies to one another. The entries can be in any currency.';
                    ApplicationArea = All;
                }
                field(copyCommentsBlanketToOrder; Rec."Copy Comments Blanket to Order")
                {
                    Caption = 'Copy Comments Blanket to Order';
                    ToolTip = 'Specifies whether to copy comments from blanket sales orders to sales orders.';
                    ApplicationArea = All;
                }
                field(copyCommentsOrderToInvoice; Rec."Copy Comments Order to Invoice")
                {
                    Caption = 'Copy Comments Order to Invoice';
                    ToolTip = 'Specifies whether to copy comments from sales orders to sales invoices.';
                    ApplicationArea = All;
                }
                field(copyCommentsOrderToShpt; Rec."Copy Comments Order to Shpt.")
                {
                    Caption = 'Copy Comments Order to Shpt.';
                    ToolTip = 'Specifies whether to copy comments from sales orders to shipments.';
                    ApplicationArea = All;
                }
                field(allowVatDifference; Rec."Allow VAT Difference")
                {
                    Caption = 'Allow VAT Difference';
                    ToolTip = 'Specifies whether to allow the manual adjustment of VAT amounts in sales documents.';
                    ApplicationArea = All;
                }
                field(calcInvDiscPerVatId; Rec."Calc. Inv. Disc. per VAT ID")
                {
                    Caption = 'Calc. Inv. Disc. per VAT ID';
                    ToolTip = 'Specifies whether the invoice discount is calculated according to the VAT identifier that is defined in the VAT posting setup. If you choose not to select this check box, the invoice discount will be calculated based on the invoice total.';
                    ApplicationArea = All;
                }
                field(logoPositionOnDocuments; Rec."Logo Position on Documents")
                {
                    Caption = 'Logo Position on Documents';
                    ToolTip = 'Specifies the position of your company logo on business letters and documents.';
                    ApplicationArea = All;
                }
                field(checkPrepmtWhenPosting; Rec."Check Prepmt. when Posting")
                {
                    Caption = 'Check Prepmt. when Posting';
                    ToolTip = 'Specifies that you cannot ship or invoice an order that has an unpaid prepayment amount.';
                    ApplicationArea = All;
                }
                field(prepmtAutoUpdateFrequency; Rec."Prepmt. Auto Update Frequency")
                {
                    Caption = 'Prepmt. Auto Update Frequency';
                    ToolTip = 'Specifies how often the job must run that automatically updates the status of orders that are pending prepayment.';
                    ApplicationArea = All;
                }
                field(defaultPostingDate; Rec."Default Posting Date")
                {
                    Caption = 'Default Posting Date';
                    ToolTip = 'Specifies which date must be used as the default posting date on sales documents. If you select Work Date, the Posting Date field will be populated with the work date at the time of creating a new sales document. If you select No Date, the Posting Date field will be empty by default and you must manually enter a posting date before posting.';
                    ApplicationArea = All;
                }
                field(defaultQuantityToShip; Rec."Default Quantity to Ship")
                {
                    Caption = 'Default Quantity to Ship';
                    ToolTip = 'Specifies the default value for the Qty. to Ship field on sales order lines and the Return Qty. to Receive field on sales return order lines. If you choose Blank, the quantity to ship is not automatically calculated.';
                    ApplicationArea = All;
                }
                field(postWithJobQueue; Rec."Post with Job Queue")
                {
                    Caption = 'Post with Job Queue';
                    ToolTip = 'Specifies if you use job queues to post sales documents in the background.';
                    ApplicationArea = All;
                }
                field(jobQueueCategoryCode; Rec."Job Queue Category Code")
                {
                    Caption = 'Job Queue Category Code';
                    ToolTip = 'Specifies the code for the category of the job queue that you want to associate with background posting.';
                    ApplicationArea = All;
                }
                field(jobQueuePriorityForPost; Rec."Job Queue Priority for Post")
                {
                    Caption = 'Job Queue Priority for Post';
                    ToolTip = 'Specifies the job queue priority for post for this sales & receivables setup record.';
                    ApplicationArea = All;
                }
                field(postPrintWithJobQueue; Rec."Post & Print with Job Queue")
                {
                    Caption = 'Post & Print with Job Queue';
                    ToolTip = 'Specifies if you use job queues to post and print sales documents in the background.';
                    ApplicationArea = All;
                }
                field(jobQPrioForPostPrint; Rec."Job Q. Prio. for Post & Print")
                {
                    Caption = 'Job Q. Prio. for Post & Print';
                    ToolTip = 'Specifies the job q. prio. for post & print for this sales & receivables setup record.';
                    ApplicationArea = All;
                }
                field(notifyOnSuccess; Rec."Notify On Success")
                {
                    Caption = 'Notify On Success';
                    ToolTip = 'Specifies a setting that has no effect. Legacy field.';
                    ApplicationArea = All;
                }
                field(vatBusPostingGrPrice; Rec."VAT Bus. Posting Gr. (Price)")
                {
                    Caption = 'VAT Bus. Posting Gr. (Price)';
                    ToolTip = 'Specifies a VAT business posting group for customers for whom you want the item price including VAT to apply.';
                    ApplicationArea = All;
                }
                field(directDebitMandateNos; Rec."Direct Debit Mandate Nos.")
                {
                    Caption = 'Direct Debit Mandate Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to direct-debit mandates.';
                    ApplicationArea = All;
                }
                field(allowDocumentDeletionBefore; Rec."Allow Document Deletion Before")
                {
                    Caption = 'Allow Document Deletion Before';
                    ToolTip = 'Specifies if and when posted sales invoices and credit memos can be deleted. If you enter a date, posted sales documents with a posting date on or after this date cannot be deleted.';
                    ApplicationArea = All;
                }
                field(reportOutputType; Rec."Report Output Type")
                {
                    Caption = 'Report Output Type';
                    ToolTip = 'Specifies the output of the report that will be scheduled with a job queue entry when the Post and Print with Job Queue check box is selected.';
                    ApplicationArea = All;
                }
                field(documentDefaultLineType; Rec."Document Default Line Type")
                {
                    Caption = 'Document Default Line Type';
                    ToolTip = 'Specifies the default value for the Type field on the first line in new sales documents. If needed, you can change the value on the line.';
                    ApplicationArea = All;
                }
                field(defaultItemQuantity; Rec."Default Item Quantity")
                {
                    Caption = 'Default Item Quantity';
                    ToolTip = 'Specifies that the Quantity field is set to 1 when you fill in the Item No. field.';
                    ApplicationArea = All;
                }
                field(createItemFromDescription; Rec."Create Item from Description")
                {
                    Caption = 'Create Item from Description';
                    ToolTip = 'Specifies if the system will suggest to create a new item when no item matches the description that you enter in the Description field on sales lines.';
                    ApplicationArea = All;
                }
                field(archiveQuotes; Rec."Archive Quotes")
                {
                    Caption = 'Archive Quotes';
                    ToolTip = 'Specifies if you want to automatically archive sales quotes when: deleted, processed or printed.';
                    ApplicationArea = All;
                }
                field(archiveOrders; Rec."Archive Orders")
                {
                    Caption = 'Archive Orders';
                    ToolTip = 'Specifies if you want to automatically archive sales orders when: deleted, posted or printed.';
                    ApplicationArea = All;
                }
                field(archiveBlanketOrders; Rec."Archive Blanket Orders")
                {
                    Caption = 'Archive Blanket Orders';
                    ToolTip = 'Specifies if you want to automatically archive sales blanket orders when: deleted, processed or printed.';
                    ApplicationArea = All;
                }
                field(archiveReturnOrders; Rec."Archive Return Orders")
                {
                    Caption = 'Archive Return Orders';
                    ToolTip = 'Specifies if you want to automatically archive sales return orders when deleted or posted.';
                    ApplicationArea = All;
                }
                field(defaultGLAccountQuantity; Rec."Default G/L Account Quantity")
                {
                    Caption = 'Default G/L Account Quantity';
                    ToolTip = 'Specifies that Quantity is set to 1 on lines of type G/L Account.';
                    ApplicationArea = All;
                }
                field(copyCustomerNameToEntries; Rec."Copy Customer Name to Entries")
                {
                    Caption = 'Copy Customer Name to Entries';
                    ToolTip = 'Specifies if you want the name on customer cards to be copied to customer ledger entries during posting.';
                    ApplicationArea = All;
                }
                field(ignoreUpdatedAddresses; Rec."Ignore Updated Addresses")
                {
                    Caption = 'Ignore Updated Addresses';
                    ToolTip = 'Specifies if changes to addresses made on sales documents are copied to the customer card. By default, changes are copied to the customer card.';
                    ApplicationArea = All;
                }
                field(skipManualReservation; Rec."Skip Manual Reservation")
                {
                    Caption = 'Skip Manual Reservation';
                    ToolTip = 'Specifies that the reservation confirmation message is not shown on sales lines. This is useful to avoid noise when you are processing many lines.';
                    ApplicationArea = All;
                }
                field(disableSearchByName; Rec."Disable Search by Name")
                {
                    Caption = 'Disable Search by Name';
                    ToolTip = 'Specifies that you can change the names of customers on open sales documents. The change applies only to the documents.';
                    ApplicationArea = All;
                }
                field(allowMultiplePostingGroups; Rec."Allow Multiple Posting Groups")
                {
                    Caption = 'Allow Multiple Posting Groups';
                    ToolTip = 'Specifies if multiple posting groups can be used for the same customer in sales documents.';
                    ApplicationArea = All;
                }
                field(checkMultiplePostingGroups; Rec."Check Multiple Posting Groups")
                {
                    Caption = 'Check Multiple Posting Groups';
                    ToolTip = 'Specifies implementation method of checking which posting groups can be used for the customer.';
                    ApplicationArea = All;
                }
                field(quoteValidityCalculation; Rec."Quote Validity Calculation")
                {
                    Caption = 'Quote Validity Calculation';
                    ToolTip = 'Specifies a formula that determines how to calculate the quote expiration date based on the document date.';
                    ApplicationArea = All;
                }
                field(sInvoiceTemplateName; Rec."S. Invoice Template Name")
                {
                    Caption = 'Sales Invoice Journal Template';
                    ToolTip = 'Specifies the journal template to use for posting sales invoices.';
                    ApplicationArea = All;
                }
                field(sCrMemoTemplateName; Rec."S. Cr. Memo Template Name")
                {
                    Caption = 'Sales Cr. Memo Journal Template';
                    ToolTip = 'Specifies the journal template to use for posting sales credit memos.';
                    ApplicationArea = All;
                }
                field(sPrepInvTemplateName; Rec."S. Prep. Inv. Template Name")
                {
                    Caption = 'Sales Prep. Invoice Template Name';
                    ToolTip = 'Specifies which general journal template to use for sales invoices.';
                    ApplicationArea = All;
                }
                field(sPrepCrMemoTemplateName; Rec."S. Prep. Cr.Memo Template Name")
                {
                    Caption = 'Sales Prep. Cr. Memo Template Name';
                    ToolTip = 'Specifies which general journal template to use for sales credit memos.';
                    ApplicationArea = All;
                }
                field(icSalesInvoiceTemplateName; Rec."IC Sales Invoice Template Name")
                {
                    Caption = 'IC Sales Invoice Template Name';
                    ToolTip = 'Specifies the intercompany journal template to use for sales invoices.';
                    ApplicationArea = All;
                }
                field(icSalesCrMemoTemplName; Rec."IC Sales Cr. Memo Templ. Name")
                {
                    Caption = 'IC Sales Cr. Memo Template Name';
                    ToolTip = 'Specifies the intercompany journal template to use for sales credit memos.';
                    ApplicationArea = All;
                }
                field(finChargeJnlTemplateName; Rec."Fin. Charge Jnl. Template Name")
                {
                    Caption = 'Finance Charge Journal Template Name';
                    ToolTip = 'Specifies which general journal template to use for finance charges.';
                    ApplicationArea = All;
                }
                field(reminderJournalTemplateName; Rec."Reminder Journal Template Name")
                {
                    Caption = 'Reminder Journal Template Name';
                    ToolTip = 'Specifies which general journal template to use for reminders.';
                    ApplicationArea = All;
                }
                field(reminderJournalBatchName; Rec."Reminder Journal Batch Name")
                {
                    Caption = 'Reminder Journal Batch Name';
                    ToolTip = 'Specifies which general journal batch to use for reminders.';
                    ApplicationArea = All;
                }
                field(copyLineDescrToGLEntry; Rec."Copy Line Descr. to G/L Entry")
                {
                    Caption = 'Copy Line Descr. to G/L Entry';
                    ToolTip = 'Specifies that the description on document lines of type G/L Account will be carried to the resulting general ledger entries.';
                    ApplicationArea = All;
                }
                field(finChargeJnlBatchName; Rec."Fin. Charge Jnl. Batch Name")
                {
                    Caption = 'Finance Charge Journal Batch Name';
                    ToolTip = 'Specifies which general journal batch to use for finance charges.';
                    ApplicationArea = All;
                }
                field(canceledIssuedReminderNos; Rec."Canceled Issued Reminder Nos.")
                {
                    Caption = 'Canceled Issued Reminder Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to canceled issued reminders.';
                    ApplicationArea = All;
                }
                field(cancIssFinChMemNos; Rec."Canc. Iss. Fin. Ch. Mem. Nos.")
                {
                    Caption = 'Canceled Issued Fin. Charge Memo Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to canceled issued finance charge memos.';
                    ApplicationArea = All;
                }
                field(writeInProductType; Rec."Write-in Product Type")
                {
                    Caption = 'Write-in Product Type';
                    ToolTip = 'Specifies the sales line type that will be used for write-in products in Dynamics 365 Sales.';
                    ApplicationArea = All;
                }
                field(writeInProductNo; Rec."Write-in Product No.")
                {
                    Caption = 'Write-in Product No.';
                    ToolTip = 'Specifies the number of the item or resource depending on the write-in product type that will be used for Dynamics 365 Sales.';
                    ApplicationArea = All;
                }
                field(autoPostNonInvtViaWhse; Rec."Auto Post Non-Invt. via Whse.")
                {
                    Caption = 'Auto Post Non-Invt. via Whse.';
                    ToolTip = 'Specifies if non-inventory item lines in a sales document will be posted automatically when the document is posted via warehouse. None: Do not automatically post non-inventory item lines. Attached/Assigned: Post item charges and other non-inventory item lines assigned or attached to regular items. All: Post all non-inventory item lines.';
                    ApplicationArea = All;
                }
                field(postedReturnReceiptNos; Rec."Posted Return Receipt Nos.")
                {
                    Caption = 'Posted Return Receipt Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to posted return receipts.';
                    ApplicationArea = All;
                }
                field(copyCmtsRetOrdToRetRcpt; Rec."Copy Cmts Ret.Ord. to Ret.Rcpt")
                {
                    Caption = 'Copy Cmts Ret.Ord. to Ret.Rcpt';
                    ToolTip = 'Specifies that comments are copied from the sales return order to the posted return receipt.';
                    ApplicationArea = All;
                }
                field(copyCmtsRetOrdToCrMemo; Rec."Copy Cmts Ret.Ord. to Cr. Memo")
                {
                    Caption = 'Copy Cmts Ret.Ord. to Cr. Memo';
                    ToolTip = 'Specifies whether to copy comments from sales return orders to sales credit memos.';
                    ApplicationArea = All;
                }
                field(returnOrderNos; Rec."Return Order Nos.")
                {
                    Caption = 'Return Order Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to new sales return orders.';
                    ApplicationArea = All;
                }
                field(returnReceiptOnCreditMemo; Rec."Return Receipt on Credit Memo")
                {
                    Caption = 'Return Receipt on Credit Memo';
                    ToolTip = 'Specifies that a posted return receipt and a posted sales credit memo are automatically created when you post a credit memo.';
                    ApplicationArea = All;
                }
                field(exactCostReversingMandatory; Rec."Exact Cost Reversing Mandatory")
                {
                    Caption = 'Exact Cost Reversing Mandatory';
                    ToolTip = 'Specifies that a return transaction cannot be posted unless the Appl.-from Item Entry field on the sales order line specifies an entry.';
                    ApplicationArea = All;
                }
                field(priceCalculationMethod; Rec."Price Calculation Method")
                {
                    Caption = 'Price Calculation Method';
                    ToolTip = 'Specifies the price calculation method that will be default for sales transactions.';
                    ApplicationArea = All;
                }
                field(priceListNos; Rec."Price List Nos.")
                {
                    Caption = 'Price List Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to sales price lists.';
                    ApplicationArea = All;
                }
                field(allowEditingActivePrice; Rec."Allow Editing Active Price")
                {
                    Caption = 'Allow Editing Active Price';
                    ToolTip = 'Specifies it the existing active sales price line can be modified or removed, or a new price line can be added to the active price list.';
                    ApplicationArea = All;
                }
                field(defaultPriceListCode; Rec."Default Price List Code")
                {
                    Caption = 'Default Price List Code';
                    ToolTip = 'Specifies the code of the existing sales price list that stores all new price lines created in the price worksheet page.';
                    ApplicationArea = All;
                }
                field(useCustomizedLookup; Rec."Use Customized Lookup")
                {
                    Caption = 'Use Your Custom Lookup';
                    ToolTip = 'Specifies whether the Assign-to Parent No., Assign-to No., and Product No. fields on price list pages use standard lookups to find records. If you have customized these fields and prefer your implementation, turn on this toggle.';
                    ApplicationArea = All;
                }
                field(customerGroupDimensionCode; Rec."Customer Group Dimension Code")
                {
                    Caption = 'Customer Group Dimension Code';
                    ToolTip = 'Specifies the dimension code for customer groups in your analysis report.';
                    ApplicationArea = All;
                }
                field(salespersonDimensionCode; Rec."Salesperson Dimension Code")
                {
                    Caption = 'Salesperson Dimension Code';
                    ToolTip = 'Specifies the dimension code for salespeople in your analysis report';
                    ApplicationArea = All;
                }
                field(freightGLAccNo; Rec."Freight G/L Acc. No.")
                {
                    Caption = 'Freight G/L Account No.';
                    ToolTip = 'Specifies the general ledger account that must be used to handle freight charges from Dynamics 365 Sales.';
                    ApplicationArea = All;
                }
                field(linkDocDateToPostingDate; Rec."Link Doc. Date To Posting Date")
                {
                    Caption = 'Link Doc. Date to Posting Date';
                    ToolTip = 'Specifies whether the document date changes when the posting date is modified.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
