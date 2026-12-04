namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Finance.GeneralLedger.Journal;

page 91152 "ocpfStandardGenJournalLines"
{
    PageType = API;
    Caption = 'Standard General Journal Lines — the saved lines of each standard general journal.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfStandardGenJournalLine';
    EntitySetName = 'ocpfStandardGenJournalLines';
    SourceTable = "Standard General Journal Line";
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
                    ToolTip = 'Specifies the name of the journal template.';
                    ApplicationArea = All;
                    Editable = true;
                }
                field(standardJournalCode; Rec."Standard Journal Code")
                {
                    Caption = 'Standard Journal Code';
                    ToolTip = 'Specifies the standard journal code for this standard general journal line record.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this standard general journal line record.';
                    ApplicationArea = All;
                    Editable = true;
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
                field(documentType; Rec."Document Type")
                {
                    Caption = 'Document Type';
                    ToolTip = 'Specifies the type of document that the entry on the journal line is.';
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
                field(balAccountType; Rec."Bal. Account Type")
                {
                    Caption = 'Bal. Account Type';
                    ToolTip = 'Specifies the type of account that a balancing entry is posted to, such as BANK for a cash account.';
                    ApplicationArea = All;
                }
                field(balAccountNo; Rec."Bal. Account No.")
                {
                    Caption = 'Bal. Account No.';
                    ToolTip = 'Specifies the number of the general ledger, customer, vendor, or bank account that the balancing entry is posted to, such as a cash account for cash purchases.';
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
                    ToolTip = 'Specifies the total of the ledger entries that represent debits.';
                    ApplicationArea = All;
                }
                field(creditAmount; Rec."Credit Amount")
                {
                    Caption = 'Credit Amount';
                    ToolTip = 'Specifies the total of the ledger entries that represent credits.';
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
                    ToolTip = 'Specifies the balance (lcy) for this standard general journal line record.';
                    ApplicationArea = All;
                }
                field(currencyFactor; Rec."Currency Factor")
                {
                    Caption = 'Currency Factor';
                    ToolTip = 'Specifies the currency factor for this standard general journal line record.';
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
                field(salespersPurchCode; Rec."Salespers./Purch. Code")
                {
                    Caption = 'Salespers./Purch. Code';
                    ToolTip = 'Specifies the salesperson or purchaser who is linked to the journal line.';
                    ApplicationArea = All;
                }
                field(sourceCode; Rec."Source Code")
                {
                    Caption = 'Source Code';
                    ToolTip = 'Specifies the source code for this standard general journal line record.';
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
                    ToolTip = 'Specifies the amount of VAT that is included in the total amount.';
                    ApplicationArea = All;
                }
                field(paymentTermsCode; Rec."Payment Terms Code")
                {
                    Caption = 'Payment Terms Code';
                    ToolTip = 'Specifies a formula that calculates the payment due date, payment discount date, and payment discount amount.';
                    ApplicationArea = All;
                }
                field(paymentDiscountPct; Rec."Payment Discount %")
                {
                    Caption = 'Payment Discount %';
                    ToolTip = 'Specifies the payment discount percent granted if payment is made on or before the date in the Pmt. Discount Date field.';
                    ApplicationArea = All;
                }
                field(businessUnitCode; Rec."Business Unit Code")
                {
                    Caption = 'Business Unit Code';
                    ToolTip = 'Specifies the code of the business unit that the entry derives from in a consolidated company.';
                    ApplicationArea = All;
                }
                field(reasonCode; Rec."Reason Code")
                {
                    Caption = 'Reason Code';
                    ToolTip = 'Specifies the reason code, a supplementary source code that enables you to trace the entry.';
                    ApplicationArea = All;
                }
                field(genPostingType; Rec."Gen. Posting Type")
                {
                    Caption = 'Gen. Posting Type';
                    ToolTip = 'Specifies the type of transaction.';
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
                    ToolTip = 'Specifies the vat calculation type for this standard general journal line record.';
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
                    ToolTip = 'Specifies the bal. vat calculation type for this standard general journal line record.';
                    ApplicationArea = All;
                }
                field(balVatPct; Rec."Bal. VAT %")
                {
                    Caption = 'Bal. VAT %';
                    ToolTip = 'Specifies the bal. vat % for this standard general journal line record.';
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
                    ToolTip = 'Specifies the vat base amount for this standard general journal line record.';
                    ApplicationArea = All;
                }
                field(balVatBaseAmount; Rec."Bal. VAT Base Amount")
                {
                    Caption = 'Bal. VAT Base Amount';
                    ToolTip = 'Specifies the bal. vat base amount for this standard general journal line record.';
                    ApplicationArea = All;
                }
                field(correction; Rec.Correction)
                {
                    Caption = 'Correction';
                    ToolTip = 'Specifies the entry as a corrective entry. You can use the field if you need to post a corrective entry to an account.';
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
                    ToolTip = 'Specifies the posting no. series for this standard general journal line record.';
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
                    ToolTip = 'Specifies the bal. tax area code for this standard general journal line record.';
                    ApplicationArea = All;
                }
                field(balTaxLiable; Rec."Bal. Tax Liable")
                {
                    Caption = 'Bal. Tax Liable';
                    ToolTip = 'Specifies the bal. tax liable for this standard general journal line record.';
                    ApplicationArea = All;
                }
                field(balTaxGroupCode; Rec."Bal. Tax Group Code")
                {
                    Caption = 'Bal. Tax Group Code';
                    ToolTip = 'Specifies the bal. tax group code for this standard general journal line record.';
                    ApplicationArea = All;
                }
                field(balUseTax; Rec."Bal. Use Tax")
                {
                    Caption = 'Bal. Use Tax';
                    ToolTip = 'Specifies the bal. use tax for this standard general journal line record.';
                    ApplicationArea = All;
                }
                field(vatBusPostingGroup; Rec."VAT Bus. Posting Group")
                {
                    Caption = 'VAT Bus. Posting Group';
                    ToolTip = 'Specifies the VAT specification of the involved customer or vendor to link transactions made for this record with the appropriate general ledger account according to the VAT posting setup.';
                    ApplicationArea = All;
                }
                field(vatProdPostingGroup; Rec."VAT Prod. Posting Group")
                {
                    Caption = 'VAT Prod. Posting Group';
                    ToolTip = 'Specifies the VAT specification of the involved item or resource to link transactions made for this record with the appropriate general ledger account according to the VAT posting setup.';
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
                    ToolTip = 'Specifies the ic partner code for this standard general journal line record.';
                    ApplicationArea = All;
                }
                field(sellToBuyFromNo; Rec."Sell-to/Buy-from No.")
                {
                    Caption = 'Sell-to/Buy-from No.';
                    ToolTip = 'Specifies the sell-to/buy-from no. for this standard general journal line record.';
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
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
                    ToolTip = 'Specifies the dimension set id for this standard general journal line record.';
                    ApplicationArea = All;
                }
                field(campaignNo; Rec."Campaign No.")
                {
                    Caption = 'Campaign No.';
                    ToolTip = 'Specifies the number of the campaign the journal line is linked to.';
                    ApplicationArea = All;
                }
                field(indexEntry; Rec."Index Entry")
                {
                    Caption = 'Index Entry';
                    ToolTip = 'Specifies the index entry for this standard general journal line record.';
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
