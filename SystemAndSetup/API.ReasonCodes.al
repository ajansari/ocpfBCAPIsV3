namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Foundation.AuditCodes;

page 90927 "ocpfReasonCodes"
{
    PageType = API;
    Caption = 'Reason Codes — user-defined reasons recorded on journal lines, documents and the ledger entries they post.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_systemAndSetup';
    APIVersion = 'v3.1';
    EntityName = 'ocpfReasonCode';
    EntitySetName = 'ocpfReasonCodes';
    SourceTable = "Reason Code";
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
                    ToolTip = 'Specifies a reason code to attach to the entry.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of what the code stands for.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
