namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Foundation.NoSeries;

page 90867 "ocpfNoSeries"
{
    PageType = API;
    Caption = 'Number Series — the number series that number documents, cards and journals, with their default, manual and date-order settings.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_systemAndSetup';
    APIVersion = 'v3.1';
    EntityName = 'ocpfNoSeries';
    EntitySetName = 'ocpfNoSeries';
    SourceTable = "No. Series";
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
                field(code; Rec.Code)
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies a number series code.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the number series.';
                    ApplicationArea = All;
                }
                field(defaultNos; Rec."Default Nos.")
                {
                    Caption = 'Default Nos.';
                    ToolTip = 'Specifies whether this number series will be used to assign numbers automatically.';
                    ApplicationArea = All;
                }
                field(manualNos; Rec."Manual Nos.")
                {
                    Caption = 'Manual Nos.';
                    ToolTip = 'Specifies that you can enter numbers manually instead of using this number series.';
                    ApplicationArea = All;
                }
                field(dateOrder; Rec."Date Order")
                {
                    Caption = 'Date Order';
                    ToolTip = 'Specifies to check that numbers are assigned chronologically.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
