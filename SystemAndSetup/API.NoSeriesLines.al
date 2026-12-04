namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Foundation.NoSeries;

page 90868 "ocpfNoSeriesLines"
{
    PageType = API;
    Caption = 'Number Series Lines — the number ranges of each number series by starting date: starting, ending and last used number, increment and warning number.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_systemAndSetup';
    APIVersion = 'v3.1';
    EntityName = 'ocpfNoSeriesLine';
    EntitySetName = 'ocpfNoSeriesLines';
    SourceTable = "No. Series Line";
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
                field(seriesCode; Rec."Series Code")
                {
                    Caption = 'Series Code';
                    ToolTip = 'Specifies the code for the number series to which this line applies.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this number series line record.';
                    ApplicationArea = All;
                }
                field(startingDate; Rec."Starting Date")
                {
                    Caption = 'Starting Date';
                    ToolTip = 'Specifies the date from which you would like this line to apply.';
                    ApplicationArea = All;
                }
                field(startingNo; Rec."Starting No.")
                {
                    Caption = 'Starting No.';
                    ToolTip = 'Specifies the first number in the series.';
                    ApplicationArea = All;
                }
                field(endingNo; Rec."Ending No.")
                {
                    Caption = 'Ending No.';
                    ToolTip = 'Specifies the last number in the series.';
                    ApplicationArea = All;
                }
                field(warningNo; Rec."Warning No.")
                {
                    Caption = 'Warning No.';
                    ToolTip = 'Specifies when you want to receive a warning that the number series is running out.';
                    ApplicationArea = All;
                }
                field(incrementByNo; Rec."Increment-by No.")
                {
                    Caption = 'Increment-by No.';
                    ToolTip = 'Specifies the size of the interval by which you would like to space the numbers in the number series.';
                    ApplicationArea = All;
                }
                field(implementation; Rec.Implementation)
                {
                    Caption = 'Implementation';
                    ToolTip = 'Specifies the implementation to use for getting numbers. Some may produce gaps in the number series. This is practical for records, such as item cards and warehouse documents that, unlike financial transactions, can be deleted and cause gaps in the number sequence.';
                    ApplicationArea = All;
                }
                field(lastNoUsed; Rec."Last No. Used")
                {
                    Caption = 'Last No. Used';
                    ToolTip = 'Specifies the last number that was used from the number series.';
                    ApplicationArea = All;
                }
                field(open; Rec.Open)
                {
                    Caption = 'Open';
                    ToolTip = 'Specifies whether the number series line is open. It is open until the last number in the series has been used.';
                    ApplicationArea = All;
                }
                field(lastDateUsed; Rec."Last Date Used")
                {
                    Caption = 'Last Date Used';
                    ToolTip = 'Specifies the date when a number was most recently assigned from the number series.';
                    ApplicationArea = All;
                }
                field(sequenceName; Rec."Sequence Name")
                {
                    Caption = 'Sequence Name';
                    ToolTip = 'Specifies the sequence name for this number series line record.';
                    ApplicationArea = All;
                }
                field(startingSequenceNo; Rec."Starting Sequence No.")
                {
                    Caption = 'Starting Sequence No.';
                    ToolTip = 'Specifies the starting sequence no. for this number series line record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
