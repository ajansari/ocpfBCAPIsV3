namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.CRM.Setup;

page 91008 "ocpfMarketingSetup"
{
    PageType = API;
    Caption = 'Marketing Setup — company-wide settings for contacts and relationship management: contact, campaign, segment, task and opportunity number series, business relation codes, inherited and default values for new contacts, attachment storage, and duplicate search. Always returns a single record.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfMarketingSetup';
    EntitySetName = 'ocpfMarketingSetup';
    SourceTable = "Marketing Setup";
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
                    ToolTip = 'Specifies the primary key for this marketing setup record.';
                    ApplicationArea = All;
                }
                field(contactNos; Rec."Contact Nos.")
                {
                    Caption = 'Contact Nos.';
                    ToolTip = 'Specifies the code for the number series to use when assigning numbers to contacts.';
                    ApplicationArea = All;
                }
                field(campaignNos; Rec."Campaign Nos.")
                {
                    Caption = 'Campaign Nos.';
                    ToolTip = 'Specifies the code for the number series to use when assigning numbers to campaigns.';
                    ApplicationArea = All;
                }
                field(segmentNos; Rec."Segment Nos.")
                {
                    Caption = 'Segment Nos.';
                    ToolTip = 'Specifies the code for the number series to use when assigning numbers to segments.';
                    ApplicationArea = All;
                }
                field(toDoNos; Rec."To-do Nos.")
                {
                    Caption = 'Task Nos.';
                    ToolTip = 'Specifies the code for the number series to use when assigning numbers to tasks.';
                    ApplicationArea = All;
                }
                field(opportunityNos; Rec."Opportunity Nos.")
                {
                    Caption = 'Opportunity Nos.';
                    ToolTip = 'Specifies the code for the number series to use when assigning numbers to opportunities.';
                    ApplicationArea = All;
                }
                field(busRelCodeForCustomers; Rec."Bus. Rel. Code for Customers")
                {
                    Caption = 'Bus. Rel. Code for Customers';
                    ToolTip = 'Specifies the business relation code that identifies that a contact is also a customer.';
                    ApplicationArea = All;
                }
                field(busRelCodeForVendors; Rec."Bus. Rel. Code for Vendors")
                {
                    Caption = 'Bus. Rel. Code for Vendors';
                    ToolTip = 'Specifies the business relation code that identifies that a contact is also a vendor.';
                    ApplicationArea = All;
                }
                field(busRelCodeForBankAccs; Rec."Bus. Rel. Code for Bank Accs.")
                {
                    Caption = 'Bus. Rel. Code for Bank Accs.';
                    ToolTip = 'Specifies the business relation code that identifies that a contact is also a bank account.';
                    ApplicationArea = All;
                }
                field(busRelCodeForEmployees; Rec."Bus. Rel. Code for Employees")
                {
                    Caption = 'Bus. Rel. Code for Employees';
                    ToolTip = 'Specifies the business relation code that identifies that a contact is also an employee.';
                    ApplicationArea = All;
                }
                field(inheritSalespersonCode; Rec."Inherit Salesperson Code")
                {
                    Caption = 'Inherit Salesperson Code';
                    ToolTip = 'Specifies that you want to copy the salesperson code from the contact card of a company to the contact card for the individual contact person or people working for that company.';
                    ApplicationArea = All;
                }
                field(inheritTerritoryCode; Rec."Inherit Territory Code")
                {
                    Caption = 'Inherit Territory Code';
                    ToolTip = 'Specifies that you want to copy the territory code from the contact card of a company to the contact card for the individual contact person or people working for that company.';
                    ApplicationArea = All;
                }
                field(inheritCountryRegionCode; Rec."Inherit Country/Region Code")
                {
                    Caption = 'Inherit Country/Region Code';
                    ToolTip = 'Specifies that you want to copy the country/region code from the contact card of a company to the contact card for the individual contact person or people working for that company.';
                    ApplicationArea = All;
                }
                field(inheritLanguageCode; Rec."Inherit Language Code")
                {
                    Caption = 'Inherit Language Code';
                    ToolTip = 'Specifies that you want to copy the language code from the contact card of a company to the contact card for the individual contact person or people working for that company.';
                    ApplicationArea = All;
                }
                field(inheritAddressDetails; Rec."Inherit Address Details")
                {
                    Caption = 'Inherit Address Details';
                    ToolTip = 'Specifies that you want to copy the address details from the contact card of a company to the contact card for the individual contact person or people working for that company.';
                    ApplicationArea = All;
                }
                field(inheritCommunicationDetails; Rec."Inherit Communication Details")
                {
                    Caption = 'Inherit Communication Details';
                    ToolTip = 'Specifies that you want to copy the communication details, such as telex and fax numbers, from the contact card of a company to the contact card for the individual contact person or people working for that company.';
                    ApplicationArea = All;
                }
                field(defaultSalespersonCode; Rec."Default Salesperson Code")
                {
                    Caption = 'Default Salesperson Code';
                    ToolTip = 'Specifies the salesperson code to assign automatically to contacts when they are created.';
                    ApplicationArea = All;
                }
                field(defaultTerritoryCode; Rec."Default Territory Code")
                {
                    Caption = 'Default Territory Code';
                    ToolTip = 'Specifies the territory code to automatically assign to contacts when they are created.';
                    ApplicationArea = All;
                }
                field(defaultCountryRegionCode; Rec."Default Country/Region Code")
                {
                    Caption = 'Default Country/Region Code';
                    ToolTip = 'Specifies the country/region code to assign automatically to contacts when they are created.';
                    ApplicationArea = All;
                }
                field(defaultLanguageCode; Rec."Default Language Code")
                {
                    Caption = 'Default Language Code';
                    ToolTip = 'Specifies the language code to assign automatically to contacts when they are created.';
                    ApplicationArea = All;
                }
                field(defaultFormatRegion; Rec."Default Format Region")
                {
                    Caption = 'Default Format Region';
                    ToolTip = 'Specifies the region format to assign automatically to contacts when they are created.';
                    ApplicationArea = All;
                }
                field(defaultSalesCycleCode; Rec."Default Sales Cycle Code")
                {
                    Caption = 'Default Sales Cycle Code';
                    ToolTip = 'Specifies the sales cycle code to automatically assign to opportunities when they are created.';
                    ApplicationArea = All;
                }
                field(attachmentStorageType; Rec."Attachment Storage Type")
                {
                    Caption = 'Attachment Storage Type';
                    ToolTip = 'Specifies how you want to store attachments. The following options exist:';
                    ApplicationArea = All;
                }
                field(attachmentStorageLocation; Rec."Attachment Storage Location")
                {
                    Caption = 'Attachment Storage Location';
                    ToolTip = 'Specifies the drive and path to the location where you want attachments stored if you selected Disk File in the Attachment Storage Type field.';
                    ApplicationArea = All;
                }
                field(autosearchForDuplicates; Rec."Autosearch for Duplicates")
                {
                    Caption = 'Autosearch for Duplicates';
                    ToolTip = 'Specifies that you want to search automatically for duplicates each time a contact is created or modified.';
                    ApplicationArea = All;
                }
                field(searchHitPct; Rec."Search Hit %")
                {
                    Caption = 'Search Hit %';
                    ToolTip = 'Specifies the level of precision to apply when searching for duplicates.';
                    ApplicationArea = All;
                }
                field(maintainDuplSearchStrings; Rec."Maintain Dupl. Search Strings")
                {
                    Caption = 'Maintain Dupl. Search Strings';
                    ToolTip = 'Specifies the automatic update of search strings used to search for duplicates. You can set up search strings in the Duplicate Search String Setup table.';
                    ApplicationArea = All;
                }
                field(mergefieldLanguageId; Rec."Mergefield Language ID")
                {
                    Caption = 'Mergefield Language ID';
                    ToolTip = 'Specifies the language ID of the Windows language to use for naming the merge fields shown when editing an attachment in Microsoft Word.';
                    ApplicationArea = All;
                }
                field(defCompanySalutationCode; Rec."Def. Company Salutation Code")
                {
                    Caption = 'Def. Company Salutation Code';
                    ToolTip = 'Specifies the salutation code to assign automatically to contact companies when they are created.';
                    ApplicationArea = All;
                }
                field(defaultPersonSalutationCode; Rec."Default Person Salutation Code")
                {
                    Caption = 'Default Person Salutation Code';
                    ToolTip = 'Specifies the salutation code to assign automatically to contact persons when they are created.';
                    ApplicationArea = All;
                }
                field(defaultCorrespondenceType; Rec."Default Correspondence Type")
                {
                    Caption = 'Default Correspondence Type';
                    ToolTip = 'Specifies the preferred type of correspondence for the interaction. NOTE: If you use the Web client, you must not select the Hard Copy option because printing is not possible from the web client.';
                    ApplicationArea = All;
                }
                field(defaultToDoDateCalculation; Rec."Default To-do Date Calculation")
                {
                    Caption = 'Default Task Date Calculation';
                    ToolTip = 'Specifies the task date calculation formula to use to calculate the ending date for tasks in Business Central if you haven''t entered any due date in the Outlook task. If you leave the field blank, today''s date is applied.';
                    ApplicationArea = All;
                }
                field(webhookRunNotificationAs; Rec."WebHook Run Notification As")
                {
                    Caption = 'WebHook Run Notification As';
                    ToolTip = 'Specifies the webhook run notification as for this marketing setup record.';
                    ApplicationArea = All;
                }
                field(custTemplateCompanyCode; Rec."Cust. Template Company Code")
                {
                    Caption = 'Cust. Template Company Code';
                    ToolTip = 'Specifies the cust. template company code for this marketing setup record.';
                    ApplicationArea = All;
                }
                field(custTemplatePersonCode; Rec."Cust. Template Person Code")
                {
                    Caption = 'Cust. Template Person Code';
                    ToolTip = 'Specifies the cust. template person code for this marketing setup record.';
                    ApplicationArea = All;
                }
                field(inheritFormatRegion; Rec."Inherit Format Region")
                {
                    Caption = 'Inherit Format Region';
                    ToolTip = 'Specifies the inherit format region for this marketing setup record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
