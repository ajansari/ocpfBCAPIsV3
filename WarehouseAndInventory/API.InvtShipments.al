namespace OnlyCopilotFans.OCPFAPIsv3;

using Microsoft.Inventory.Document;

page 91068 "ocpfInvtShipments"
{
    PageType = API;
    Caption = 'Inventory Shipments — open inventory shipment documents that remove items from a location without a sale (Document Type Shipment).';
    APIPublisher = 'OnlyCopilotFans';
    APIGroup = 'ocpf_warehouseAndInventory';
    APIVersion = 'v3.1';
    EntityName = 'ocpfInvtShipment';
    EntitySetName = 'ocpfInvtShipments';
    SourceTable = "Invt. Document Header";
    SourceTableView = where("Document Type" = const(Shipment));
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
                    ToolTip = 'Specifies the document type for this inventory shipment record.';
                    ApplicationArea = All;
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                }
                field(postingDescription; Rec."Posting Description")
                {
                    Caption = 'Posting Description';
                    ToolTip = 'Specifies any text that is entered to accompany the posting, for example for information to auditors.';
                    ApplicationArea = All;
                }
                field(documentDate; Rec."Document Date")
                {
                    Caption = 'Document Date';
                    ToolTip = 'Specifies the date when the related document was created.';
                    ApplicationArea = All;
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the entry''s posting date.';
                    ApplicationArea = All;
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the warehouse or other place where the involved items are handled or stored.';
                    ApplicationArea = All;
                }
                field(shortcutDimension1Code; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'Shortcut Dimension 1 Code';
                    ToolTip = 'Specifies the code for Shortcut Dimension 1, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                    ApplicationArea = All;
                }
                field(shortcutDimension2Code; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'Shortcut Dimension 2 Code';
                    ToolTip = 'Specifies the code for Shortcut Dimension 2, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                    ApplicationArea = All;
                }
                field(languageCode; Rec."Language Code")
                {
                    Caption = 'Language Code';
                    ToolTip = 'Specifies the language code for this inventory shipment record.';
                    ApplicationArea = All;
                }
                field(salespersonPurchaserCode; Rec."Salesperson/Purchaser Code")
                {
                    Caption = 'Salesperson/Purchaser Code';
                    ToolTip = 'Specifies the employee purchaser code or salesperson code associated with this document.';
                    ApplicationArea = All;
                }
                field(receiptComment; Rec."Receipt Comment")
                {
                    Caption = 'Receipt Comment';
                    ToolTip = 'Specifies the receipt comment for this inventory shipment record.';
                    ApplicationArea = All;
                }
                field(shipmentComment; Rec."Shipment Comment")
                {
                    Caption = 'Shipment Comment';
                    ToolTip = 'Specifies the shipment comment for this inventory shipment record.';
                    ApplicationArea = All;
                }
                field(noSeries; Rec."No. Series")
                {
                    Caption = 'No. Series';
                    ToolTip = 'Specifies the no. series for this inventory shipment record.';
                    ApplicationArea = All;
                }
                field(postingNoSeries; Rec."Posting No. Series")
                {
                    Caption = 'Posting No. Series';
                    ToolTip = 'Specifies the posting no. series for this inventory shipment record.';
                    ApplicationArea = All;
                }
                field(externalDocumentNo; Rec."External Document No.")
                {
                    Caption = 'External Document No.';
                    ToolTip = 'Specifies a document number that refers to the customer''s or vendor''s numbering system.';
                    ApplicationArea = All;
                }
                field(whseAdjBinCode; Rec."Whse. Adj. Bin Code")
                {
                    Caption = 'Whse. Adj. Bin Code';
                    ToolTip = 'Specifies the whse. adj. bin code for this inventory shipment record.';
                    ApplicationArea = All;
                }
                field(postingNo; Rec."Posting No.")
                {
                    Caption = 'Posting No.';
                    ToolTip = 'Specifies the posting no. for this inventory shipment record.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the status of the item document.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(genBusPostingGroup; Rec."Gen. Bus. Posting Group")
                {
                    Caption = 'Gen. Bus. Posting Group';
                    ToolTip = 'Specifies the vendor''s or customer''s trade type to link transactions made for this business partner with the appropriate general ledger account according to the general posting setup.';
                    ApplicationArea = All;
                }
                field(noPrinted; Rec."No. Printed")
                {
                    Caption = 'No. Printed';
                    ToolTip = 'Specifies the no. printed for this inventory shipment record.';
                    ApplicationArea = All;
                }
                field(correction; Rec.Correction)
                {
                    Caption = 'Correction';
                    ToolTip = 'Specifies the entry as a corrective entry. You can use the field if you need to post a corrective entry to an account.';
                    ApplicationArea = All;
                }
                field(formatRegion; Rec."Format Region")
                {
                    Caption = 'Format Region';
                    ToolTip = 'Specifies the format region for this inventory shipment record.';
                    ApplicationArea = All;
                }
                field(dimensionSetId; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
                    ToolTip = 'Specifies the dimension set id for this inventory shipment record.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
