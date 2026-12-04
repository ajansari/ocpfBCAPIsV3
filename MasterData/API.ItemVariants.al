namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Item;

page 91089 "ocpfItemVariants"
{
    PageType = API;
    Caption = 'Item Variants — the variants (for example color or size) of each item, with their descriptions and blocking.';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_masterData';
    APIVersion = 'v3.1';
    EntityName = 'ocpfItemVariant';
    EntitySetName = 'ocpfItemVariants';
    SourceTable = "Item Variant";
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
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the number of the item card from which you opened the Item Variant Translations window.';
                    ApplicationArea = All;
                }
                field(code; Rec.Code)
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies a code to identify the variant.';
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies text that describes the item variant.';
                    ApplicationArea = All;
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                    ToolTip = 'Specifies the item variant in more detail than the Description field.';
                    ApplicationArea = All;
                }
                field(itemId; Rec."Item Id")
                {
                    Caption = 'Item Id';
                    ToolTip = 'Specifies the item id for this item variant record.';
                    ApplicationArea = All;
                }
                field(blocked; Rec.Blocked)
                {
                    Caption = 'Blocked';
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example an item variant that is placed in quarantine.';
                    ApplicationArea = All;
                }
                field(salesBlocked; Rec."Sales Blocked")
                {
                    Caption = 'Sales Blocked';
                    ToolTip = 'Specifies that the item variant cannot be entered on sales documents, except return orders and credit memos, and journals.';
                    ApplicationArea = All;
                }
                field(purchasingBlocked; Rec."Purchasing Blocked")
                {
                    Caption = 'Purchasing Blocked';
                    ToolTip = 'Specifies that the item variant cannot be entered on purchase documents, except return orders and credit memos, and journals.';
                    ApplicationArea = All;
                }
                field(serviceBlocked; Rec."Service Blocked")
                {
                    Caption = 'Service Blocked';
                    ToolTip = 'Specifies that the item variant cannot be entered on service items, service contracts and service documents, except credit memos.';
                    ApplicationArea = All;
                }
                field(productionBlocked; Rec."Production Blocked")
                {
                    Caption = 'Production Blocked';
                    ToolTip = 'Specifies which transactions with the item variant cannot be processed on production documents, except requisition worksheet, planning worksheet and journals.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
