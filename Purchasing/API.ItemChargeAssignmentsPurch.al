namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Purchases.Document;

page 91127 "ocpfItemChargeAssignmentsPurch"
{
    PageType = API;
    Caption = 'Item Charge Assignments (Purchase) — how an item charge on a purchase line is spread over receipt, transfer, return and sales shipment lines, by quantity and amount to assign.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_purchasing';
    APIVersion = 'v3.1';
    EntityName = 'ocpfItemChargeAssignmentPurch';
    EntitySetName = 'ocpfItemChargeAssignmentsPurch';
    SourceTable = "Item Charge Assignment (Purch)";
    ODataKeyFields = SystemId;
    DelayedInsert = true;
    InsertAllowed = false;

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
                    ToolTip = 'Specifies the document type for this item charge assignment record.';
                    ApplicationArea = All;
                }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ToolTip = 'Specifies the document no. for this item charge assignment record.';
                    ApplicationArea = All;
                }
                field(documentLineNo; Rec."Document Line No.")
                {
                    Caption = 'Document Line No.';
                    ToolTip = 'Specifies the document line no. for this item charge assignment record.';
                    ApplicationArea = All;
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the line no. for this item charge assignment record.';
                    ApplicationArea = All;
                }
                field(itemChargeNo; Rec."Item Charge No.")
                {
                    Caption = 'Item Charge No.';
                    ToolTip = 'Specifies the item charge no. for this item charge assignment record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the item number on the document line that this item charge is assigned to.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the item on the document line that this item charge is assigned to.';
                    ApplicationArea = All;
                }
                field(qtyToAssign; Rec."Qty. to Assign")
                {
                    Caption = 'Qty. to Assign';
                    ToolTip = 'Specifies how many units of the item charge will be assigned to the document line. If the document has more than one line of type Item, then this quantity reflects the distribution that you selected when you chose the Suggest Item Charge Assignment action.';
                    ApplicationArea = All;
                }
                field(qtyAssigned; Rec."Qty. Assigned")
                {
                    Caption = 'Qty. Assigned';
                    ToolTip = 'Specifies the number of units of the item charge will be assigned to the document line.';
                    ApplicationArea = All;
                }
                field(unitCost; Rec."Unit Cost")
                {
                    Caption = 'Unit Cost';
                    ToolTip = 'Specifies the unit cost for this item charge assignment record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(amountToAssign; Rec."Amount to Assign")
                {
                    Caption = 'Amount to Assign';
                    ToolTip = 'Specifies the value of the item charge that is going to be assigned to the document line.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(appliesToDocType; Rec."Applies-to Doc. Type")
                {
                    Caption = 'Applies-to Doc. Type';
                    ToolTip = 'Specifies the type of the document that this document or journal line will be applied to when you post, for example to register payment.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(appliesToDocNo; Rec."Applies-to Doc. No.")
                {
                    Caption = 'Applies-to Doc. No.';
                    ToolTip = 'Specifies the number of the document that this document or journal line will be applied to when you post, for example to register payment.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(appliesToDocLineNo; Rec."Applies-to Doc. Line No.")
                {
                    Caption = 'Applies-to Doc. Line No.';
                    ToolTip = 'Specifies the number of the line on the document that this document or journal line will be applied to when you post, for example to register payment.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(appliesToDocLineAmount; Rec."Applies-to Doc. Line Amount")
                {
                    Caption = 'Applies-to Doc. Line Amount';
                    ToolTip = 'Specifies the applies-to doc. line amount for this item charge assignment record.';
                    ApplicationArea = All;
                }
                field(qtyToHandle; Rec."Qty. to Handle")
                {
                    Caption = 'Qty. to Handle';
                    ToolTip = 'Specifies how many items the item charge will be assigned to on the line. It can be either equal to Qty. to Assign or to zero. If it is zero, the item charge will not be assigned to the line.';
                    ApplicationArea = All;
                }
                field(amountToHandle; Rec."Amount to Handle")
                {
                    Caption = 'Amount to Handle';
                    ToolTip = 'Specifies the value of the item charge that will be actually assigned to the document line.';
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }
}
