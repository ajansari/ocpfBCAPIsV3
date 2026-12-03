namespace OnlyCopilotFans.OCPFAPIsv3;

using System.Security.User;

page 91074 "ocpfUserSetup"
{
    PageType = API;
    Caption = 'User Setup — per-user settings: allowed posting date range, salesperson/purchaser, approver and approval limits, time sheet admin, and responsibility center filters. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_systemAndSetup';
    APIVersion = 'v3.1';
    EntityName = 'ocpfUserSetup';
    EntitySetName = 'ocpfUserSetup';
    SourceTable = "User Setup";
    ODataKeyFields = SystemId;
    Editable = false;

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
                field(userId; Rec."User ID")
                {
                    Caption = 'User ID';
                    ToolTip = 'Specifies the ID of the user who posted the entry, to be used, for example, in the change log.';
                    ApplicationArea = All;
                }
                field(allowPostingFrom; Rec."Allow Posting From")
                {
                    Caption = 'Allow Posting From';
                    ToolTip = 'Specifies the earliest date on which the user is allowed to post to the company.';
                    ApplicationArea = All;
                }
                field(allowPostingTo; Rec."Allow Posting To")
                {
                    Caption = 'Allow Posting To';
                    ToolTip = 'Specifies the last date on which the user is allowed to post to the company.';
                    ApplicationArea = All;
                }
                field(registerTime; Rec."Register Time")
                {
                    Caption = 'Register Time';
                    ToolTip = 'Specifies whether to register the user''s time usage defined as the time spent from when the user logs in to when the user logs out. Unexpected interruptions, such as idle session timeout, terminal server idle session timeout, or a client crash are not recorded.';
                    ApplicationArea = All;
                }
                field(allowDeferralPostingFrom; Rec."Allow Deferral Posting From")
                {
                    Caption = 'Allow Deferral Posting From';
                    ToolTip = 'Specifies the earliest date on which the user is allowed to post deferrals to the company.';
                    ApplicationArea = All;
                }
                field(allowDeferralPostingTo; Rec."Allow Deferral Posting To")
                {
                    Caption = 'Allow Deferral Posting To';
                    ToolTip = 'Specifies the last date on which the user is allowed to post deferrals to the company.';
                    ApplicationArea = All;
                }
                field(salespersPurchCode; Rec."Salespers./Purch. Code")
                {
                    Caption = 'Salespers./Purch. Code';
                    ToolTip = 'Specifies the salesperson or purchaser code that relates to the User ID field.';
                    ApplicationArea = All;
                }
                field(approverId; Rec."Approver ID")
                {
                    Caption = 'Approver ID';
                    ToolTip = 'Specifies the user ID of the person who must approve records that are made by the user in the User ID field before the record can be released.';
                    ApplicationArea = All;
                }
                field(salesAmountApprovalLimit; Rec."Sales Amount Approval Limit")
                {
                    Caption = 'Sales Amount Approval Limit';
                    ToolTip = 'Specifies the maximum amount in LCY that this user is allowed to approve for this record.';
                    ApplicationArea = All;
                }
                field(purchaseAmountApprovalLimit; Rec."Purchase Amount Approval Limit")
                {
                    Caption = 'Purchase Amount Approval Limit';
                    ToolTip = 'Specifies the maximum amount in LCY that this user is allowed to approve for this record.';
                    ApplicationArea = All;
                }
                field(unlimitedSalesApproval; Rec."Unlimited Sales Approval")
                {
                    Caption = 'Unlimited Sales Approval';
                    ToolTip = 'Specifies that the user on this line is allowed to approve sales records with no maximum amount. If you select this check box, then you cannot fill the Sales Amount Approval Limit field.';
                    ApplicationArea = All;
                }
                field(unlimitedPurchaseApproval; Rec."Unlimited Purchase Approval")
                {
                    Caption = 'Unlimited Purchase Approval';
                    ToolTip = 'Specifies that the user on this line is allowed to approve purchase records with no maximum amount. If you select this check box, then you cannot fill the Purchase Amount Approval Limit field.';
                    ApplicationArea = All;
                }
                field(substitute; Rec.Substitute)
                {
                    Caption = 'Substitute';
                    ToolTip = 'Specifies the User ID of the user who acts as a substitute for the original approver.';
                    ApplicationArea = All;
                }
                field(eMail; Rec."E-Mail")
                {
                    Caption = 'E-Mail';
                    ToolTip = 'Specifies the email address of the user in the User ID field.';
                    ApplicationArea = All;
                }
                field(phoneNo; Rec."Phone No.")
                {
                    Caption = 'Phone No.';
                    ToolTip = 'Specifies the user''s phone number.';
                    ApplicationArea = All;
                }
                field(requestAmountApprovalLimit; Rec."Request Amount Approval Limit")
                {
                    Caption = 'Request Amount Approval Limit';
                    ToolTip = 'Specifies the maximum amount in LCY that this user is allowed to approve for this record.';
                    ApplicationArea = All;
                }
                field(unlimitedRequestApproval; Rec."Unlimited Request Approval")
                {
                    Caption = 'Unlimited Request Approval';
                    ToolTip = 'Specifies that the user on this line can approve all purchase quotes regardless of their amount. If you select this check box, then you cannot fill the Request Amount Approval Limit field.';
                    ApplicationArea = All;
                }
                field(approvalAdministrator; Rec."Approval Administrator")
                {
                    Caption = 'Approval Administrator';
                    ToolTip = 'Specifies the user who has rights to unblock approval workflows, for example, by delegating approval requests to new substitute approvers and deleting overdue approval requests.';
                    ApplicationArea = All;
                }
                field(allowVatDateFrom; Rec."Allow VAT Date From")
                {
                    Caption = 'Allow VAT Date From';
                    ToolTip = 'Specifies the earliest date on which the user is allowed to post VAT to the company books is allowed.';
                    ApplicationArea = All;
                }
                field(allowVatDateTo; Rec."Allow VAT Date To")
                {
                    Caption = 'Allow VAT Date To';
                    ToolTip = 'Specifies the last date on which the user is allowed to post VAT to the company books is allowed.';
                    ApplicationArea = All;
                }
                field(licenseType; Rec."License Type")
                {
                    Caption = 'License Type';
                    ToolTip = 'Specifies the user''s License Type.';
                    ApplicationArea = All;
                }
                field(salesInvoicePostingPolicy; Rec."Sales Invoice Posting Policy")
                {
                    Caption = 'Sales Invoice Posting Policy';
                    ToolTip = 'Specify if you want user who posts warehouse shipment, sales shipments, or inventory pick to be able to post invoice/credit-memo as well.';
                    ApplicationArea = All;
                }
                field(purchInvoicePostingPolicy; Rec."Purch. Invoice Posting Policy")
                {
                    Caption = 'Purch. Invoice Posting Policy';
                    ToolTip = 'Specify if you want user who posts purchase receipt or inventory put-away to be able to post invoice/credit-memo as well.';
                    ApplicationArea = All;
                }
                field(timeSheetAdmin; Rec."Time Sheet Admin.")
                {
                    Caption = 'Time Sheet Admin.';
                    ToolTip = 'Specifies if a user is a time sheet administrator. A time sheet administrator can access any time sheet and then edit, change, or delete it.';
                    ApplicationArea = All;
                }
                field(allowFaPostingFrom; Rec."Allow FA Posting From")
                {
                    Caption = 'Allow FA Posting From';
                    ToolTip = 'Specifies the allow fa posting from for this user setup record.';
                    ApplicationArea = All;
                }
                field(allowFaPostingTo; Rec."Allow FA Posting To")
                {
                    Caption = 'Allow FA Posting To';
                    ToolTip = 'Specifies the allow fa posting to for this user setup record.';
                    ApplicationArea = All;
                }
                field(salesRespCtrFilter; Rec."Sales Resp. Ctr. Filter")
                {
                    Caption = 'Sales Resp. Ctr. Filter';
                    ToolTip = 'Specifies the code for the responsibility center to which you want to assign the user.';
                    ApplicationArea = All;
                }
                field(purchaseRespCtrFilter; Rec."Purchase Resp. Ctr. Filter")
                {
                    Caption = 'Purchase Resp. Ctr. Filter';
                    ToolTip = 'Specifies the code for the responsibility center to which you want to assign the user.';
                    ApplicationArea = All;
                }
                field(serviceRespCtrFilter; Rec."Service Resp. Ctr. Filter")
                {
                    Caption = 'Service Resp. Ctr. Filter';
                    ToolTip = 'Specifies the code for the responsibility center you want to assign to the user. The user will only be able to see service documents for the responsibility center specified in the field. This responsibility center will also be the default responsibility center when the user creates new service documents.';
                    ApplicationArea = All;
                }
                field(serviceInvoicePostingPolicy; Rec."Service Invoice Posting Policy")
                {
                    Caption = 'Service Invoice Posting Policy';
                    ToolTip = 'Specify if you want user who posts warehouse shipment or service shipments to be able to post invoice/credit-memo as well.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
