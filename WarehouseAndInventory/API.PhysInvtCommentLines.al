namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Counting.Comment;

page 91114 "ocpfPhysInvtCommentLines"
{
    PageType = API;
    Caption = 'Physical Inventory Comment Lines — comments on physical inventory orders and recordings, open and posted.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfPhysInvtCommentLine';
    EntitySetName = 'ocpfPhysInvtCommentLines';
    SourceTable = "Phys. Invt. Comment Line";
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
                field(documentType; Rec."Document Type")
                {
                    Caption = 'Document Type';
                    ToolTip = 'Specifies the document type for this physical inventory comment line record.';
                    ApplicationArea = All;
                }
                field(orderNo; Rec."Order No.")
                {
                    Caption = 'Order No.';
                    ToolTip = 'Specifies the document number of the physical inventory order to which the comment applies.';
                    ApplicationArea = All;
                }
                field(recordingNo; Rec."Recording No.")
                {
                    Caption = 'Recording No.';
                    ToolTip = 'Specifies the document number of the physical inventory recording to which the comment applies.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this physical inventory comment line record.';
                    ApplicationArea = All;
                }
                field(date; Rec.Date)
                {
                    Caption = 'Date';
                    ToolTip = 'Specifies the date when the comment was created.';
                    ApplicationArea = All;
                }
                field(code; Rec.Code)
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies a code for the comment.';
                    ApplicationArea = All;
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                    ToolTip = 'Specifies the comment itself.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
