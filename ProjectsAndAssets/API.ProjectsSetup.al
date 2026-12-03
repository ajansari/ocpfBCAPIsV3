namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Projects.Project.Setup;

page 91011 "ocpfProjectsSetup"
{
    PageType = API;
    Caption = 'Projects Setup (BC table Jobs Setup) — company-wide settings for projects: project number series, default WIP method and posting group, usage link and billing defaults, archiving, and default price lists. Always returns a single record.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfProjectsSetup';
    EntitySetName = 'ocpfProjectsSetup';
    SourceTable = "Jobs Setup";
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
                    ToolTip = 'Specifies the primary key for this projects setup record.';
                    ApplicationArea = All;
                }
                field(jobNos; Rec."Job Nos.")
                {
                    Caption = 'Project Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to projects. To see the number series that have been set up in the No. Series table, click the drop-down arrow in the field.';
                    ApplicationArea = All;
                }
                field(applyUsageLinkByDefault; Rec."Apply Usage Link by Default")
                {
                    Caption = 'Apply Usage Link by Default';
                    ToolTip = 'Specifies whether project ledger entries are linked to project planning lines by default. Select this check box if you want to apply this setting to all new projects that you create.';
                    ApplicationArea = All;
                }
                field(defaultWipMethod; Rec."Default WIP Method")
                {
                    Caption = 'Default WIP Method';
                    ToolTip = 'Specifies the default method to be used for calculating work in process (WIP). It is applied whenever you create a new project, but you can modify the value on the project card.';
                    ApplicationArea = All;
                }
                field(defaultJobPostingGroup; Rec."Default Job Posting Group")
                {
                    Caption = 'Default Project Posting Group';
                    ToolTip = 'Specifies the default posting group to be applied when you create a new project. This group is used whenever you create a project, but you can modify the value on the project card.';
                    ApplicationArea = All;
                }
                field(defaultWipPostingMethod; Rec."Default WIP Posting Method")
                {
                    Caption = 'Default WIP Posting Method';
                    ToolTip = 'Specifies how the default WIP method is to be applied when posting Work in Process (WIP) to the general ledger. By default, it is applied per project.';
                    ApplicationArea = All;
                }
                field(allowSchedContractLinesDef; Rec."Allow Sched/Contract Lines Def")
                {
                    Caption = 'Allow Sched/Contract Lines Def';
                    ToolTip = 'Specifies whether project lines can be of type Both Budget and Billable by default. Select this check box if you want to apply this setting to all new projects that you create.';
                    ApplicationArea = All;
                }
                field(documentNoIsJobNo; Rec."Document No. Is Job No.")
                {
                    Caption = 'Document No. Is Project No.';
                    ToolTip = 'Specifies that the project number is also the document number in the ledger entries posted for the project.';
                    ApplicationArea = All;
                }
                field(defaultTaskBillingMethod; Rec."Default Task Billing Method")
                {
                    Caption = 'Default Task Billing Method';
                    ToolTip = 'Specify whether to use the customer specified for the project for all tasks or allow people to specify different customers. One customer lets you invoice only the customer specified for the project. Multiple customers lets you invoice customers specified on each task, which can be different customers.';
                    ApplicationArea = All;
                }
                field(logoPositionOnDocuments; Rec."Logo Position on Documents")
                {
                    Caption = 'Logo Position on Documents';
                    ToolTip = 'Specifies the position of your company logo on business letters and documents.';
                    ApplicationArea = All;
                }
                field(jobWipNos; Rec."Job WIP Nos.")
                {
                    Caption = 'Project WIP Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to project WIP documents. To see the number series that have been set up in the No. Series table, click the drop-down arrow in the field.';
                    ApplicationArea = All;
                }
                field(archiveJobs; Rec."Archive Jobs")
                {
                    Caption = 'Archive Projects';
                    ToolTip = 'Specifies if you want to automatically archive projects when: deleted, status changed, when project or project task quote sent to customer or related sales invoice posted.';
                    ApplicationArea = All;
                }
                field(automaticUpdateJobItemCost; Rec."Automatic Update Job Item Cost")
                {
                    Caption = 'Automatic Update Project Item Cost';
                    ToolTip = 'Specifies in the Projects Setup window that cost changes are automatically adjusted each time the Adjust Cost - Item Entries batch job is run. The adjustment process and its results are the same as when you run the Update Project Item Cost batch job.';
                    ApplicationArea = All;
                }
                field(priceListNos; Rec."Price List Nos.")
                {
                    Caption = 'Price List Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to project price lists.';
                    ApplicationArea = All;
                }
                field(defaultSalesPriceListCode; Rec."Default Sales Price List Code")
                {
                    Caption = 'Default Sales Price List Code';
                    ToolTip = 'Specifies the code of the existing sales price list that stores all new price lines created in the price worksheet page.';
                    ApplicationArea = All;
                }
                field(defaultPurchPriceListCode; Rec."Default Purch Price List Code")
                {
                    Caption = 'Default Purchase Price List Code';
                    ToolTip = 'Specifies the code of the existing purchase price list that stores all new price lines created in the price worksheet page.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
