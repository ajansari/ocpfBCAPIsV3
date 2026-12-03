namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.FixedAssets.Setup;

page 91012 "ocpfFaSetup"
{
    PageType = API;
    Caption = 'Fixed Asset Setup — company-wide settings for fixed assets: default depreciation book, allowed posting dates, and fixed asset and insurance number series. Always returns a single record.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfFaSetup';
    EntitySetName = 'ocpfFaSetup';
    SourceTable = "FA Setup";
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
                    ToolTip = 'Specifies the primary key for this FA setup record.';
                    ApplicationArea = All;
                }
                field(allowPostingToMainAssets; Rec."Allow Posting to Main Assets")
                {
                    Caption = 'Allow Posting to Main Assets';
                    ToolTip = 'Specifies whether you have split your fixed assets into main assets and components, and you want to be able to post directly to main assets.';
                    ApplicationArea = All;
                }
                field(defaultDeprBook; Rec."Default Depr. Book")
                {
                    Caption = 'Default Depr. Book';
                    ToolTip = 'Specifies the default depreciation book on journal lines and purchase lines and when you run batch jobs and reports.';
                    ApplicationArea = All;
                }
                field(allowFaPostingFrom; Rec."Allow FA Posting From")
                {
                    Caption = 'Allow FA Posting From';
                    ToolTip = 'Specifies the earliest date when posting to the fixed assets is allowed.';
                    ApplicationArea = All;
                }
                field(allowFaPostingTo; Rec."Allow FA Posting To")
                {
                    Caption = 'Allow FA Posting To';
                    ToolTip = 'Specifies the latest date when posting to the fixed assets is allowed.';
                    ApplicationArea = All;
                }
                field(insuranceDeprBook; Rec."Insurance Depr. Book")
                {
                    Caption = 'Insurance Depr. Book';
                    ToolTip = 'Specifies a depreciation book code. If you use the insurance facilities, you must enter a code to post insurance coverage ledger entries.';
                    ApplicationArea = All;
                }
                field(automaticInsurancePosting; Rec."Automatic Insurance Posting")
                {
                    Caption = 'Automatic Insurance Posting';
                    ToolTip = 'Specifies you want to post insurance coverage ledger entries when you post acquisition cost entries with the Insurance No. field filled in.';
                    ApplicationArea = All;
                }
                field(fixedAssetNos; Rec."Fixed Asset Nos.")
                {
                    Caption = 'Fixed Asset Nos.';
                    ToolTip = 'Specifies the code for the number series that will be used to assign numbers to fixed assets.';
                    ApplicationArea = All;
                }
                field(insuranceNos; Rec."Insurance Nos.")
                {
                    Caption = 'Insurance Nos.';
                    ToolTip = 'Specifies the number series code that will be used to assign numbers to insurance policies.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
