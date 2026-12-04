namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Counting.Recording;

page 91112 "ocpfPhysInvtRecordings"
{
    PageType = API;
    Caption = 'Physical Inventory Recordings — the count sheets of a physical inventory order: who counts which part of the order, and when it was recorded.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPhysInvtRecording';
    EntitySetName = 'ocpfPhysInvtRecordings';
    SourceTable = "Phys. Invt. Record Header";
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
                field(orderNo; Rec."Order No.")
                {
                    Caption = 'Order No.';
                    ToolTip = 'Specifies the physical inventory order number that is linked to the physical inventory recording.';
                    ApplicationArea = All;
                }
                field(recordingNo; Rec."Recording No.")
                {
                    Caption = 'Recording No.';
                    ToolTip = 'Specifies a number that is assigned to the physical inventory recording, when you link a physical inventory recording to a physical inventory order.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the inventory recording.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies if the physical inventory recording is open or finished.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies the comment for this physical inventory recording record.';
                    ApplicationArea = All;
                }
                field(personResponsible; Rec."Person Responsible")
                {
                    Caption = 'Person Responsible';
                    ToolTip = 'Specifies the code of the person responsible for performing this physical inventory recording.';
                    ApplicationArea = All;
                }
                field(allowRecordingWithoutOrder; Rec."Allow Recording Without Order")
                {
                    Caption = 'Allow Recording Without Order';
                    ToolTip = 'Specifies that recording lines are automatically created for items that do not exist on the physical inventory order. This can only happen if none of the values in these four fields exist for an item on the order: Item No., Variant Code, Location Code, and Bin Code.';
                    ApplicationArea = All;
                }
                field(dateRecorded; Rec."Date Recorded")
                {
                    Caption = 'Date Recorded';
                    ToolTip = 'Specifies the date when the physical inventory was taken.';
                    ApplicationArea = All;
                }
                field(timeRecorded; Rec."Time Recorded")
                {
                    Caption = 'Time Recorded';
                    ToolTip = 'Specifies the time when the physical inventory was taken.';
                    ApplicationArea = All;
                }
                field(personRecorded; Rec."Person Recorded")
                {
                    Caption = 'Person Recorded';
                    ToolTip = 'Specifies the user ID of the person who performed the physical inventory.';
                    ApplicationArea = All;
                }
                field(recordedByUserId; Rec."Recorded by User ID")
                {
                    Caption = 'Created by User';
                    ToolTip = 'Specifies the created by user for this physical inventory recording record.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location where the items must be counted.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the bin code for this physical inventory recording record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
