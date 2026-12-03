namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Sales.FinanceCharge;

page 91023 "ocpfReminderFinChargeEntries"
{
    PageType = API;
    Caption = 'Reminder/Finance Charge Entries — the log of issued reminders and finance charge memos per customer ledger entry, with reminder level and interest posted. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_systemAndSetup';
    APIVersion = 'v3.1';
    EntityName = 'ocpfReminderFinChargeEntry';
    EntitySetName = 'ocpfReminderFinChargeEntries';
    SourceTable = "Reminder/Fin. Charge Entry";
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
                field(entryNo; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                    ToolTip = 'Specifies the number of the entry, as assigned from the specified number series when the entry was created.';
                    ApplicationArea = All;
                }
                field(type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies whether the entry comes from a reminder or a finance charge memo.';
                    ApplicationArea = All;
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(reminderLevel; Rec."Reminder Level")
                {
                    Caption = 'Reminder Level';
                    ToolTip = 'Specifies the reminder level if the Type field contains Reminder.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the posting date of the reminder or finance charge memo.';
                    ApplicationArea = All;
                }
                field(documentDate; Rec."Document Date")
                {
                    Caption = 'Document Date';
                    ToolTip = 'Specifies the document date for this reminder/fin. charge entry record.';
                    ApplicationArea = All;
                }
                field(interestPosted; Rec."Interest Posted")
                {
                    Caption = 'Interest Posted';
                    ToolTip = 'Specifies whether or not interest was posted to the customer account and a general ledger account when the reminder or finance charge memo was issued.';
                    ApplicationArea = All;
                }
                field(interestAmount; Rec."Interest Amount")
                {
                    Caption = 'Interest Amount';
                    ToolTip = 'Specifies the interest amount for this reminder/fin. charge entry record.';
                    ApplicationArea = All;
                }
                field(customerEntryNo; Rec."Customer Entry No.")
                {
                    Caption = 'Customer Entry No.';
                    ToolTip = 'Specifies the number of the customer ledger entry on the reminder line or finance charge memo line.';
                    ApplicationArea = All;
                }
                field(documentType; Rec."Document Type")
                {
                    Caption = 'Document Type';
                    ToolTip = 'Specifies the document type of the customer entry on the reminder line or finance charge memo line.';
                    ApplicationArea = All;
                }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ToolTip = 'Specifies the document number of the customer entry on the reminder line or finance charge memo line.';
                    ApplicationArea = All;
                }
                field(remainingAmount; Rec."Remaining Amount")
                {
                    Caption = 'Remaining Amount';
                    ToolTip = 'Specifies the remaining amount of the customer ledger entry this reminder or finance charge memo entry is for.';
                    ApplicationArea = All;
                }
                field(customerNo; Rec."Customer No.")
                {
                    Caption = 'Customer No.';
                    ToolTip = 'Specifies the customer no. for this reminder/fin. charge entry record.';
                    ApplicationArea = All;
                }
                field(userId; Rec."User ID")
                {
                    Caption = 'User ID';
                    ToolTip = 'Specifies the user id for this reminder/fin. charge entry record.';
                    ApplicationArea = All;
                }
                field(dueDate; Rec."Due Date")
                {
                    Caption = 'Due Date';
                    ToolTip = 'Specifies the due date for this reminder/fin. charge entry record.';
                    ApplicationArea = All;
                }
                field(canceled; Rec.Canceled)
                {
                    Caption = 'Canceled';
                    ToolTip = 'Specifies if the issued reminder or finance charge has been canceled.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
