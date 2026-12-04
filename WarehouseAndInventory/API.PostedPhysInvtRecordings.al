namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Counting.History;

page 91119 "ocpfPostedPhysInvtRecordings"
{
    PageType = API;
    Caption = 'Posted Physical Inventory Recordings — the recordings of posted physical inventory orders. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPostedPhysInvtRecording';
    EntitySetName = 'ocpfPostedPhysInvtRecordings';
    SourceTable = "Pstd. Phys. Invt. Record Hdr";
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
                field(orderNo; Rec."Order No.")
                {
                    Caption = 'Order No.';
                    ToolTip = 'Specifies the Order No. of the table physical inventory recording header.';
                    ApplicationArea = All;
                }
                field(recordingNo; Rec."Recording No.")
                {
                    Caption = 'Recording No.';
                    ToolTip = 'Specifies the Recording No. of the table physical inventory recording header.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the Description of the table physical inventory recording header.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies if the recording is Open or Finished';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies the comment for this posted physical inventory recording record.';
                    ApplicationArea = All;
                }
                field(personResponsible; Rec."Person Responsible")
                {
                    Caption = 'Person Responsible';
                    ToolTip = 'Specifies the Person Responsible of the table physical inventory recording header.';
                    ApplicationArea = All;
                }
                field(allowRecordingWithoutOrder; Rec."Allow Recording Without Order")
                {
                    Caption = 'Allow Recording Without Order';
                    ToolTip = 'Specifies that recording lines were automatically created for items that did not exist on the physical inventory order. This can only happen if none of the values in these four fields exist for an item on the order: Item No., Variant Code, Location Code, and Bin Code.';
                    ApplicationArea = All;
                }
                field(dateRecorded; Rec."Date Recorded")
                {
                    Caption = 'Date Recorded';
                    ToolTip = 'Specifies the Date Recorded of the table physical inventory recording header.';
                    ApplicationArea = All;
                }
                field(timeRecorded; Rec."Time Recorded")
                {
                    Caption = 'Time Recorded';
                    ToolTip = 'Specifies the Time Recorded of the table physical inventory recording header.';
                    ApplicationArea = All;
                }
                field(personRecorded; Rec."Person Recorded")
                {
                    Caption = 'Person Recorded';
                    ToolTip = 'Specifies the Person Recorded of the table physical inventory recording header.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location where the recording was performed.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the bin code for this posted physical inventory recording record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
