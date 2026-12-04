namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.FixedAssets.Journal;

page 91146 "ocpfFaReclassJournalLines"
{
    PageType = API;
    Caption = 'Fixed Asset Reclassification Journal Lines — transfers of acquisition cost, depreciation and other amounts from one fixed asset to another (or splitting an asset), waiting to be turned into FA or general journal lines.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfFaReclassJournalLine';
    EntitySetName = 'ocpfFaReclassJournalLines';
    SourceTable = "FA Reclass. Journal Line";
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
                    ToolTip = 'Specifies the journal template name for this fixed asset reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                    ToolTip = 'Specifies the journal batch name for this fixed asset reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this fixed asset reclassification journal line record.';
                    ApplicationArea = All;
                }
                field(faNo; Rec."FA No.")
                {
                    Caption = 'FA No.';
                    ToolTip = 'Specifies the number of the related fixed asset. ';
                    ApplicationArea = All;
                }
                field(newFaNo; Rec."New FA No.")
                {
                    Caption = 'New FA No.';
                    ToolTip = 'Specifies the number of the fixed asset you want to reclassify to.';
                    ApplicationArea = All;
                }
                field(faPostingDate; Rec."FA Posting Date")
                {
                    Caption = 'FA Posting Date';
                    ToolTip = 'Specifies the posting date of the related fixed asset transaction, such as a depreciation.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the same date as the FA Posting Date field when the line is posted.';
                    ApplicationArea = All;
                }
                field(depreciationBookCode; Rec."Depreciation Book Code")
                {
                    Caption = 'Depreciation Book Code';
                    ToolTip = 'Specifies the code for the depreciation book to which the line will be posted if you have selected Fixed Asset in the Type field for this line.';
                    ApplicationArea = All;
                }
                field(reclassifyAcqCostAmount; Rec."Reclassify Acq. Cost Amount")
                {
                    Caption = 'Reclassify Acq. Cost Amount';
                    ToolTip = 'Specifies the acquisition amount you want to reclassify.';
                    ApplicationArea = All;
                }
                field(reclassifyAcqCostPct; Rec."Reclassify Acq. Cost %")
                {
                    Caption = 'Reclassify Acq. Cost %';
                    ToolTip = 'Specifies the percentage of the acquisition cost you want to reclassify.';
                    ApplicationArea = All;
                }
                field(reclassifyAcquisitionCost; Rec."Reclassify Acquisition Cost")
                {
                    Caption = 'Reclassify Acquisition Cost';
                    ToolTip = 'Specifies the reclassification of the acquisition cost for the fixed asset entered in the FA No. field, to the fixed asset entered in the New FA No. field.';
                    ApplicationArea = All;
                }
                field(reclassifyDepreciation; Rec."Reclassify Depreciation")
                {
                    Caption = 'Reclassify Depreciation';
                    ToolTip = 'Specifies the reclassification of the accumulated depreciation for the fixed asset entered in the FA No. field, to the fixed asset entered in the New FA No. field.';
                    ApplicationArea = All;
                }
                field(reclassifyWriteDown; Rec."Reclassify Write-Down")
                {
                    Caption = 'Reclassify Write-Down';
                    ToolTip = 'Specifies the reclassification of all write-down entries for the fixed asset entered in the FA No. field to the fixed asset you have entered in the New FA No. field.';
                    ApplicationArea = All;
                }
                field(reclassifyAppreciation; Rec."Reclassify Appreciation")
                {
                    Caption = 'Reclassify Appreciation';
                    ToolTip = 'Specifies the reclassification of all appreciation entries for the fixed asset entered in the FA No. field to the fixed asset entered in the New FA No. field.';
                    ApplicationArea = All;
                }
                field(reclassifyCustom1; Rec."Reclassify Custom 1")
                {
                    Caption = 'Reclassify Custom 1';
                    ToolTip = 'Specifies the reclassification of all custom 1 entries for the fixed asset entered in the FA No. field to the fixed asset entered in the New FA No. field.';
                    ApplicationArea = All;
                }
                field(reclassifyCustom2; Rec."Reclassify Custom 2")
                {
                    Caption = 'Reclassify Custom 2';
                    ToolTip = 'Specifies the reclassification of all custom 2 entries for the fixed asset entered in the FA No. field to the fixed asset entered in the New FA No. field.';
                    ApplicationArea = All;
                }
                field(reclassifySalvageValue; Rec."Reclassify Salvage Value")
                {
                    Caption = 'Reclassify Salvage Value';
                    ToolTip = 'Specifies the salvage value for the fixed asset to be reclassified to the fixed asset entered in the New FA No. field.';
                    ApplicationArea = All;
                }
                field(insertBalAccount; Rec."Insert Bal. Account")
                {
                    Caption = 'Insert Bal. Account';
                    ToolTip = 'Specifies whether to create one or more balancing entry lines in the FA general ledger journal or FA Journal.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the asset entered in the FA No field. field.';
                    ApplicationArea = All;
                }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ToolTip = 'Specifies a value depending on how you have set up the number series that is assigned to the current journal batch.';
                    ApplicationArea = All;
                }
                field(calcDb1DeprAmount; Rec."Calc. DB1 Depr. Amount")
                {
                    Caption = 'Calc. DB1 Depr. Amount';
                    ToolTip = 'Specifies that the Reclassify function fills in the Temp. Ending Date and Temp. Fixed Depr. Amount fields on the FA depreciation book.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
