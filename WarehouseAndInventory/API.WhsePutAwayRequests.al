namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Warehouse.Request;

page 91109 "ocpfWhsePutAwayRequests"
{
    PageType = API;
    Caption = 'Warehouse Put-away Requests — posted receipts and internal put-aways waiting to be put away, as the put-away worksheet''s Get Warehouse Documents sees them. Maintained by BC. Read-only.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfWhsePutAwayRequest';
    EntitySetName = 'ocpfWhsePutAwayRequests';
    SourceTable = "Whse. Put-away Request";
    ODataKeyFields = SystemId;
    Editable = false;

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
                    ToolTip = 'Specifies the type of document that created the warehouse put-away request.';
                    ApplicationArea = All;
                }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ToolTip = 'Specifies the number of the warehouse document that should be put away.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the code of the location in which the request is occurring.';
                    ApplicationArea = All;
                }
                field(zoneCode; Rec."Zone Code")
                {
                    Caption = 'Zone Code';
                    ToolTip = 'Specifies the zone code where the bin on the request is located.';
                    ApplicationArea = All;
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the bin where the items are picked or put away.';
                    ApplicationArea = All;
                }
                field(completelyPutAway; Rec."Completely Put Away")
                {
                    Caption = 'Completely Put Away';
                    ToolTip = 'Specifies that all the items on the warehouse source document have been put away.';
                    ApplicationArea = All;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the status for this warehouse put-away request record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
