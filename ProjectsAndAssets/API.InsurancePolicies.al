namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.FixedAssets.Insurance;

page 91147 "ocpfInsurancePolicies"
{
    PageType = API;
    Caption = 'Insurance — insurance policies on fixed assets: insurer, policy number, coverage dates, annual premium and policy coverage.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_projectsAndAssets';
    APIVersion = 'v3.1';
    EntityName = 'ocpfInsurancePolicy';
    EntitySetName = 'ocpfInsurancePolicies';
    SourceTable = "Insurance";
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
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(effectiveDate; Rec."Effective Date")
                {
                    Caption = 'Effective Date';
                    ToolTip = 'Specifies the date from which the insurance policy is valid.';
                    ApplicationArea = All;
                }
                field(expirationDate; Rec."Expiration Date")
                {
                    Caption = 'Expiration Date';
                    ToolTip = 'Specifies the date to which the insurance policy is valid.';
                    ApplicationArea = All;
                }
                field(policyNo; Rec."Policy No.")
                {
                    Caption = 'Policy No.';
                    ToolTip = 'Specifies the insurance policy number as stated on the actual insurance policy.';
                    ApplicationArea = All;
                }
                field(annualPremium; Rec."Annual Premium")
                {
                    Caption = 'Annual Premium';
                    ToolTip = 'Specifies the amount of the annual insurance premium.';
                    ApplicationArea = All;
                }
                field(policyCoverage; Rec."Policy Coverage")
                {
                    Caption = 'Policy Coverage';
                    ToolTip = 'Specifies the amount of coverage provided by this insurance policy.';
                    ApplicationArea = All;
                }
                field(totalValueInsured; Rec."Total Value Insured")
                {
                    Caption = 'Total Value Insured';
                    ToolTip = 'Specifies the total value of fixed assets linked to this insurance policy. This is the value of fixed assets for which insurance is required.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies the comment for this insurance policy record.';
                    ApplicationArea = All;
                }
                field(insuranceType; Rec."Insurance Type")
                {
                    Caption = 'Insurance Type';
                    ToolTip = 'Specifies the type of insurance (for example, theft or fire) that is covered by this insurance policy.';
                    ApplicationArea = All;
                }
                field(lastDateModified; Rec."Last Date Modified")
                {
                    Caption = 'Last Date Modified';
                    ToolTip = 'Specifies when the insurance card was last modified.';
                    ApplicationArea = All;
                }
                field(insuranceVendorNo; Rec."Insurance Vendor No.")
                {
                    Caption = 'Insurance Vendor No.';
                    ToolTip = 'Specifies the number of the vendor from whom you purchased this insurance policy.';
                    ApplicationArea = All;
                }
                field(faClassCode; Rec."FA Class Code")
                {
                    Caption = 'FA Class Code';
                    ToolTip = 'Specifies a fixed asset class code to assign to the insurance policy.';
                    ApplicationArea = All;
                }
                field(faSubclassCode; Rec."FA Subclass Code")
                {
                    Caption = 'FA Subclass Code';
                    ToolTip = 'Specifies a fixed asset subclass code to assign to the insurance policy.';
                    ApplicationArea = All;
                }
                field(faLocationCode; Rec."FA Location Code")
                {
                    Caption = 'FA Location Code';
                    ToolTip = 'Specifies the code of the location of the fixed asset(s) linked to the insurance policy.';
                    ApplicationArea = All;
                }
                field(globalDimension1Code; Rec."Global Dimension 1 Code")
                {
                    Caption = 'Global Dimension 1 Code';
                    ToolTip = 'Specifies the global dimension 1 code for this insurance policy record.';
                    ApplicationArea = All;
                }
                field(globalDimension2Code; Rec."Global Dimension 2 Code")
                {
                    Caption = 'Global Dimension 2 Code';
                    ToolTip = 'Specifies the global dimension 2 code for this insurance policy record.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location code for this insurance policy record.';
                    ApplicationArea = All;
                }
                field(blocked; Rec.Blocked)
                {
                    Caption = 'Blocked';
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example a customer that is declared insolvent or an item that is placed in quarantine.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the insurance policy.';
                    ApplicationArea = All;
                }
                field(searchDescription; Rec."Search Description")
                {
                    Caption = 'Search Description';
                    ToolTip = 'Specifies a search description for the insurance policy.';
                    ApplicationArea = All;
                }
                field(dateFilter; Rec."Date Filter")
                {
                    Caption = 'Date Filter';
                    ToolTip = 'Specifies the date filter for this insurance policy record.';
                    ApplicationArea = All;
                }
                field(noSeries; Rec."No. Series")
                {
                    Caption = 'No. Series';
                    ToolTip = 'Specifies the no. series for this insurance policy record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
