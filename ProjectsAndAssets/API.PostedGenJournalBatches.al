namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Finance.GeneralLedger.Journal;

page 91153 "ocpfPostedGenJournalBatches"
{
    PageType = API;
    Caption = 'Posted General Journal Batches — copies of general journal batches whose lines were kept after posting (Copy to Posted Jnl. Lines). Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPostedGenJournalBatch';
    EntitySetName = 'ocpfPostedGenJournalBatches';
    SourceTable = "Posted Gen. Journal Batch";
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
                field(journalTemplateName; Rec."Journal Template Name")
                {
                    Caption = 'Journal Template Name';
                    ToolTip = 'Specifies the name of the journal template.';
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                    ToolTip = 'Specifies the name of the journal batch.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a brief description of the journal batch.';
                    ApplicationArea = All;
                }
                field(reasonCode; Rec."Reason Code")
                {
                    Caption = 'Reason Code';
                    ToolTip = 'Specifies the reason code, a supplementary source code that enables you to trace the entry.';
                    ApplicationArea = All;
                }
                field(balAccountType; Rec."Bal. Account Type")
                {
                    Caption = 'Bal. Account Type';
                    ToolTip = 'Specifies the type of account that a balancing entry is posted to.';
                    ApplicationArea = All;
                }
                field(balAccountNo; Rec."Bal. Account No.")
                {
                    Caption = 'Bal. Account No.';
                    ToolTip = 'Specifies the number of the general ledger, customer, vendor, or bank account that the balancing entry is posted to.';
                    ApplicationArea = All;
                }
                field(noSeries; Rec."No. Series")
                {
                    Caption = 'No. Series';
                    ToolTip = 'Specifies the number series from which entry or record numbers are assigned to new entries or records.';
                    ApplicationArea = All;
                }
                field(postingNoSeries; Rec."Posting No. Series")
                {
                    Caption = 'Posting No. Series';
                    ToolTip = 'Specifies the number series code used to assign document numbers to ledger entries that are posted from this journal batch.';
                    ApplicationArea = All;
                }
                field(copyVatSetupToJnlLines; Rec."Copy VAT Setup to Jnl. Lines")
                {
                    Caption = 'Copy VAT Setup to Jnl. Lines';
                    ToolTip = 'Specifies the copy vat setup to jnl. lines for this posted general journal batch record.';
                    ApplicationArea = All;
                }
                field(allowVatDifference; Rec."Allow VAT Difference")
                {
                    Caption = 'Allow VAT Difference';
                    ToolTip = 'Specifies the allow vat difference for this posted general journal batch record.';
                    ApplicationArea = All;
                }
                field(allowPaymentExport; Rec."Allow Payment Export")
                {
                    Caption = 'Allow Payment Export';
                    ToolTip = 'Specifies the allow payment export for this posted general journal batch record.';
                    ApplicationArea = All;
                }
                field(bankStatementImportFormat; Rec."Bank Statement Import Format")
                {
                    Caption = 'Bank Statement Import Format';
                    ToolTip = 'Specifies the bank statement import format for this posted general journal batch record.';
                    ApplicationArea = All;
                }
                field(suggestBalancingAmount; Rec."Suggest Balancing Amount")
                {
                    Caption = 'Suggest Balancing Amount';
                    ToolTip = 'Specifies the suggest balancing amount for this posted general journal batch record.';
                    ApplicationArea = All;
                }
                field(copyToPostedJnlLines; Rec."Copy to Posted Jnl. Lines")
                {
                    Caption = 'Copy to Posted Jnl. Lines';
                    ToolTip = 'Specifies the copy to posted jnl. lines for this posted general journal batch record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
