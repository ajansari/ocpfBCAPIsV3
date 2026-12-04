namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Finance.GeneralLedger.Journal;

page 91154 "ocpfPostedGenJournalLines"
{
    PageType = API;
    Caption = 'Posted General Journal Lines — copies of posted general journal lines, kept when the template or batch has Copy to Posted Jnl. Lines, with the G/L register they were posted in. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPostedGenJournalLine';
    EntitySetName = 'ocpfPostedGenJournalLines';
    SourceTable = "Posted Gen. Journal Line";
    ODataKeyFields = SystemId;
    Editable = false;
    DataAccessIntent = ReadOnly;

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
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(journalTemplateName; Rec."Journal Template Name")
                {
                    Caption = 'Journal Template Name';
                    ToolTip = 'Specifies the name of the journal template.';
                    ApplicationArea = All;
                }
                field(accountType; Rec."Account Type")
                {
                    Caption = 'Account Type';
                    ToolTip = 'Specifies the type of account that the entry on the journal line will be posted to.';
                    ApplicationArea = All;
                }
                field(accountNo; Rec."Account No.")
                {
                    Caption = 'Account No.';
                    ToolTip = 'Specifies the account number that the entry on the journal line will be posted to.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the entry''s posting date.';
                    ApplicationArea = All;
                }
                field(documentType; Rec."Document Type")
                {
                    Caption = 'Document Type';
                    ToolTip = 'Specifies the type of document that the entry on the journal line is.';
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
                    ToolTip = 'Specifies a description of the entry.';
                    ApplicationArea = All;
                }
                field(vatPct; Rec."VAT %")
                {
                    Caption = 'VAT %';
                    ToolTip = 'Specifies the relevant VAT rate for the particular combination of VAT business posting group and VAT product posting group. Do not enter the percent sign, only the number. For example, if the VAT rate is 25 %, enter 25 in this field.';
                    ApplicationArea = All;
                }
                field(balAccountNo; Rec."Bal. Account No.")
                {
                    Caption = 'Bal. Account No.';
                    ToolTip = 'Specifies the number of the general ledger, customer, vendor, or bank account to which a balancing entry for the journal line will posted (for example, a cash account for cash purchases).';
                    ApplicationArea = All;
                }
                field(currencyCode; Rec."Currency Code")
                {
                    Caption = 'Currency Code';
                    ToolTip = 'Specifies the code of the currency for the amounts on the journal line.';
                    ApplicationArea = All;
                }
                field(amount; Rec.Amount)
                {
                    Caption = 'Amount';
                    ToolTip = 'Specifies the total amount (including VAT) that the journal line consists of.';
                    ApplicationArea = All;
                }
                field(debitAmount; Rec."Debit Amount")
                {
                    Caption = 'Debit Amount';
                    ToolTip = 'Specifies the total amount (including VAT) that the journal line consists of, if it is a debit amount.';
                    ApplicationArea = All;
                }
                field(creditAmount; Rec."Credit Amount")
                {
                    Caption = 'Credit Amount';
                    ToolTip = 'Specifies the total amount (including VAT) that the journal line consists of, if it is a credit amount.';
                    ApplicationArea = All;
                }
                field(amountLcy; Rec."Amount (LCY)")
                {
                    Caption = 'Amount (LCY)';
                    ToolTip = 'Specifies the total amount in local currency (including VAT) that the journal line consists of.';
                    ApplicationArea = All;
                }
                field(balanceLcy; Rec."Balance (LCY)")
                {
                    Caption = 'Balance (LCY)';
                    ToolTip = 'Specifies the balance (lcy) for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(currencyFactor; Rec."Currency Factor")
                {
                    Caption = 'Currency Factor';
                    ToolTip = 'Specifies the currency factor for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(salesPurchLcy; Rec."Sales/Purch. (LCY)")
                {
                    Caption = 'Sales/Purch. (LCY)';
                    ToolTip = 'Specifies the line''s net amount (the amount excluding VAT) if you are using this journal line for an invoice.';
                    ApplicationArea = All;
                }
                field(profitLcy; Rec."Profit (LCY)")
                {
                    Caption = 'Profit (LCY)';
                    ToolTip = 'Specifies the line''s profit amount if you are using this journal line for an invoice.';
                    ApplicationArea = All;
                }
                field(invDiscountLcy; Rec."Inv. Discount (LCY)")
                {
                    Caption = 'Inv. Discount (LCY)';
                    ToolTip = 'Specifies the amount of the invoice discount if you are using this journal line for an invoice.';
                    ApplicationArea = All;
                }
                field(billToPayToNo; Rec."Bill-to/Pay-to No.")
                {
                    Caption = 'Bill-to/Pay-to No.';
                    ToolTip = 'Specifies the number of the bill-to customer or pay-to vendor that the entry is linked to.';
                    ApplicationArea = All;
                }
                field(postingGroup; Rec."Posting Group")
                {
                    Caption = 'Posting Group';
                    ToolTip = 'Specifies the posting group that will be used in posting the journal line.The field is used only if the account type is either customer or vendor.';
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
                field(salespersPurchCode; Rec."Salespers./Purch. Code")
                {
                    Caption = 'Salespers./Purch. Code';
                    ToolTip = 'Specifies the salesperson or purchaser who is linked to the journal line.';
                    ApplicationArea = All;
                }
                field(sourceCode; Rec."Source Code")
                {
                    Caption = 'Source Code';
                    ToolTip = 'Specifies the source code for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(systemCreatedEntry; Rec."System-Created Entry")
                {
                    Caption = 'System-Created Entry';
                    ToolTip = 'Specifies the system-created entry for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(onHold; Rec."On Hold")
                {
                    Caption = 'On Hold';
                    ToolTip = 'Specifies that the related entry represents an unpaid invoice for which either a payment suggestion, a reminder, or a finance charge memo exists.';
                    ApplicationArea = All;
                }
                field(appliesToDocType; Rec."Applies-to Doc. Type")
                {
                    Caption = 'Applies-to Doc. Type';
                    ToolTip = 'Specifies the type of the posted document that this document or journal line will be applied to when you post, for example to register payment.';
                    ApplicationArea = All;
                }
                field(appliesToDocNo; Rec."Applies-to Doc. No.")
                {
                    Caption = 'Applies-to Doc. No.';
                    ToolTip = 'Specifies the number of the posted document that this document or journal line will be applied to when you post, for example to register payment.';
                    ApplicationArea = All;
                }
                field(dueDate; Rec."Due Date")
                {
                    Caption = 'Due Date';
                    ToolTip = 'Specifies the due date on the entry.';
                    ApplicationArea = All;
                }
                field(pmtDiscountDate; Rec."Pmt. Discount Date")
                {
                    Caption = 'Pmt. Discount Date';
                    ToolTip = 'Specifies the date on which the amount in the entry must be paid for a payment discount to be granted.';
                    ApplicationArea = All;
                }
                field(paymentDiscountPct; Rec."Payment Discount %")
                {
                    Caption = 'Payment Discount %';
                    ToolTip = 'Specifies the payment discount percent granted if payment is made on or before the date in the Pmt. Discount Date field.';
                    ApplicationArea = All;
                }
                field(jobNo; Rec."Job No.")
                {
                    Caption = 'Project No.';
                    ToolTip = 'Specifies the number of the related project.';
                    ApplicationArea = All;
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity of items to be included on the journal line.';
                    ApplicationArea = All;
                }
                field(vatAmount; Rec."VAT Amount")
                {
                    Caption = 'VAT Amount';
                    ToolTip = 'Specifies the amount of VAT included in the total amount.';
                    ApplicationArea = All;
                }
                field(vatPosting; Rec."VAT Posting")
                {
                    Caption = 'VAT Posting';
                    ToolTip = 'Specifies the vat posting for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(paymentTermsCode; Rec."Payment Terms Code")
                {
                    Caption = 'Payment Terms Code';
                    ToolTip = 'Specifies a formula that calculates the payment due date, payment discount date, and payment discount amount.';
                    ApplicationArea = All;
                }
                field(appliesToId; Rec."Applies-to ID")
                {
                    Caption = 'Applies-to ID';
                    ToolTip = 'Specifies the ID of entries that will be applied to when you choose the Apply Entries action.';
                    ApplicationArea = All;
                }
                field(businessUnitCode; Rec."Business Unit Code")
                {
                    Caption = 'Business Unit Code';
                    ToolTip = 'Specifies the code of the business unit that the entry derives from in a consolidated company.';
                    ApplicationArea = All;
                }
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                    ToolTip = 'Specifies the name of the journal batch.';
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
                    ToolTip = 'Specifies a recurring method if the Recurring field of the General Journal Template table indicates the journal is recurring.';
                    ApplicationArea = All;
                }
                field(expirationDate; Rec."Expiration Date")
                {
                    Caption = 'Expiration Date';
                    ToolTip = 'Specifies the last date the recurring journal will be posted, if you have indicated in the journal is recurring.';
                    ApplicationArea = All;
                }
                field(recurringFrequency; Rec."Recurring Frequency")
                {
                    Caption = 'Recurring Frequency';
                    ToolTip = 'Specifies a recurring frequency if the Recurring field of the General Journal Template table indicates the journal is recurring.';
                    ApplicationArea = All;
                }
                field(genPostingType; Rec."Gen. Posting Type")
                {
                    Caption = 'Gen. Posting Type';
                    ToolTip = 'Specifies the general posting type that will be used when you post the entry on this journal line.';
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
                field(vatCalculationType; Rec."VAT Calculation Type")
                {
                    Caption = 'VAT Calculation Type';
                    ToolTip = 'Specifies the vat calculation type for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(eu3PartyTrade; Rec."EU 3-Party Trade")
                {
                    Caption = 'EU 3-Party Trade';
                    ToolTip = 'Specifies the eu 3-party trade for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(allowApplication; Rec."Allow Application")
                {
                    Caption = 'Allow Application';
                    ToolTip = 'Specifies the allow application for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(balAccountType; Rec."Bal. Account Type")
                {
                    Caption = 'Bal. Account Type';
                    ToolTip = 'Specifies the code for the balancing account type that should be used in this journal line.';
                    ApplicationArea = All;
                }
                field(balGenPostingType; Rec."Bal. Gen. Posting Type")
                {
                    Caption = 'Bal. Gen. Posting Type';
                    ToolTip = 'Specifies the general posting type associated with the balancing account that will be used when you post the entry on the journal line.';
                    ApplicationArea = All;
                }
                field(balGenBusPostingGroup; Rec."Bal. Gen. Bus. Posting Group")
                {
                    Caption = 'Bal. Gen. Bus. Posting Group';
                    ToolTip = 'Specifies the general business posting group code associated with the balancing account that will be used when you post the entry.';
                    ApplicationArea = All;
                }
                field(balGenProdPostingGroup; Rec."Bal. Gen. Prod. Posting Group")
                {
                    Caption = 'Bal. Gen. Prod. Posting Group';
                    ToolTip = 'Specifies the general product posting group code associated with the balancing account that will be used when you post the entry.';
                    ApplicationArea = All;
                }
                field(balVatCalculationType; Rec."Bal. VAT Calculation Type")
                {
                    Caption = 'Bal. VAT Calculation Type';
                    ToolTip = 'Specifies the bal. vat calculation type for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(balVatPct; Rec."Bal. VAT %")
                {
                    Caption = 'Bal. VAT %';
                    ToolTip = 'Specifies the bal. vat % for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(balVatAmount; Rec."Bal. VAT Amount")
                {
                    Caption = 'Bal. VAT Amount';
                    ToolTip = 'Specifies the amount of Bal. VAT included in the total amount.';
                    ApplicationArea = All;
                }
                field(bankPaymentType; Rec."Bank Payment Type")
                {
                    Caption = 'Bank Payment Type';
                    ToolTip = 'Specifies the code for the payment type to be used for the entry on the journal line.';
                    ApplicationArea = All;
                }
                field(vatBaseAmount; Rec."VAT Base Amount")
                {
                    Caption = 'VAT Base Amount';
                    ToolTip = 'Specifies the vat base amount for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(balVatBaseAmount; Rec."Bal. VAT Base Amount")
                {
                    Caption = 'Bal. VAT Base Amount';
                    ToolTip = 'Specifies the bal. vat base amount for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(correction; Rec.Correction)
                {
                    Caption = 'Correction';
                    ToolTip = 'Specifies the entry as a corrective entry. You can use the field if you need to post a corrective entry to an account.';
                    ApplicationArea = All;
                }
                field(printPostedDocuments; Rec."Print Posted Documents")
                {
                    Caption = 'Print Posted Documents';
                    ToolTip = 'Specifies the print posted documents for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(checkPrinted; Rec."Check Printed")
                {
                    Caption = 'Check Printed';
                    ToolTip = 'Specifies whether a check has been printed for the amount on the payment journal line.';
                    ApplicationArea = All;
                }
                field(documentDate; Rec."Document Date")
                {
                    Caption = 'Document Date';
                    ToolTip = 'Specifies the date on which you created the journal line.';
                    ApplicationArea = All;
                }
                field(externalDocumentNo; Rec."External Document No.")
                {
                    Caption = 'External Document No.';
                    ToolTip = 'Specifies a document number that refers to the customer''s or vendor''s numbering system.';
                    ApplicationArea = All;
                }
                field(sourceType; Rec."Source Type")
                {
                    Caption = 'Source Type';
                    ToolTip = 'Specifies the account type of the customer or vendor that the payment relates to.';
                    ApplicationArea = All;
                }
                field(sourceNo; Rec."Source No.")
                {
                    Caption = 'Source No.';
                    ToolTip = 'Specifies the number of the customer or vendor that the payment relates to.';
                    ApplicationArea = All;
                }
                field(postingNoSeries; Rec."Posting No. Series")
                {
                    Caption = 'Posting No. Series';
                    ToolTip = 'Specifies the posting no. series for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(taxAreaCode; Rec."Tax Area Code")
                {
                    Caption = 'Tax Area Code';
                    ToolTip = 'Specifies the tax area that is used to calculate and post sales tax.';
                    ApplicationArea = All;
                }
                field(taxLiable; Rec."Tax Liable")
                {
                    Caption = 'Tax Liable';
                    ToolTip = 'Specifies if the customer or vendor is liable for sales tax.';
                    ApplicationArea = All;
                }
                field(taxGroupCode; Rec."Tax Group Code")
                {
                    Caption = 'Tax Group Code';
                    ToolTip = 'Specifies the tax group that is used to calculate and post sales tax.';
                    ApplicationArea = All;
                }
                field(useTax; Rec."Use Tax")
                {
                    Caption = 'Use Tax';
                    ToolTip = 'Specifies that the purchase is subject to use tax. Use tax is a sales tax that is paid on items that are purchased by a company and are used by that company instead of being sold to a customer.';
                    ApplicationArea = All;
                }
                field(balTaxAreaCode; Rec."Bal. Tax Area Code")
                {
                    Caption = 'Bal. Tax Area Code';
                    ToolTip = 'Specifies the bal. tax area code for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(balTaxLiable; Rec."Bal. Tax Liable")
                {
                    Caption = 'Bal. Tax Liable';
                    ToolTip = 'Specifies the bal. tax liable for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(balTaxGroupCode; Rec."Bal. Tax Group Code")
                {
                    Caption = 'Bal. Tax Group Code';
                    ToolTip = 'Specifies the bal. tax group code for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(balUseTax; Rec."Bal. Use Tax")
                {
                    Caption = 'Bal. Use Tax';
                    ToolTip = 'Specifies the bal. use tax for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(vatBusPostingGroup; Rec."VAT Bus. Posting Group")
                {
                    Caption = 'VAT Bus. Posting Group';
                    ToolTip = 'Specifies the VAT business posting group code that will be used when you post the entry on the journal line.';
                    ApplicationArea = All;
                }
                field(vatProdPostingGroup; Rec."VAT Prod. Posting Group")
                {
                    Caption = 'VAT Prod. Posting Group';
                    ToolTip = 'Specifies the VAT product posting group. Links business transactions made for the item, resource, or G/L account with the general ledger, to account for VAT amounts resulting from trade with that record.';
                    ApplicationArea = All;
                }
                field(balVatBusPostingGroup; Rec."Bal. VAT Bus. Posting Group")
                {
                    Caption = 'Bal. VAT Bus. Posting Group';
                    ToolTip = 'Specifies the code of the VAT business posting group that will be used when you post the entry on the journal line.';
                    ApplicationArea = All;
                }
                field(balVatProdPostingGroup; Rec."Bal. VAT Prod. Posting Group")
                {
                    Caption = 'Bal. VAT Prod. Posting Group';
                    ToolTip = 'Specifies the code of the VAT product posting group that will be used when you post the entry on the journal line.';
                    ApplicationArea = All;
                }
                field(additionalCurrencyPosting; Rec."Additional-Currency Posting")
                {
                    Caption = 'Additional-Currency Posting';
                    ToolTip = 'Specifies the additional-currency posting for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(faAddCurrencyFactor; Rec."FA Add.-Currency Factor")
                {
                    Caption = 'FA Add.-Currency Factor';
                    ToolTip = 'Specifies the fa add.-currency factor for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(sourceCurrencyCode; Rec."Source Currency Code")
                {
                    Caption = 'Source Currency Code';
                    ToolTip = 'Specifies the source currency code for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(sourceCurrencyAmount; Rec."Source Currency Amount")
                {
                    Caption = 'Source Currency Amount';
                    ToolTip = 'Specifies the source currency amount for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(sourceCurrVatBaseAmount; Rec."Source Curr. VAT Base Amount")
                {
                    Caption = 'Source Curr. VAT Base Amount';
                    ToolTip = 'Specifies the source curr. vat base amount for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(sourceCurrVatAmount; Rec."Source Curr. VAT Amount")
                {
                    Caption = 'Source Curr. VAT Amount';
                    ToolTip = 'Specifies the source curr. vat amount for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(vatBaseDiscountPct; Rec."VAT Base Discount %")
                {
                    Caption = 'VAT Base Discount %';
                    ToolTip = 'Specifies the vat base discount % for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(vatAmountLcy; Rec."VAT Amount (LCY)")
                {
                    Caption = 'VAT Amount (LCY)';
                    ToolTip = 'Specifies the vat amount (lcy) for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(vatBaseAmountLcy; Rec."VAT Base Amount (LCY)")
                {
                    Caption = 'VAT Base Amount (LCY)';
                    ToolTip = 'Specifies the vat base amount (lcy) for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(balVatAmountLcy; Rec."Bal. VAT Amount (LCY)")
                {
                    Caption = 'Bal. VAT Amount (LCY)';
                    ToolTip = 'Specifies the bal. vat amount (lcy) for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(balVatBaseAmountLcy; Rec."Bal. VAT Base Amount (LCY)")
                {
                    Caption = 'Bal. VAT Base Amount (LCY)';
                    ToolTip = 'Specifies the bal. vat base amount (lcy) for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(reversingEntry; Rec."Reversing Entry")
                {
                    Caption = 'Reversing Entry';
                    ToolTip = 'Specifies the reversing entry for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(allowZeroAmountPosting; Rec."Allow Zero-Amount Posting")
                {
                    Caption = 'Allow Zero-Amount Posting';
                    ToolTip = 'Specifies the allow zero-amount posting for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(shipToOrderAddressCode; Rec."Ship-to/Order Address Code")
                {
                    Caption = 'Ship-to/Order Address Code';
                    ToolTip = 'Specifies the address code of the ship-to customer or order-from vendor that the entry is linked to.';
                    ApplicationArea = All;
                }
                field(vatDifference; Rec."VAT Difference")
                {
                    Caption = 'VAT Difference';
                    ToolTip = 'Specifies the difference between the calculated VAT amount and a VAT amount that you have entered manually.';
                    ApplicationArea = All;
                }
                field(balVatDifference; Rec."Bal. VAT Difference")
                {
                    Caption = 'Bal. VAT Difference';
                    ToolTip = 'Specifies the difference between the calculate VAT amount and the VAT amount that you have entered manually.';
                    ApplicationArea = All;
                }
                field(icPartnerCode; Rec."IC Partner Code")
                {
                    Caption = 'IC Partner Code';
                    ToolTip = 'Specifies the ic partner code for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(icDirection; Rec."IC Direction")
                {
                    Caption = 'IC Direction';
                    ToolTip = 'Specifies the ic direction for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(icPartnerTransactionNo; Rec."IC Partner Transaction No.")
                {
                    Caption = 'IC Partner Transaction No.';
                    ToolTip = 'Specifies the ic partner transaction no. for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(sellToBuyFromNo; Rec."Sell-to/Buy-from No.")
                {
                    Caption = 'Sell-to/Buy-from No.';
                    ToolTip = 'Specifies the sell-to/buy-from no. for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(vatRegistrationNo; Rec."VAT Registration No.")
                {
                    Caption = 'VAT Registration No.';
                    ToolTip = 'Specifies the vat registration no. for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(countryRegionCode; Rec."Country/Region Code")
                {
                    Caption = 'Country/Region Code';
                    ToolTip = 'Specifies the country/region code for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(prepayment; Rec.Prepayment)
                {
                    Caption = 'Prepayment';
                    ToolTip = 'Specifies the prepayment for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(financialVoid; Rec."Financial Void")
                {
                    Caption = 'Financial Void';
                    ToolTip = 'Specifies the financial void for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(copyVatSetupToJnlLines; Rec."Copy VAT Setup to Jnl. Lines")
                {
                    Caption = 'Copy VAT Setup to Jnl. Lines';
                    ToolTip = 'Specifies the copy vat setup to jnl. lines for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(vatBaseBeforePmtDisc; Rec."VAT Base Before Pmt. Disc.")
                {
                    Caption = 'VAT Base Before Pmt. Disc.';
                    ToolTip = 'Specifies the vat base before pmt. disc. for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(origPmtDiscPossible; Rec."Orig. Pmt. Disc. Possible")
                {
                    Caption = 'Original Pmt. Disc. Possible';
                    ToolTip = 'Specifies the original pmt. disc. possible for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(origPmtDiscPossibleLcy; Rec."Orig. Pmt. Disc. Possible(LCY)")
                {
                    Caption = 'Orig. Pmt. Disc. Possible (LCY)';
                    ToolTip = 'Specifies the orig. pmt. disc. possible (lcy) for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(icAccountType; Rec."IC Account Type")
                {
                    Caption = 'IC Account Type';
                    ToolTip = 'Specifies the type of the account that you want to use for the transaction with your IC partner.';
                    ApplicationArea = All;
                }
                field(icAccountNo; Rec."IC Account No.")
                {
                    Caption = 'IC Account No.';
                    ToolTip = 'Specifies the number of the general ledger or bank account that the IC transaction is posted to.';
                    ApplicationArea = All;
                }
                field(jobQueueStatus; Rec."Job Queue Status")
                {
                    Caption = 'Job Queue Status';
                    ToolTip = 'Specifies the status of a job queue entry or task that handles the posting of general journals.';
                    ApplicationArea = All;
                }
                field(jobQueueEntryId; Rec."Job Queue Entry ID")
                {
                    Caption = 'Job Queue Entry ID';
                    ToolTip = 'Specifies the job queue entry id for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(incomingDocumentEntryNo; Rec."Incoming Document Entry No.")
                {
                    Caption = 'Incoming Document Entry No.';
                    ToolTip = 'Specifies the number of the incoming document that this general journal line is created for.';
                    ApplicationArea = All;
                }
                field(creditorNo; Rec."Creditor No.")
                {
                    Caption = 'Creditor No.';
                    ToolTip = 'Specifies the vendor who sent the purchase invoice.';
                    ApplicationArea = All;
                }
                field(paymentReference; Rec."Payment Reference")
                {
                    Caption = 'Payment Reference';
                    ToolTip = 'Specifies the payment of the purchase invoice.';
                    ApplicationArea = All;
                }
                field(paymentMethodCode; Rec."Payment Method Code")
                {
                    Caption = 'Payment Method Code';
                    ToolTip = 'Specifies how to make payment, such as with bank transfer, cash, or check.';
                    ApplicationArea = All;
                }
                field(appliesToExtDocNo; Rec."Applies-to Ext. Doc. No.")
                {
                    Caption = 'Applies-to Ext. Doc. No.';
                    ToolTip = 'Specifies the external document number that will be exported in the payment file.';
                    ApplicationArea = All;
                }
                field(invoiceReceivedDate; Rec."Invoice Received Date")
                {
                    Caption = 'Invoice Received Date';
                    ToolTip = 'Specifies the date when the related document was received.';
                    ApplicationArea = All;
                }
                field(recipientBankAccount; Rec."Recipient Bank Account")
                {
                    Caption = 'Recipient Bank Account';
                    ToolTip = 'Specifies the bank account that the amount will be transferred to after it has been exported from the payment journal.';
                    ApplicationArea = All;
                }
                field(messageToRecipient; Rec."Message to Recipient")
                {
                    Caption = 'Message to Recipient';
                    ToolTip = 'Specifies the message exported to the payment file when you use the Export Payments to File function in the Payment Journal window.';
                    ApplicationArea = All;
                }
                field(exportedToPaymentFile; Rec."Exported to Payment File")
                {
                    Caption = 'Exported to Payment File';
                    ToolTip = 'Specifies that the payment journal line was exported to a payment file.';
                    ApplicationArea = All;
                }
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
                    ToolTip = 'Specifies the dimension set id for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(jobTaskNo; Rec."Job Task No.")
                {
                    Caption = 'Project Task No.';
                    ToolTip = 'Specifies the number of the related project task.';
                    ApplicationArea = All;
                }
                field(jobUnitPriceLcy; Rec."Job Unit Price (LCY)")
                {
                    Caption = 'Project Unit Price (LCY)';
                    ToolTip = 'Specifies the unit price, in the local currency, for the selected account type and account number on the journal line.';
                    ApplicationArea = All;
                }
                field(jobTotalPriceLcy; Rec."Job Total Price (LCY)")
                {
                    Caption = 'Project Total Price (LCY)';
                    ToolTip = 'Specifies the total price for the journal line, in the local currency. The value is calculated as follows: Quantity x Unit Price (LCY).';
                    ApplicationArea = All;
                }
                field(jobQuantity; Rec."Job Quantity")
                {
                    Caption = 'Project Quantity';
                    ToolTip = 'Specifies the quantity for the project ledger entry that is derived from posting the journal line. If the Project Quantity is 0, the total amount on the project ledger entry will also be 0.';
                    ApplicationArea = All;
                }
                field(jobUnitCostLcy; Rec."Job Unit Cost (LCY)")
                {
                    Caption = 'Project Unit Cost (LCY)';
                    ToolTip = 'Specifies the project cost of one unit of the item or resource on the journal line, in the local currency. The value is calculated as follows: Project Total Cost (LCY) / Project Quantity.';
                    ApplicationArea = All;
                }
                field(jobLineDiscountPct; Rec."Job Line Discount %")
                {
                    Caption = 'Project Line Discount %';
                    ToolTip = 'Specifies the line discount percentage of the project ledger entry that is related to the purchase line.';
                    ApplicationArea = All;
                }
                field(jobLineDiscAmountLcy; Rec."Job Line Disc. Amount (LCY)")
                {
                    Caption = 'Project Line Disc. Amount (LCY)';
                    ToolTip = 'Specifies the project line disc. amount (lcy) for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(jobUnitOfMeasureCode; Rec."Job Unit Of Measure Code")
                {
                    Caption = 'Project Unit Of Measure Code';
                    ToolTip = 'Specifies the unit of measure code that is used to determine the unit price. This code specifies how the quantity is measured, for example, by the box or by the piece. The application retrieves this code from the corresponding item or resource card.';
                    ApplicationArea = All;
                }
                field(jobLineType; Rec."Job Line Type")
                {
                    Caption = 'Project Line Type';
                    ToolTip = 'Specifies the type of planning line to create when a project ledger entry is posted. If the field is empty, no planning lines are created.';
                    ApplicationArea = All;
                }
                field(jobUnitPrice; Rec."Job Unit Price")
                {
                    Caption = 'Project Unit Price';
                    ToolTip = 'Specifies the unit price for the selected account type and account number on the journal line.';
                    ApplicationArea = All;
                }
                field(jobTotalPrice; Rec."Job Total Price")
                {
                    Caption = 'Project Total Price';
                    ToolTip = 'Specifies the total price for the journal line. The value is calculated as follows: Quantity x Unit Price (LCY).';
                    ApplicationArea = All;
                }
                field(jobUnitCost; Rec."Job Unit Cost")
                {
                    Caption = 'Project Unit Cost';
                    ToolTip = 'Specifies the project cost of one unit of the item or resource on the journal line. The value is calculated as follows: Project Total Cost (LCY) / Project Quantity.';
                    ApplicationArea = All;
                }
                field(jobTotalCost; Rec."Job Total Cost")
                {
                    Caption = 'Project Total Cost';
                    ToolTip = 'Specifies if you have assigned a project number and a project task number to the journal line. It shows the amount excluding VAT divided by the project quantity for the journal line. The amount is shown in the currency specified for the project. The value field is calculated as follows: (Amount - VAT Amount) x (Project Currency Rate/Currency Rate).';
                    ApplicationArea = All;
                }
                field(jobLineDiscountAmount; Rec."Job Line Discount Amount")
                {
                    Caption = 'Project Line Discount Amount';
                    ToolTip = 'Specifies the line discount amount of the project ledger entry.';
                    ApplicationArea = All;
                }
                field(jobLineAmount; Rec."Job Line Amount")
                {
                    Caption = 'Project Line Amount';
                    ToolTip = 'Specifies the line amount of the project ledger entry.';
                    ApplicationArea = All;
                }
                field(jobTotalCostLcy; Rec."Job Total Cost (LCY)")
                {
                    Caption = 'Project Total Cost (LCY)';
                    ToolTip = 'Specifies the project total cost if you have assigned a project number and a project task number to the journal line. It shows the Amount (LCY) excluding VAT Amount (LCY)for the journal line.';
                    ApplicationArea = All;
                }
                field(jobLineAmountLcy; Rec."Job Line Amount (LCY)")
                {
                    Caption = 'Project Line Amount (LCY)';
                    ToolTip = 'Specifies the line amount of the project ledger entry.';
                    ApplicationArea = All;
                }
                field(jobCurrencyFactor; Rec."Job Currency Factor")
                {
                    Caption = 'Project Currency Factor';
                    ToolTip = 'Specifies the project currency factor for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(jobCurrencyCode; Rec."Job Currency Code")
                {
                    Caption = 'Project Currency Code';
                    ToolTip = 'Specifies the project currency code for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(jobPlanningLineNo; Rec."Job Planning Line No.")
                {
                    Caption = 'Project Planning Line No.';
                    ToolTip = 'Specifies the project planning line number that the usage should be linked to when the project journal is posted. You can only link to project planning lines that have the Apply Usage Link option enabled.';
                    ApplicationArea = All;
                }
                field(jobRemainingQty; Rec."Job Remaining Qty.")
                {
                    Caption = 'Project Remaining Qty.';
                    ToolTip = 'Specifies the quantity that remains to complete a project.';
                    ApplicationArea = All;
                }
                field(directDebitMandateId; Rec."Direct Debit Mandate ID")
                {
                    Caption = 'Direct Debit Mandate ID';
                    ToolTip = 'Specifies the identification of the direct-debit mandate that is being used on the journal lines to process a direct debit collection.';
                    ApplicationArea = All;
                }
                field(dataExchEntryNo; Rec."Data Exch. Entry No.")
                {
                    Caption = 'Data Exch. Entry No.';
                    ToolTip = 'Specifies the data exch. entry no. for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(payerInformation; Rec."Payer Information")
                {
                    Caption = 'Payer Information';
                    ToolTip = 'Specifies payer information that is imported with the bank statement file.';
                    ApplicationArea = All;
                }
                field(transactionInformation; Rec."Transaction Information")
                {
                    Caption = 'Transaction Information';
                    ToolTip = 'Specifies transaction information that is imported with the bank statement file.';
                    ApplicationArea = All;
                }
                field(dataExchLineNo; Rec."Data Exch. Line No.")
                {
                    Caption = 'Data Exch. Line No.';
                    ToolTip = 'Specifies the data exch. line no. for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(appliedAutomatically; Rec."Applied Automatically")
                {
                    Caption = 'Applied Automatically';
                    ToolTip = 'Specifies that the general journal line has been automatically applied with a matching payment using the Apply Automatically function.';
                    ApplicationArea = All;
                }
                field(deferralCode; Rec."Deferral Code")
                {
                    Caption = 'Deferral Code';
                    ToolTip = 'Specifies the deferral template that governs how expenses or revenue are deferred to the different accounting periods when the expenses or revenue were incurred.';
                    ApplicationArea = All;
                }
                field(deferralLineNo; Rec."Deferral Line No.")
                {
                    Caption = 'Deferral Line No.';
                    ToolTip = 'Specifies the deferral line no. for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(campaignNo; Rec."Campaign No.")
                {
                    Caption = 'Campaign No.';
                    ToolTip = 'Specifies the number of the campaign the journal line is linked to.';
                    ApplicationArea = All;
                }
                field(prodOrderNo; Rec."Prod. Order No.")
                {
                    Caption = 'Prod. Order No.';
                    ToolTip = 'Specifies the prod. order no. for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(faPostingDate; Rec."FA Posting Date")
                {
                    Caption = 'FA Posting Date';
                    ToolTip = 'Specifies the posting date of the related fixed asset transaction, such as a depreciation.';
                    ApplicationArea = All;
                }
                field(faPostingType; Rec."FA Posting Type")
                {
                    Caption = 'FA Posting Type';
                    ToolTip = 'Specifies the posting type, if Account Type field contains Fixed Asset.';
                    ApplicationArea = All;
                }
                field(depreciationBookCode; Rec."Depreciation Book Code")
                {
                    Caption = 'Depreciation Book Code';
                    ToolTip = 'Specifies the code for the depreciation book to which the line will be posted if you have selected Fixed Asset in the Type field for this line.';
                    ApplicationArea = All;
                }
                field(salvageValue; Rec."Salvage Value")
                {
                    Caption = 'Salvage Value';
                    ToolTip = 'Specifies the estimated residual value of a fixed asset when it can no longer be used.';
                    ApplicationArea = All;
                }
                field(noOfDepreciationDays; Rec."No. of Depreciation Days")
                {
                    Caption = 'No. of Depreciation Days';
                    ToolTip = 'Specifies the number of depreciation days if you have selected the Depreciation or Custom 1 option in the FA Posting Type field.';
                    ApplicationArea = All;
                }
                field(deprUntilFaPostingDate; Rec."Depr. until FA Posting Date")
                {
                    Caption = 'Depr. until FA Posting Date';
                    ToolTip = 'Specifies if depreciation should be calculated until the FA posting date of the line.';
                    ApplicationArea = All;
                }
                field(deprAcquisitionCost; Rec."Depr. Acquisition Cost")
                {
                    Caption = 'Depr. Acquisition Cost';
                    ToolTip = 'Specifies if, when this line was posted, the additional acquisition cost posted on the line was depreciated in proportion to the amount by which the fixed asset had already been depreciated.';
                    ApplicationArea = All;
                }
                field(maintenanceCode; Rec."Maintenance Code")
                {
                    Caption = 'Maintenance Code';
                    ToolTip = 'Specifies a maintenance code.';
                    ApplicationArea = All;
                }
                field(insuranceNo; Rec."Insurance No.")
                {
                    Caption = 'Insurance No.';
                    ToolTip = 'Specifies an insurance code if you have selected the Acquisition Cost option in the FA Posting Type field.';
                    ApplicationArea = All;
                }
                field(budgetedFaNo; Rec."Budgeted FA No.")
                {
                    Caption = 'Budgeted FA No.';
                    ToolTip = 'Specifies the number of a fixed asset with the Budgeted Asset check box selected. When you post the journal or document line, an additional entry is created for the budgeted fixed asset where the amount has the opposite sign.';
                    ApplicationArea = All;
                }
                field(duplicateInDepreciationBook; Rec."Duplicate in Depreciation Book")
                {
                    Caption = 'Duplicate in Depreciation Book';
                    ToolTip = 'Specifies a depreciation book code if you want the journal line to be posted to that depreciation book, as well as to the depreciation book in the Depreciation Book Code field.';
                    ApplicationArea = All;
                }
                field(useDuplicationList; Rec."Use Duplication List")
                {
                    Caption = 'Use Duplication List';
                    ToolTip = 'Specifies whether the line is to be posted to all depreciation books, using different journal batches and with a check mark in the Part of Duplication List field.';
                    ApplicationArea = All;
                }
                field(faReclassificationEntry; Rec."FA Reclassification Entry")
                {
                    Caption = 'FA Reclassification Entry';
                    ToolTip = 'Specifies if the entry was generated from a fixed asset reclassification journal.';
                    ApplicationArea = All;
                }
                field(faErrorEntryNo; Rec."FA Error Entry No.")
                {
                    Caption = 'FA Error Entry No.';
                    ToolTip = 'Specifies the number of a posted FA ledger entry to mark as an error entry.';
                    ApplicationArea = All;
                }
                field(indexEntry; Rec."Index Entry")
                {
                    Caption = 'Index Entry';
                    ToolTip = 'Specifies the index entry for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(sourceLineNo; Rec."Source Line No.")
                {
                    Caption = 'Source Line No.';
                    ToolTip = 'Specifies the source line no. for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies a comment about the activity on the journal line. Note that the comment is not carried forward to posted entries.';
                    ApplicationArea = All;
                }
                field(checkExported; Rec."Check Exported")
                {
                    Caption = 'Check Exported';
                    ToolTip = 'Specifies the check exported for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(checkTransmitted; Rec."Check Transmitted")
                {
                    Caption = 'Check Transmitted';
                    ToolTip = 'Specifies the check transmitted for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(nonDeductibleVatPct; Rec."Non-Deductible VAT %")
                {
                    Caption = 'Non-Deductible VAT %';
                    ToolTip = 'Specifies the non-deductible vat % for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(nonDeductibleVatBase; Rec."Non-Deductible VAT Base")
                {
                    Caption = 'Non-Deductible VAT Base';
                    ToolTip = 'Specifies the non-deductible vat base for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(nonDeductibleVatAmount; Rec."Non-Deductible VAT Amount")
                {
                    Caption = 'Non-Deductible VAT Amount';
                    ToolTip = 'Specifies the non-deductible vat amount for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(nonDeductibleVatBaseLcy; Rec."Non-Deductible VAT Base LCY")
                {
                    Caption = 'Non-Deductible VAT Base LCY';
                    ToolTip = 'Specifies the non-deductible vat base lcy for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(nonDeductibleVatAmountLcy; Rec."Non-Deductible VAT Amount LCY")
                {
                    Caption = 'Non-Deductible VAT Amount LCY';
                    ToolTip = 'Specifies the non-deductible vat amount lcy for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(nonDeductibleVatBaseAcy; Rec."Non-Deductible VAT Base ACY")
                {
                    Caption = 'Non-Deductible VAT Base ACY';
                    ToolTip = 'Specifies the non-deductible vat base acy for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(nonDeductibleVatAmountAcy; Rec."Non-Deductible VAT Amount ACY")
                {
                    Caption = 'Non-Deductible VAT Amount ACY';
                    ToolTip = 'Specifies the non-deductible vat amount acy for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(nonDeductibleVatDiff; Rec."Non-Deductible VAT Diff.")
                {
                    Caption = 'Non-Deductible VAT Difference';
                    ToolTip = 'Specifies the non-deductible vat difference for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(accountId; Rec."Account Id")
                {
                    Caption = 'Account Id';
                    ToolTip = 'Specifies the account id for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(customerId; Rec."Customer Id")
                {
                    Caption = 'Customer Id';
                    ToolTip = 'Specifies the customer id for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(appliesToInvoiceId; Rec."Applies-to Invoice Id")
                {
                    Caption = 'Applies-to Invoice Id';
                    ToolTip = 'Specifies the applies-to invoice id for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(contactGraphId; Rec."Contact Graph Id")
                {
                    Caption = 'Contact Graph Id';
                    ToolTip = 'Specifies the contact graph id for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(lastModifiedDatetime; Rec."Last Modified DateTime")
                {
                    Caption = 'Last Modified DateTime';
                    ToolTip = 'Specifies the last modified datetime for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(journalBatchId; Rec."Journal Batch Id")
                {
                    Caption = 'Journal Batch Id';
                    ToolTip = 'Specifies the journal batch id for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(paymentMethodId; Rec."Payment Method Id")
                {
                    Caption = 'Payment Method Id';
                    ToolTip = 'Specifies the payment method id for this posted general journal line record.';
                    ApplicationArea = All;
                }
                field(gLRegisterNo; Rec."G/L Register No.")
                {
                    Caption = 'G/L Register No.';
                    ToolTip = 'Specifies the number of the general ledger register.';
                    ApplicationArea = All;
                }
                field(indentation; Rec.Indentation)
                {
                    Caption = 'Indentation';
                    ToolTip = 'Specifies the indentation for this posted general journal line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
