namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Purchases.Setup;

page 91010 "ocpfPurchasesPayablesSetup"
{
    PageType = API;
    Caption = 'Purchases & Payables Setup — company-wide settings for purchasing: document number series, posting and invoicing rules, archiving, and default values for purchase documents. Always returns a single record.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_purchasing';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPurchasesPayablesSetup';
    EntitySetName = 'ocpfPurchasesPayablesSetup';
    SourceTable = "Purchases & Payables Setup";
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
                    ToolTip = 'Specifies the primary key for this purchases & payables setup record.';
                    ApplicationArea = All;
                }
                field(discountPosting; Rec."Discount Posting")
                {
                    Caption = 'Discount Posting';
                    ToolTip = 'Specifies the type of purchase discounts to post separately. No Discounts: Discounts are not posted separately but instead will subtract the discount before posting. Invoice Discounts: The invoice discount and invoice amount are posted simultaneously, based on the Purch. Inv. Disc. Account field in the General Posting Setup window. Line Discounts: The line discount and the invoice amount will be posted simultaneously, based on Purch. Line Disc. Account field in the General Posting Setup window. All Discounts: The invoice and line discounts and the invoice amount will be posted simultaneously, based on the Purch. Inv. Disc. Account field and Purch. Line. Disc. Account fields in the General Posting Setup window.';
                    ApplicationArea = All;
                }
                field(receiptOnInvoice; Rec."Receipt on Invoice")
                {
                    Caption = 'Receipt on Invoice';
                    ToolTip = 'Specifies that a posted receipt and a posted invoice are automatically created when you post an invoice.';
                    ApplicationArea = All;
                }
                field(invoiceRounding; Rec."Invoice Rounding")
                {
                    Caption = 'Invoice Rounding';
                    ToolTip = 'Specifies if amounts are rounded for purchase invoices. Rounding is applied as specified in the Inv. Rounding Precision (LCY) field in the General Ledger Setup window. ';
                    ApplicationArea = All;
                }
                field(extDocNoMandatory; Rec."Ext. Doc. No. Mandatory")
                {
                    Caption = 'Ext. Doc. No. Mandatory';
                    ToolTip = 'Specifies if it is mandatory to enter an external document number in the External Document No. field on a purchase header or the External Document No. field on a general journal line.';
                    ApplicationArea = All;
                }
                field(vendorNos; Rec."Vendor Nos.")
                {
                    Caption = 'Vendor Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to vendors.';
                    ApplicationArea = All;
                }
                field(quoteNos; Rec."Quote Nos.")
                {
                    Caption = 'Quote Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to purchase quotes. To see the number series that have been set up in the No. Series table, click the field.';
                    ApplicationArea = All;
                }
                field(orderNos; Rec."Order Nos.")
                {
                    Caption = 'Order Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to purchase orders. To see the number series that have been set up in the No. Series table, click the field.';
                    ApplicationArea = All;
                }
                field(invoiceNos; Rec."Invoice Nos.")
                {
                    Caption = 'Invoice Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to purchase invoices. To see the number series that have been set up in the No. Series table, click the field.';
                    ApplicationArea = All;
                }
                field(postedInvoiceNos; Rec."Posted Invoice Nos.")
                {
                    Caption = 'Posted Invoice Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to posted purchase invoices.';
                    ApplicationArea = All;
                }
                field(creditMemoNos; Rec."Credit Memo Nos.")
                {
                    Caption = 'Credit Memo Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to purchase credit memos. To see the number series that have been set up in the No. Series table, click the field.';
                    ApplicationArea = All;
                }
                field(postedCreditMemoNos; Rec."Posted Credit Memo Nos.")
                {
                    Caption = 'Posted Credit Memo Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to posted purchase credit memos.';
                    ApplicationArea = All;
                }
                field(postedReceiptNos; Rec."Posted Receipt Nos.")
                {
                    Caption = 'Posted Receipt Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to posted receipts.';
                    ApplicationArea = All;
                }
                field(blanketOrderNos; Rec."Blanket Order Nos.")
                {
                    Caption = 'Blanket Order Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to blanket purchase orders. To see the number series that have been set up in the No. Series table, click the field.';
                    ApplicationArea = All;
                }
                field(calcInvDiscount; Rec."Calc. Inv. Discount")
                {
                    Caption = 'Calc. Inv. Discount';
                    ToolTip = 'Specifies if the invoice discount amount is automatically calculated with purchase documents. If this check box is selected, then the invoice discount amount is calculated automatically, based on purchase lines where the Allow Invoice Disc. field is selected.';
                    ApplicationArea = All;
                }
                field(applnBetweenCurrencies; Rec."Appln. between Currencies")
                {
                    Caption = 'Appln. between Currencies';
                    ToolTip = 'Specifies whether it is allowed to apply vendor payments in different currencies. None: All entries involved in one application must be in the same currency. EMU: You can apply entries in euro and one of the old national currencies (for EMU countries/regions) to one another. All: You can apply entries in different currencies to one another. The entries can be in any currency.';
                    ApplicationArea = All;
                }
                field(copyCommentsBlanketToOrder; Rec."Copy Comments Blanket to Order")
                {
                    Caption = 'Copy Comments Blanket to Order';
                    ToolTip = 'Specifies whether to copy comments from blanket purchase orders to purchase orders.';
                    ApplicationArea = All;
                }
                field(copyCommentsOrderToInvoice; Rec."Copy Comments Order to Invoice")
                {
                    Caption = 'Copy Comments Order to Invoice';
                    ToolTip = 'Specifies whether to copy comments from purchase orders to purchase invoices.';
                    ApplicationArea = All;
                }
                field(copyCommentsOrderToReceipt; Rec."Copy Comments Order to Receipt")
                {
                    Caption = 'Copy Comments Order to Receipt';
                    ToolTip = 'Specifies whether to copy comments from purchase orders to receipts.';
                    ApplicationArea = All;
                }
                field(allowVatDifference; Rec."Allow VAT Difference")
                {
                    Caption = 'Allow VAT Difference';
                    ToolTip = 'Specifies whether to allow the manual adjustment of VAT amounts in purchase documents.';
                    ApplicationArea = All;
                }
                field(calcInvDiscPerVatId; Rec."Calc. Inv. Disc. per VAT ID")
                {
                    Caption = 'Calc. Inv. Disc. per VAT ID';
                    ToolTip = 'Specifies whether the invoice discount is calculated according to the VAT identifier that is defined in the VAT posting setup. If you choose not to select this check box, the invoice discount will be calculated based on the invoice total.';
                    ApplicationArea = All;
                }
                field(postedPrepmtInvNos; Rec."Posted Prepmt. Inv. Nos.")
                {
                    Caption = 'Posted Prepmt. Inv. Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to posted purchase prepayment invoices.';
                    ApplicationArea = All;
                }
                field(postedPrepmtCrMemoNos; Rec."Posted Prepmt. Cr. Memo Nos.")
                {
                    Caption = 'Posted Prepmt. Cr. Memo Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to purchase prepayment credit memos.';
                    ApplicationArea = All;
                }
                field(checkPrepmtWhenPosting; Rec."Check Prepmt. when Posting")
                {
                    Caption = 'Check Prepmt. when Posting';
                    ToolTip = 'Specifies that you cannot receive or invoice an order that has an unpaid prepayment amount.';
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
                    ToolTip = 'Specifies which date must be used as the default posting date on purchase documents. If you select Work Date, the Posting Date field will be populated with the work date at the time of creating a new purchase document. If you select No Date, the Posting Date field will be empty by default and you must manually enter a posting date before posting.';
                    ApplicationArea = All;
                }
                field(defaultQtyToReceive; Rec."Default Qty. to Receive")
                {
                    Caption = 'Default Qty. to Receive';
                    ToolTip = 'Specifies the default value for the Qty. to Receive field on purchase order lines and the Return Qty. to Ship field on purchase return order lines. If you choose Blank, the quantity to receive is not automatically calculated.';
                    ApplicationArea = All;
                }
                field(postWithJobQueue; Rec."Post with Job Queue")
                {
                    Caption = 'Post with Job Queue';
                    ToolTip = 'Specifies if you use job queues to post purchase documents in the background.';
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
                    ToolTip = 'Specifies the job queue priority for post for this purchases & payables setup record.';
                    ApplicationArea = All;
                }
                field(postPrintWithJobQueue; Rec."Post & Print with Job Queue")
                {
                    Caption = 'Post & Print with Job Queue';
                    ToolTip = 'Specifies if you use job queues to post and print purchase documents in the background.';
                    ApplicationArea = All;
                }
                field(jobQPrioForPostPrint; Rec."Job Q. Prio. for Post & Print")
                {
                    Caption = 'Job Q. Prio. for Post & Print';
                    ToolTip = 'Specifies the job q. prio. for post & print for this purchases & payables setup record.';
                    ApplicationArea = All;
                }
                field(notifyOnSuccess; Rec."Notify On Success")
                {
                    Caption = 'Notify On Success';
                    ToolTip = 'Specifies a setting that has no effect. Legacy field.';
                    ApplicationArea = All;
                }
                field(allowDocumentDeletionBefore; Rec."Allow Document Deletion Before")
                {
                    Caption = 'Allow Document Deletion Before';
                    ToolTip = 'Specifies if and when posted purchase invoices and credit memos can be deleted. If you enter a date, posted purchase documents with a posting date on or after this date cannot be deleted.';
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
                    ToolTip = 'Specifies the default value for the Type field on the first line in new purchase documents. If needed, you can change the value on the line.';
                    ApplicationArea = All;
                }
                field(defaultGLAccountQuantity; Rec."Default G/L Account Quantity")
                {
                    Caption = 'Default G/L Account Quantity';
                    ToolTip = 'Specifies that Quantity is set to 1 on lines of type G/L Account.';
                    ApplicationArea = All;
                }
                field(archiveQuotes; Rec."Archive Quotes")
                {
                    Caption = 'Archive Quotes';
                    ToolTip = 'Specifies if you want to automatically archive purchase quotes when: deleted, processed or printed.';
                    ApplicationArea = All;
                }
                field(archiveOrders; Rec."Archive Orders")
                {
                    Caption = 'Archive Orders';
                    ToolTip = 'Specifies if you want to automatically archive purchase orders when: deleted, posted or printed.';
                    ApplicationArea = All;
                }
                field(archiveBlanketOrders; Rec."Archive Blanket Orders")
                {
                    Caption = 'Archive Blanket Orders';
                    ToolTip = 'Specifies if you want to automatically archive purchase blanket orders when: deleted, processed or printed.';
                    ApplicationArea = All;
                }
                field(archiveReturnOrders; Rec."Archive Return Orders")
                {
                    Caption = 'Archive Return Orders';
                    ToolTip = 'Specifies if you want to automatically archive purchase return orders when deleted or posted.';
                    ApplicationArea = All;
                }
                field(ignoreUpdatedAddresses; Rec."Ignore Updated Addresses")
                {
                    Caption = 'Ignore Updated Addresses';
                    ToolTip = 'Specifies if changes to addresses made on purchase documents are copied to the vendor card. By default, changes are copied to the vendor card.';
                    ApplicationArea = All;
                }
                field(copyVendorNameToEntries; Rec."Copy Vendor Name to Entries")
                {
                    Caption = 'Copy Vendor Name to Entries';
                    ToolTip = 'Specifies if you want the name on vendor cards to be copied to vendor ledger entries during posting.';
                    ApplicationArea = All;
                }
                field(copyInvNoToPmtRef; Rec."Copy Inv. No. To Pmt. Ref.")
                {
                    Caption = 'Copy Invoice No. To Payment Reference';
                    ToolTip = 'Specifies if the value of the Vendor Invoice No. field must be copied to the Payment Reference field during posting unless the Payment Reference field is not blank.';
                    ApplicationArea = All;
                }
                field(disableSearchByName; Rec."Disable Search by Name")
                {
                    Caption = 'Disable Search by Name';
                    ToolTip = 'Specifies that you can change the names of vendors on open purchase documents. The change applies only to the documents.';
                    ApplicationArea = All;
                }
                field(allowMultiplePostingGroups; Rec."Allow Multiple Posting Groups")
                {
                    Caption = 'Allow Multiple Posting Groups';
                    ToolTip = 'Specifies if multiple posting groups can be used for the same vendor in purchase documents.';
                    ApplicationArea = All;
                }
                field(checkMultiplePostingGroups; Rec."Check Multiple Posting Groups")
                {
                    Caption = 'Check Multiple Posting Groups';
                    ToolTip = 'Specifies implementation method of checking which posting groups can be used for the vendor.';
                    ApplicationArea = All;
                }
                field(pInvoiceTemplateName; Rec."P. Invoice Template Name")
                {
                    Caption = 'Purch. Invoice Template Name';
                    ToolTip = 'Specifies that you can select the journal template to use for posting purchase invoices.';
                    ApplicationArea = All;
                }
                field(pCrMemoTemplateName; Rec."P. Cr. Memo Template Name")
                {
                    Caption = 'Purch. Cr. Memo Template Name';
                    ToolTip = 'Specifies that you can select the journal template to use for posting purchase credit memos.';
                    ApplicationArea = All;
                }
                field(pPrepInvTemplateName; Rec."P. Prep. Inv. Template Name")
                {
                    Caption = 'P. Prep. Invoice Template Name';
                    ToolTip = 'Specifies which general journal template to use for purchase prepayment invoices.';
                    ApplicationArea = All;
                }
                field(pPrepCrMemoTemplateName; Rec."P. Prep. Cr.Memo Template Name")
                {
                    Caption = 'Purch. Prep. Cr. Memo Template Name';
                    ToolTip = 'Specifies which general journal template to use for purchase prepayment credit memos.';
                    ApplicationArea = All;
                }
                field(icPurchInvoiceTemplName; Rec."IC Purch. Invoice Templ. Name")
                {
                    Caption = 'IC Jnl. Templ. Purch. Invoice';
                    ToolTip = 'Specifies the intercompany journal template to use for purchase invoices.';
                    ApplicationArea = All;
                }
                field(icPurchCrMemoTemplName; Rec."IC Purch. Cr. Memo Templ. Name")
                {
                    Caption = 'IC Jnl. Templ. Purch. Cr. Memo';
                    ToolTip = 'Specifies the intercompany journal template to use for posting purchase credit memos.';
                    ApplicationArea = All;
                }
                field(copyLineDescrToGLEntry; Rec."Copy Line Descr. to G/L Entry")
                {
                    Caption = 'Copy Line Descr. to G/L Entry';
                    ToolTip = 'Specifies that the description on document lines of type G/L Account will be carried to the resulting general ledger entries.';
                    ApplicationArea = All;
                }
                field(debitAccForNonItemLines; Rec."Debit Acc. for Non-Item Lines")
                {
                    Caption = 'Debit Acc. for Non-Item Lines';
                    ToolTip = 'Specifies the G/L account that is automatically inserted on purchase lines of type debit that are created from electronic documents when the incoming document line does not contain an identifiable item. Any incoming document line that does not have a GTIN or the vendor''s item number will be converted to a purchase line of type G/L Account, and the No. field on the purchase line will contain the account that you select in the G/L Account for Non-Item Lines field.';
                    ApplicationArea = All;
                }
                field(creditAccForNonItemLines; Rec."Credit Acc. for Non-Item Lines")
                {
                    Caption = 'Credit Acc. for Non-Item Lines';
                    ToolTip = 'Specifies the G/L account that is automatically inserted on purchase lines of type credit that are created from electronic documents when the incoming document line does not contain an identifiable item. Any incoming document line that does not have a GTIN or the vendor''s item number will be converted to a purchase line of type G/L Account, and the No. field on the purchase line will contain the account that you select in the G/L Account for Non-Item Lines field.';
                    ApplicationArea = All;
                }
                field(autoPostNonInvtViaWhse; Rec."Auto Post Non-Invt. via Whse.")
                {
                    Caption = 'Auto Post Non-Invt. via Whse.';
                    ToolTip = 'Specifies if non-inventory item lines in a purchase document will be posted automatically when the document is posted via warehouse. None: Do not automatically post non-inventory item lines. Attached/Assigned: Post item charges and other non-inventory item lines assigned or attached to regular items. All: Post all non-inventory item lines.';
                    ApplicationArea = All;
                }
                field(postedReturnShptNos; Rec."Posted Return Shpt. Nos.")
                {
                    Caption = 'Posted Return Shpt. Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to posted return shipments.';
                    ApplicationArea = All;
                }
                field(copyCmtsRetOrdToRetShpt; Rec."Copy Cmts Ret.Ord. to Ret.Shpt")
                {
                    Caption = 'Copy Cmts Ret.Ord. to Ret.Shpt';
                    ToolTip = 'Specifies that comments are copied from the purchase return order to the posted return shipment.';
                    ApplicationArea = All;
                }
                field(copyCmtsRetOrdToCrMemo; Rec."Copy Cmts Ret.Ord. to Cr. Memo")
                {
                    Caption = 'Copy Cmts Ret.Ord. to Cr. Memo';
                    ToolTip = 'Specifies whether to copy comments from purchase return orders to purchase credit memos.';
                    ApplicationArea = All;
                }
                field(returnOrderNos; Rec."Return Order Nos.")
                {
                    Caption = 'Return Order Nos.';
                    ToolTip = 'Specifies the number series that is used to assign numbers to new purchase return orders.';
                    ApplicationArea = All;
                }
                field(returnShipmentOnCreditMemo; Rec."Return Shipment on Credit Memo")
                {
                    Caption = 'Return Shipment on Credit Memo';
                    ToolTip = 'Specifies that a posted return shipment and a posted purchase credit memo are automatically created when you post a credit memo.';
                    ApplicationArea = All;
                }
                field(exactCostReversingMandatory; Rec."Exact Cost Reversing Mandatory")
                {
                    Caption = 'Exact Cost Reversing Mandatory';
                    ToolTip = 'Specifies that a return transaction cannot be posted unless the Appl.-to Item Entry field on the purchase order line specifies an entry.';
                    ApplicationArea = All;
                }
                field(priceCalculationMethod; Rec."Price Calculation Method")
                {
                    Caption = 'Price Calculation Method';
                    ToolTip = 'Specifies the price calculation method that will be default for purchase transactions.';
                    ApplicationArea = All;
                }
                field(priceListNos; Rec."Price List Nos.")
                {
                    Caption = 'Price List Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to purchase price lists.';
                    ApplicationArea = All;
                }
                field(allowEditingActivePrice; Rec."Allow Editing Active Price")
                {
                    Caption = 'Allow Editing Active Price';
                    ToolTip = 'Specifies it the existing active purchase price line can be modified or removed, or a new price line can be added to the active price list.';
                    ApplicationArea = All;
                }
                field(defaultPriceListCode; Rec."Default Price List Code")
                {
                    Caption = 'Default Price List Code';
                    ToolTip = 'Specifies the code of the existing purchase price list that stores all new price lines created in the price worksheet page.';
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
