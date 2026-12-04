namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Foundation.AuditCodes;

page 90869 "ocpfSourceCodes"
{
    PageType = API;
    Caption = 'Source Codes — codes that record where an entry was posted from (which journal, document type or batch job), stored on every ledger entry.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_systemAndSetup';
    APIVersion = 'v3.1';
    EntityName = 'ocpfSourceCode';
    EntitySetName = 'ocpfSourceCodes';
    SourceTable = "Source Code";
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
                    ToolTip = 'Specifies the source code.';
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
