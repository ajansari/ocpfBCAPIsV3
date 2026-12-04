namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Foundation.Shipping;

page 91098 "ocpfShippingAgents"
{
    PageType = API;
    Caption = 'Shipping Agents — carriers, with their package tracking URL and account number.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfShippingAgent';
    EntitySetName = 'ocpfShippingAgents';
    SourceTable = "Shipping Agent";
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
                    ToolTip = 'Specifies a shipping agent code.';
                    ApplicationArea = All;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                    ToolTip = 'Specifies a description of the shipping agent.';
                    ApplicationArea = All;
                }
                field(internetAddress; Rec."Internet Address")
                {
                    Caption = 'Internet Address';
                    ToolTip = 'Specifies the URL for the shipping agent''s package tracking system. To let users track specific packages, add %1 to the URL. When users track a package, the tracking number will replace %1. Example, http://www.providername.com/track?awb=%1.';
                    ApplicationArea = All;
                }
                field(accountNo; Rec."Account No.")
                {
                    Caption = 'Account No.';
                    ToolTip = 'Specifies the account number that the shipping agent has assigned to your company.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
