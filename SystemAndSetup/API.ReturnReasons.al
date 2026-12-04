namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Foundation.AuditCodes;

page 90928 "ocpfReturnReasons"
{
    PageType = API;
    Caption = 'Return Reasons — why items are returned, with the default location and whether to inventory the returned items at zero value.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_systemAndSetup';
    APIVersion = 'v3.1';
    EntityName = 'ocpfReturnReason';
    EntitySetName = 'ocpfReturnReasons';
    SourceTable = "Return Reason";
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
                    ToolTip = 'Specifies the code of the record.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the return reason.';
                    ApplicationArea = All;
                }
                field(defaultLocationCode; Rec."Default Location Code")
                {
                    Caption = 'Default Location Code';
                    ToolTip = 'Specifies the default location code for this return reason record.';
                    ApplicationArea = All;
                }
                field(inventoryValueZero; Rec."Inventory Value Zero")
                {
                    Caption = 'Inventory Value Zero';
                    ToolTip = 'Specifies the inventory value zero for this return reason record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
