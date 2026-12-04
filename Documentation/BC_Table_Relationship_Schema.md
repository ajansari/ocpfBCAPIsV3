# Business Central Table Relationship Schema for OCPF APIs

## Purpose

This document expands the earlier relationship overview so it includes the full set of tables exposed by the OCPF API catalog and identifies the Business Central field(s) that drive each relationship. The mappings below are based on standard Business Central table patterns and the common AL relationship design used by the exposed API pages.

> Scope note: this is a logical schema for the API-backed tables in the catalog. It focuses on the primary parent/child and lookup relationships that matter for integration design, reporting, and downstream joins.

> **Revision note (v3.1, July 2026):** updated for the v3.1 catalog — added the Ship-to Address entity and the new **Manufacturing & Assembly** and **Service Management** categories (65 new entities, families 7 and 8 below). The v3.1 field additions to existing entities (Credit Limit (LCY), Value Entry cost amounts, LCY/Qty flow fields, …) are additive and do not change any relationship keys. Also corrected the entity map: removed a duplicate SKU node and normalized three arrows to the parent → child convention (G/L Register → G/L Entry, Location → Warehouse Entry, Company Information → Document Attachment).
>
> **Revision note (v3.1.3, September 2026):** added the **Access Control** category (family 9 below) — the `System.Security.AccessControl` platform tables behind the `ocpf_accessControl` API group. The full entity map (mermaid) above is not extended for these; see family 9 for the relationships.
>
> **Revision note (v3.1.5, December 2026):** added 20 tables — the nine time sheet tables (Projects & Assets), the module setup tables (Sales & Receivables, Purchases & Payables, Inventory, Resources, Jobs, FA, Human Resources, Marketing and Warehouse Setup), Dispute Status (Core Financial) and Reminder/Fin. Charge Entry (System & Setup) — to the entity map and to families 1, 5 and 6. Setup tables are one record per company; they carry number series and defaults rather than parent/child keys, so the map shows them without arrows.

>
> **Revision note (v3.1.6, December 2026):** added the **Warehouse & Inventory** category (37 tables behind 39 API pages, family 10 below): transfer orders and their posted shipments, receipts and direct transfers; item and warehouse journals; warehouse receipts, shipments, activities (put-aways, picks, movements) and internal put-aways/picks with their posted and registered documents; and warehouse requests. The two reclassification journal pages are filtered views of the item and warehouse journal line tables, so they add no table.
>
> **Revision note (v3.1.7, December 2026):** added Zone, Bin, Bin Content, the inventory document tables (Invt. Document Header/Line and the posted Invt. Receipt / Invt. Shipment Header/Line) to the Warehouse & Inventory family, and User Setup to System and Setup (family 6). The receipt and shipment API pages are views of the same Invt. Document tables filtered on Document Type.
>
> **Revision note (v3.1.9, December 2026):** added 42 tables, mostly the lookup tables that existing entities point to: warehouse setup lists (Warehouse Employee, Bin Type, Warehouse Class, Special Equipment, Bin Template, Put-away Templates, Warehouse Reason Code, Phys. Invt. Counting Period), Transfer Route, Warehouse Register and lot/serial/package information (family 10); Item Variant, Item Reference, Item Substitution, item and customer pricing and discount groups, Purchasing, Responsibility Center, shipping agents and services, Manufacturer, Tariff Number, the five Intrastat code tables, Work Type, Cause of Absence and the Item and Resource Registers (family 2); Job Register (family 5); Over-Receipt Code (family 4); No. Series and its lines, Source Code, Reason Code and Return Reason (family 6).
>
> **Revision note (v3.1.10, December 2026):** added 61 tables: every remaining journal type (resource, project, fixed asset, FA reclassification, insurance and cost journals with their templates and batches, standard general and item journals, posted general journals), cost accounting (Cost Type, Cost Center, Cost Object) and Insurance; warehouse worksheets, bin creation worksheets, pick and put-away requests, physical inventory orders and recordings with their tracking and posted versions, and the Phys. Inventory Ledger Entry (family 10); requisition and planning worksheets with planning components and routing lines, standard cost worksheets, and item charge assignment (families 3, 4 and 7).
## Relationship Notation

- 1:N = one parent record to many child records
- N:1 = many child records to one parent record
- 1:1 = one-to-one relationship

## Relationship Key Conventions in Business Central

Most Business Central table relations are driven by a small set of recurring key fields:

- Customer relationships: Customer No., Sell-to Customer No., Bill-to Customer No.
- Vendor relationships: Vendor No., Buy-from Vendor No., Pay-to Vendor No.
- Item relationships: Item No., No.
- Document relationships: Document Type, Document No., Line No., Entry No.
- Financial relationships: G/L Account No., Account No., Posting Group, Dimension Set ID
- Header/line relationships: Document No. on the line points to the header’s No.
- Manufacturing relationships: Routing No., Production BOM No., Work Center No., and the composite Status + Prod. Order No. (+ Prod. Order Line No.) on production order child tables
- Service relationships: Service Item No., Contract Type + Contract No., and Document Type + Document No. on service document child tables

These are the standard types of fields that connect tables in BC and are the ones used below as the relationship-driving fields.

---

## Full Entity Map (all tables in the catalog)

```mermaid
flowchart LR
    subgraph CoreFinancial["Core Financial"]
        GLA["G/L Account"]
        GLE["G/L Entry"]
        GLS["General Ledger Setup"]
        AP["Accounting Period"]
        GLEB["G/L Budget Entry"]
        GLR["G/L Register"]
        CLE["Cust. Ledger Entry"]
        DCLE["Detailed Cust. Ledg. Entry"]
        VLE["Vendor Ledger Entry"]
        DVLE["Detailed Vendor Ledg. Entry"]
        ELE["Employee Ledger Entry"]
        GBP["Gen. Business Posting Group"]
        GPP["Gen. Product Posting Group"]
        GPS["General Posting Setup"]
        CPG["Customer Posting Group"]
        VPG["Vendor Posting Group"]
        IPG["Inventory Posting Group"]
        VBP["VAT Business Posting Group"]
        VPP["VAT Product Posting Group"]
        VPS["VAT Posting Setup"]
        DIM["Dimension"]
        DIV["Dimension Value"]
        DFD["Default Dimension"]
        DSE["Dimension Set Entry"]
        IPS["Inventory Posting Setup"]
        DST["Dispute Status"]
        CTYP["Cost Type"]
        CCTR["Cost Center"]
        COBJ["Cost Object"]
        CJT["Cost Journal Template"]
        CJB["Cost Journal Batch"]
        CJL["Cost Journal Line"]
    end

    subgraph MasterData["Master Data"]
        BA["Bank Account"]
        BAPG["Bank Account Posting Group"]
        BALE["Bank Account Ledger Entry"]
        PT["Payment Terms"]
        PM["Payment Method"]
        CUR["Currency"]
        CR["Country/Region"]
        UOM["Unit of Measure"]
        IUOM["Item Unit of Measure"]
        LOC["Location"]
        ICAT["Item Category"]
        SM["Shipment Method"]
        CUST["Customer"]
        VEND["Vendor"]
        CONT["Contact"]
        CBR["Contact Business Relation"]
        ITEM["Item"]
        ILE["Item Ledger Entry"]
        VE["Value Entry"]
        IAE["Item Application Entry"]
        IVC["Item Vendor"]
        SKU["Stockkeeping Unit"]
        ITC["Item Tracking Code"]
        ICH["Item Charge"]
        RES["Resource"]
        RLE["Res. Ledger Entry"]
        RGR["Resource Group"]
        EMP["Employee"]
        SP["Salesperson/Purchaser"]
        STA["Ship-to Address"]
        INVS["Inventory Setup"]
        RESS["Resources Setup"]
        HRS["Human Resources Setup"]
        MKS["Marketing Setup"]
        IVAR["Item Variant"]
        IREF["Item Reference"]
        ISUB["Item Substitution"]
        MFR["Manufacturer"]
        IDG["Item Discount Group"]
        CPRG["Customer Price Group"]
        CDG["Customer Discount Group"]
        PURC["Purchasing"]
        RCTR["Responsibility Center"]
        SHA["Shipping Agent"]
        SHAS["Shipping Agent Services"]
        TARN["Tariff Number"]
        TTYP["Transaction Type"]
        TMET["Transport Method"]
        EEP["Entry/Exit Point"]
        ARA["Area"]
        TSPC["Transaction Specification"]
        WTYP["Work Type"]
        COA["Cause of Absence"]
        IREG["Item Register"]
        RREG["Resource Register"]
        RJT["Res. Journal Template"]
        RJB["Res. Journal Batch"]
        RJL["Res. Journal Line"]
    end

    subgraph Sales["Sales"]
        SH["Sales Header"]
        SL["Sales Line"]
        SIH["Sales Invoice Header"]
        SIL["Sales Invoice Line"]
        SCH["Sales Cr.Memo Header"]
        SCL["Sales Cr.Memo Line"]
        SSH["Sales Shipment Header"]
        SSL["Sales Shipment Line"]
        RRH["Return Receipt Header"]
        RRL["Return Receipt Line"]
        SBO["Sales Blanket Order"]
        SBOL["Sales Blanket Order Line"]
        SRS["Sales & Receivables Setup"]
        ICAS["Item Charge Assignment (Sales)"]
    end

    subgraph Purchasing["Purchasing"]
        PH["Purchase Header"]
        PL["Purchase Line"]
        PIH["Purch. Inv. Header"]
        PIL["Purch. Inv. Line"]
        PCH["Purch. Cr. Memo Hdr."]
        PCL["Purch. Cr. Memo Line"]
        PRH["Purch. Rcpt. Header"]
        PRL["Purch. Rcpt. Line"]
        RSH["Return Shipment Header"]
        RSL["Return Shipment Line"]
        PQ["Purchase Quote"]
        PQL["Purchase Quote Line"]
        PBO["Purchase Blanket Order"]
        PBOL["Purchase Blanket Order Line"]
        PPS["Purchases & Payables Setup"]
        ORC["Over-Receipt Code"]
        RWT["Req. Wksh. Template"]
        RWN["Requisition Wksh. Name"]
        REQL["Requisition Line"]
        ICAP["Item Charge Assignment (Purch)"]
    end

    subgraph ProjectsAssets["Projects & Assets"]
        JOB["Job"]
        JTG["Job Task"]
        JPL["Job Planning Line"]
        JLE["Job Ledger Entry"]
        JPG["Job Posting Group"]
        FA["Fixed Asset"]
        FAG["FA Posting Group"]
        FAL["FA Ledger Entry"]
        FADB["FA Depreciation Book"]
        GJT["Gen. Journal Template"]
        GJB["Gen. Journal Batch"]
        GJL["Gen. Journal Line"]
        PLH["Price List Header"]
        PLL["Price List Line"]
        JSU["Jobs Setup"]
        FAS["FA Setup"]
        TSH["Time Sheet Header"]
        TSL["Time Sheet Line"]
        TSD["Time Sheet Detail"]
        TSC["Time Sheet Comment Line"]
        TSPE["Time Sheet Posting Entry"]
        TSHA["Time Sheet Header Archive"]
        TSLA["Time Sheet Line Archive"]
        TSDA["Time Sheet Detail Archive"]
        TSCA["Time Sheet Cmt. Line Archive"]
        JREG["Job Register"]
        JJT["Job Journal Template"]
        JJB["Job Journal Batch"]
        JJL["Job Journal Line"]
        FAJT["FA Journal Template"]
        FAJB["FA Journal Batch"]
        FAJL["FA Journal Line"]
        FARJT["FA Reclass. Journal Template"]
        FARJB["FA Reclass. Journal Batch"]
        FARJL["FA Reclass. Journal Line"]
        INS["Insurance"]
        IJTI["Insurance Journal Template"]
        IJBI["Insurance Journal Batch"]
        IJLI["Insurance Journal Line"]
        SGJ["Standard General Journal"]
        SGJL["Standard General Journal Line"]
        PGJB["Posted Gen. Journal Batch"]
        PGJL["Posted Gen. Journal Line"]
    end

    subgraph Manufacturing["Manufacturing & Assembly (new in v3.1)"]
        MFS["Manufacturing Setup"]
        WSH["Work Shift"]
        SHC["Shop Calendar"]
        SCWD["Shop Calendar Working Days"]
        WCG["Work Center Group"]
        WC["Work Center"]
        MC["Machine Center"]
        CUOM["Capacity Unit of Measure"]
        CE["Calendar Entry"]
        CAE["Calendar Absence Entry"]
        STOP["Stop"]
        SCRAP["Scrap"]
        RLINK["Routing Link"]
        STASK["Standard Task"]
        RTH["Routing Header"]
        RTL["Routing Line"]
        RTV["Routing Version"]
        PBH["Production BOM Header"]
        PBL["Production BOM Line"]
        PBV["Production BOM Version"]
        FAM["Family"]
        FAML["Family Line"]
        PO["Production Order"]
        POL["Prod. Order Line"]
        POC["Prod. Order Component"]
        PORL["Prod. Order Routing Line"]
        POCN["Prod. Order Capacity Need"]
        CAPLE["Capacity Ledger Entry"]
        ASU["Assembly Setup"]
        BOMC["BOM Component"]
        AH["Assembly Header"]
        ALN["Assembly Line"]
        PAH["Posted Assembly Header"]
        PAL["Posted Assembly Line"]
        PLC["Planning Component"]
        PLRL["Planning Routing Line"]
        SCWN["Standard Cost Worksheet Name"]
        SCW["Standard Cost Worksheet"]
    end

    subgraph WarehouseInv["Warehouse & Inventory (new in v3.1.6)"]
        TRO["Transfer Header"]
        TROL["Transfer Line"]
        TSHP["Transfer Shipment Header"]
        TSHPL["Transfer Shipment Line"]
        TRCP["Transfer Receipt Header"]
        TRCPL["Transfer Receipt Line"]
        DTR["Direct Trans. Header"]
        DTRL["Direct Trans. Line"]
        IJT["Item Journal Template"]
        IJB["Item Journal Batch"]
        IJL["Item Journal Line"]
        WJT["Warehouse Journal Template"]
        WJB["Warehouse Journal Batch"]
        WJL["Warehouse Journal Line"]
        WRCH["Warehouse Receipt Header"]
        WRCL["Warehouse Receipt Line"]
        PWRCH["Posted Whse. Receipt Header"]
        PWRCL["Posted Whse. Receipt Line"]
        WSHH["Warehouse Shipment Header"]
        WSHL["Warehouse Shipment Line"]
        PWSHH["Posted Whse. Shipment Header"]
        PWSHL["Posted Whse. Shipment Line"]
        WACH["Warehouse Activity Header"]
        WACL["Warehouse Activity Line"]
        RWACH["Registered Whse. Activity Hdr."]
        RWACL["Registered Whse. Activity Line"]
        WIPAH["Whse. Internal Put-away Header"]
        WIPAL["Whse. Internal Put-away Line"]
        WIPKH["Whse. Internal Pick Header"]
        WIPKL["Whse. Internal Pick Line"]
        PIPAH["Posted Invt. Put-away Header"]
        PIPAL["Posted Invt. Put-away Line"]
        PIPKH["Posted Invt. Pick Header"]
        PIPKL["Posted Invt. Pick Line"]
        RIMH["Registered Invt. Movement Hdr."]
        RIML["Registered Invt. Movement Line"]
        WREQ["Warehouse Request"]
        ZONE["Zone"]
        BIN["Bin"]
        BINC["Bin Content"]
        IDH["Invt. Document Header"]
        IDL["Invt. Document Line"]
        IRH["Invt. Receipt Header"]
        IRL["Invt. Receipt Line"]
        ISH["Invt. Shipment Header"]
        ISL["Invt. Shipment Line"]
        WEMP["Warehouse Employee"]
        BTYPE["Bin Type"]
        WCLS["Warehouse Class"]
        SPEQ["Special Equipment"]
        BTMPL["Bin Template"]
        PATH["Put-away Template Header"]
        PATL["Put-away Template Line"]
        TRR["Transfer Route"]
        WREG["Warehouse Register"]
        LOTI["Lot No. Information"]
        SERI["Serial No. Information"]
        PKGI["Package No. Information"]
        WRSN["Warehouse Reason Code"]
        PICP["Phys. Invt. Counting Period"]
        WWT["Whse. Worksheet Template"]
        WWN["Whse. Worksheet Name"]
        WWL["Whse. Worksheet Line"]
        BCWT["Bin Creation Wksh. Template"]
        BCWN["Bin Creation Wksh. Name"]
        BCWL["Bin Creation Worksheet Line"]
        WPR["Whse. Pick Request"]
        WPAR["Whse. Put-away Request"]
        PIOH["Phys. Invt. Order Header"]
        PIOL["Phys. Invt. Order Line"]
        PIRH["Phys. Invt. Record Header"]
        PIRL["Phys. Invt. Record Line"]
        PICL["Phys. Invt. Comment Line"]
        EIOT["Exp. Invt. Order Tracking"]
        IOT["Invt. Order Tracking"]
        PPIOH["Pstd. Phys. Invt. Order Hdr"]
        PPIOL["Pstd. Phys. Invt. Order Line"]
        PPIRH["Pstd. Phys. Invt. Record Hdr"]
        PPIRL["Pstd. Phys. Invt. Record Line"]
        PEIOT["Pstd.Exp.Invt.Order.Tracking"]
        PPIT["Pstd. Phys. Invt. Tracking"]
        PILE["Phys. Inventory Ledger Entry"]
        SIJ["Standard Item Journal"]
        SIJL["Standard Item Journal Line"]
    end
    subgraph Service["Service Management (new in v3.1)"]
        SMS["Service Mgt. Setup"]
        SOT["Service Order Type"]
        SCST["Service Cost"]
        SZ["Service Zone"]
        SIG["Service Item Group"]
        RST["Repair Status"]
        FAR["Fault Area"]
        SYC["Symptom Code"]
        FC["Fault Code"]
        FRC["Fault Reason Code"]
        RC["Resolution Code"]
        LON["Loaner"]
        LONE["Loaner Entry"]
        SVI["Service Item"]
        SVIC["Service Item Component"]
        SVH["Service Header"]
        SVIL["Service Item Line"]
        SVL["Service Line"]
        SLE["Service Ledger Entry"]
        WLE["Warranty Ledger Entry"]
        SREG["Service Register"]
        SCOH["Service Contract Header"]
        SCOL["Service Contract Line"]
        CG["Contract Group"]
        SSHH["Service Shipment Header"]
        SSHL["Service Shipment Line"]
        SVIH["Service Invoice Header"]
        SVIHL["Service Invoice Line"]
        SCMH["Service Cr.Memo Header"]
        SCML["Service Cr.Memo Line"]
    end

    subgraph Setup["System & Setup"]
        DA["Document Attachment"]
        CI["Company Information"]
        WE["Warehouse Entry"]
        RH["Reminder Header"]
        RL["Reminder Line"]
        FCMH["Finance Charge Memo Header"]
        FCML["Finance Charge Memo Line"]
        AE["Approval Entry"]
        WSI["Workflow Step Instance"]
        WHS["Warehouse Setup"]
        USET["User Setup"]
        RFCE["Reminder/Fin. Charge Entry"]
        NOS["No. Series"]
        NOSL["No. Series Line"]
        SRCC["Source Code"]
        RSNC["Reason Code"]
        RETR["Return Reason"]
    end

    GLA --> GLE
    GLR --> GLE
    GLE --> DSE
    GLA --> DFD
    CUST --> CLE
    VEND --> VLE
    ITEM --> ILE
    ITEM --> VE
    ITEM --> SKU
    SH --> SL
    PH --> PL
    SH --> SIH
    PH --> PIH
    SH --> SCH
    PH --> PCH
    SH --> SSH
    PH --> PRH
    SH --> RRH
    PH --> RSH
    JOB --> JPL
    JOB --> JLE
    JOB --> JTG
    FA --> FAL
    FA --> FADB
    GJT --> GJB
    GJB --> GJL
    PLH --> PLL
    RH --> RL
    FCMH --> FCML
    CI --> DA
    LOC --> WE
    ITEM --> WE
    CONT --> CBR
    CBR --> CUST
    CBR --> VEND
    CBR --> EMP
    CBR --> RES
    BA --> BALE
    BAPG --> BA
    CUST --> SH
    VEND --> PH
    ITEM --> SL
    ITEM --> PL
    ITEM --> PLL
    SKU --> ILE

    CUST --> STA
    STA --> SH

    WCG --> WC
    WC --> MC
    SHC --> SCWD
    WSH --> SCWD
    SHC --> WC
    CUOM --> WC
    WC --> CE
    MC --> CE
    WC --> CAE
    MC --> CAE
    RTH --> RTL
    RTH --> RTV
    STASK --> RTL
    RLINK --> RTL
    WC --> RTL
    MC --> RTL
    PBH --> PBL
    PBH --> PBV
    ITEM --> PBL
    RTH --> ITEM
    PBH --> ITEM
    FAM --> FAML
    ITEM --> FAML
    PO --> POL
    POL --> POC
    POL --> PORL
    PORL --> POCN
    ITEM --> POL
    ITEM --> POC
    WC --> PORL
    MC --> PORL
    PO --> CAPLE
    WC --> CAPLE
    ITEM --> BOMC
    AH --> ALN
    ITEM --> AH
    ITEM --> ALN
    RES --> ALN
    AH --> PAH
    PAH --> PAL
    STOP --> CAPLE
    SCRAP --> CAPLE

    CUST --> SVI
    ITEM --> SVI
    SIG --> SVI
    SVI --> SVIC
    SVH --> SVIL
    SVH --> SVL
    SVI --> SVIL
    CUST --> SVH
    SOT --> SVH
    STA --> SVH
    RST --> SVIL
    FAR --> SVIL
    SYC --> SVIL
    FC --> SVIL
    FRC --> SVIL
    RC --> SVIL
    LON --> LONE
    SVH --> LONE
    SCOH --> SCOL
    SVI --> SCOL
    CUST --> SCOH
    CG --> SCOH
    SVI --> SLE
    SCOH --> SLE
    SVI --> WLE
    SREG --> SLE
    SVH --> SSHH
    SSHH --> SSHL
    SVIH --> SVIHL
    SCMH --> SCML
    CUST --> SVIH
    CUST --> SCMH
    SZ --> STA
    DST --> CLE
    CLE --> RFCE
    RES --> TSH
    TSH --> TSL
    TSL --> TSD
    TSH --> TSC
    TSL --> TSPE
    JOB --> TSL
    TSH --> TSHA
    TSHA --> TSLA
    TSLA --> TSDA
    TSHA --> TSCA
    TRO --> TROL
    TRO --> TSHP
    TSHP --> TSHPL
    TRO --> TRCP
    TRCP --> TRCPL
    DTR --> DTRL
    LOC --> TRO
    ITEM --> TROL
    IJT --> IJB
    IJB --> IJL
    ITEM --> IJL
    WJT --> WJB
    WJB --> WJL
    WRCH --> WRCL
    WRCL --> PL
    WRCH --> PWRCH
    PWRCH --> PWRCL
    WSHH --> WSHL
    WSHL --> SL
    WSHH --> PWSHH
    PWSHH --> PWSHL
    WACH --> WACL
    WACH --> RWACH
    RWACH --> RWACL
    WIPAH --> WIPAL
    WIPKH --> WIPKL
    PIPAH --> PIPAL
    PIPKH --> PIPKL
    RIMH --> RIML
    LOC --> WREQ
    WREQ --> WRCH
    WREQ --> WSHH
    LOC --> ZONE
    ZONE --> BIN
    LOC --> BIN
    BIN --> BINC
    ITEM --> BINC
    IDH --> IDL
    IDH --> IRH
    IDH --> ISH
    IRH --> IRL
    ISH --> ISL
    ITEM --> IDL
    LOC --> WEMP
    BTYPE --> BIN
    WCLS --> BIN
    SPEQ --> BIN
    PATH --> PATL
    PATH --> ITEM
    LOC --> TRR
    TRR --> TRO
    WREG --> WE
    ITEM --> LOTI
    ITEM --> SERI
    ITEM --> PKGI
    WRSN --> WACL
    PICP --> ITEM
    ITEM --> IVAR
    ITEM --> IREF
    ITEM --> ISUB
    MFR --> ITEM
    IDG --> ITEM
    TARN --> ITEM
    CPRG --> CUST
    CDG --> CUST
    PURC --> SL
    RCTR --> SH
    SHA --> SHAS
    SHAS --> SH
    TTYP --> ILE
    TMET --> ILE
    EEP --> ILE
    ARA --> ILE
    TSPC --> ILE
    WTYP --> JPL
    COA --> EMP
    IREG --> ILE
    RREG --> RLE
    JREG --> JLE
    ORC --> PL
    NOS --> NOSL
    SRCC --> GLE
    RSNC --> GLE
    RETR --> SL
    CJT --> CJB
    CJB --> CJL
    CTYP --> CJL
    CCTR --> CJL
    COBJ --> CJL
    GLA --> CTYP
    RJT --> RJB
    RJB --> RJL
    RES --> RJL
    JJT --> JJB
    JJB --> JJL
    JOB --> JJL
    FAJT --> FAJB
    FAJB --> FAJL
    FA --> FAJL
    FARJT --> FARJB
    FARJB --> FARJL
    FA --> FARJL
    INS --> IJLI
    IJTI --> IJBI
    IJBI --> IJLI
    FA --> IJLI
    GJT --> SGJ
    SGJ --> SGJL
    GJT --> PGJB
    PGJB --> PGJL
    GLR --> PGJL
    IJT --> SIJ
    SIJ --> SIJL
    RWT --> RWN
    RWN --> REQL
    ITEM --> REQL
    REQL --> PLC
    REQL --> PLRL
    PL --> ICAP
    PRL --> ICAP
    SL --> ICAS
    SSL --> ICAS
    SCWN --> SCW
    ITEM --> SCW
    WWT --> WWN
    WWN --> WWL
    WPR --> WWL
    WPAR --> WWL
    WWL --> WACL
    BCWT --> BCWN
    BCWN --> BCWL
    BCWL --> BINC
    LOC --> PIOH
    PIOH --> PIOL
    PIOH --> PIRH
    PIRH --> PIRL
    PIRL --> PIOL
    PIOL --> EIOT
    PIOH --> PICL
    PIOH --> PPIOH
    PPIOH --> PPIOL
    PPIOH --> PPIRH
    PPIRH --> PPIRL
    PPIOL --> PEIOT
    PPIOL --> PPIT
    PIOL --> IOT
    PILE --> ITEM
```

---

## Relationship Families with Driving Fields

### 1. Core Financial

| Parent table | Child / related table | Relationship | Driving field(s) |
|---|---|---|---|
| G/L Account | G/L Entry | 1:N | G/L Account No. on G/L Entry |
| G/L Register | G/L Entry | 1:N | Entry No. / Register No. pattern |
| G/L Entry | G/L Budget Entry | N:1 | Budgeted account context is tied to G/L Account No. |
| G/L Account | Default Dimension | 1:N | No. on Default Dimension points to the G/L Account |
| Dimension | Dimension Value | 1:N | Dimension Code on Dimension Value |
| Dimension Set Entry | G/L Entry / Sales / Purchase / Job / FA entries | N:1 | Dimension Set ID |
| Customer | Cust. Ledger Entry | 1:N | Customer No. |
| Vendor | Vendor Ledger Entry | 1:N | Vendor No. |
| Bank Account | Bank Account Ledger Entry | 1:N | Bank Account No. |
| General Posting Setup | G/L Entry / posting documents | N:1 | Gen. Bus. Posting Group / Gen. Prod. Posting Group / VAT Bus./Prod. Posting Group |
| VAT Posting Setup | VAT Business Posting Group / VAT Product Posting Group | N:1 | VAT Bus. Posting Group / VAT Prod. Posting Group |
| Dispute Status | Cust. Ledger Entry | 1:N | Dispute Status (code) — also on Sales Invoice Header *(v3.1.5)* |
| G/L Account | Cost Type | 1:N | G/L Account Range on the cost type; cost entries are transferred from G/L entries in that range *(v3.1.10)* |
| Cost Type / Cost Center / Cost Object | Cost Journal Line | 1:N | Cost Type No. / Cost Center Code / Cost Object Code (and their Bal. counterparts) *(v3.1.10)* |
| Cost Journal Template | Cost Journal Batch → Cost Journal Line | 1:N | Journal Template Name (+ Journal Batch Name) *(v3.1.10)* |

### 2. Master Data

| Parent table | Child / related table | Relationship | Driving field(s) |
|---|---|---|---|
| Customer Posting Group | Customer | 1:N | Customer Posting Group Code |
| Vendor Posting Group | Vendor | 1:N | Vendor Posting Group Code |
| Inventory Posting Group | Item | 1:N | Inventory Posting Group Code |
| Item Category | Item | 1:N | Item Category Code |
| Unit of Measure | Item Unit of Measure | 1:N | Code on Item Unit of Measure |
| Location | Stockkeeping Unit / Item Ledger Entry / Warehouse Entry | 1:N | Location Code |
| Item | Item Ledger Entry | 1:N | Item No. |
| Item | Value Entry | 1:N | Item No. |
| Item | Item Vendor | 1:N | Item No. and Vendor No. |
| Item | Stockkeeping Unit | 1:N | Item No. and Location Code |
| Contact | Contact Business Relation | 1:N | Contact No. |
| Contact Business Relation | Customer / Vendor / Employee / Resource | N:1 | No. / Contact No. / Related Record No. pattern |
| Resource Group | Resource | 1:N | Resource Group No. |
| Resource | Res. Ledger Entry | 1:N | Resource No. |
| Bank Account Posting Group | Bank Account | 1:N | Bank Account Posting Group Code |
| Customer | Ship-to Address *(new in v3.1)* | 1:N | Customer No. on Ship-to Address; Code identifies the address within the customer |
| Ship-to Address | Sales Header / Service Header | 1:N | Sell-to Customer No. + Ship-to Code on the document header |
| Vendor | Vendor Bank Account *(new in v3.1.1)* | 1:N | Vendor No. on Vendor Bank Account; Code identifies the account within the vendor |
| Vendor Bank Account | Vendor (Preferred Bank Account Code) | N:1 | Vendor No. + Preferred Bank Account Code on the vendor card |
| Item | Item Variant | 1:N | Item No.; Code identifies the variant. Variant Code on item ledger entries, SKUs, bin contents, journal and document lines points here *(v3.1.9)* |
| Item | Item Reference | 1:N | Item No. (+ Variant Code, Unit of Measure); Reference Type + Reference Type No. name the customer or vendor *(v3.1.9)* |
| Item | Item Substitution | 1:N | Type + No. (+ Variant Code) → Substitute Type + Substitute No. *(v3.1.9)* |
| Manufacturer / Item Discount Group / Tariff Number | Item | 1:N | Manufacturer Code / Item Disc. Group / Tariff No. *(v3.1.9)* |
| Customer Price Group / Customer Discount Group | Customer, sales documents, price list lines | 1:N | Customer Price Group / Customer Disc. Group *(v3.1.9)* |
| Purchasing | Sales Line / Item | 1:N | Purchasing Code (drop shipment, special order) *(v3.1.9)* |
| Responsibility Center | Customer / Vendor / sales, purchase and service documents | 1:N | Responsibility Center *(v3.1.9)* |
| Shipping Agent | Shipping Agent Services | 1:N | Shipping Agent Code *(v3.1.9)* |
| Shipping Agent (+ Services) | Customer / sales and transfer documents / warehouse shipments | 1:N | Shipping Agent Code (+ Shipping Agent Service Code) *(v3.1.9)* |
| Transaction Type / Transport Method / Entry/Exit Point / Area / Transaction Specification | Item ledger entries, item journal lines, sales and purchase documents | 1:N | the Intrastat fields of the same names *(v3.1.9)* |
| Work Type | Job Planning Line / Res. Ledger Entry / Price List Line | 1:N | Work Type Code *(v3.1.9)* |
| Cause of Absence | Employee / Time Sheet Line | 1:N | Cause of Absence Code *(v3.1.9)* |
| Item Register | Item Ledger Entry / Value Entry / Capacity Ledger Entry | 1:N | From/To Entry No. ranges (and the entries' register number) *(v3.1.9)* |
| Resource Register | Res. Ledger Entry | 1:N | From Entry No. – To Entry No. *(v3.1.9)* |
| Res. Journal Template | Res. Journal Batch → Res. Journal Line | 1:N | Journal Template Name (+ Journal Batch Name) *(v3.1.10)* |
| Resource / Work Type | Res. Journal Line | 1:N | Resource No. / Work Type Code *(v3.1.10)* |

### 3. Sales Documents

| Parent table | Child / related table | Relationship | Driving field(s) |
|---|---|---|---|
| Sales Header | Sales Line | 1:N | Document Type + Document No. on Sales Line |
| Sales Header | Sales Invoice Header / Sales Cr.Memo Header / Sales Shipment Header / Return Receipt Header | 1:N | Document No. / Order No. / Return Order No. patterns |
| Sales Header | Customer | N:1 | Sell-to Customer No. |
| Sales Header | Currency / Payment Terms / Shipment Method / Location | N:1 | Currency Code / Payment Terms Code / Shipment Method Code / Location Code |
| Sales Line | Item | N:1 | No. (Item No.) |
| Sales Line | Unit of Measure | N:1 | Unit of Measure Code |
| Posted Sales Invoice Header | Posted Sales Invoice Line | 1:N | Document No. on the line |
| Posted Sales Invoice Line | Item | N:1 | No. (Item No.) |
| Sales Blanket Order | Sales Blanket Order Line | 1:N | Document No. on the line |
| Sales Blanket Order Line | Item | N:1 | No. (Item No.) |
| Sales Line Discount *(new in v3.1.1)* | Customer / Customer Disc. Group / Item / Item Disc. Group | N:1 | Sales Type + Sales Code (resolves to the discount recipient) |
| Cust. Invoice Disc. *(new in v3.1.1)* | Customer | N:1 | Code = Customer's Invoice Disc. Code (customer discount group) |
| Sales Line (Charge (Item)) | Item Charge Assignment (Sales) | 1:N | Document Type + Document No. + Document Line No.; Applies-to Doc. Type/No./Line No. point to the shipment, return receipt or order line that carries the charge *(v3.1.10)* |

### 4. Purchasing Documents

| Parent table | Child / related table | Relationship | Driving field(s) |
|---|---|---|---|
| Purchase Header | Purchase Line | 1:N | Document Type + Document No. on Purchase Line |
| Purchase Header | Purch. Inv. Header / Purch. Cr. Memo Hdr. / Purch. Rcpt. Header / Return Shipment Header | 1:N | Document No. / Order No. pattern |
| Purchase Header | Vendor | N:1 | Buy-from Vendor No. |
| Purchase Header | Currency / Payment Terms / Shipment Method / Location | N:1 | Currency Code / Payment Terms Code / Shipment Method Code / Location Code |
| Purchase Line | Item | N:1 | No. (Item No.) |
| Purchase Line | Unit of Measure | N:1 | Unit of Measure Code |
| Posted Purchase Invoice Header | Posted Purchase Invoice Line | 1:N | Document No. on the line |
| Posted Purchase Invoice Line | Item | N:1 | No. (Item No.) |
| Purchase Blanket Order | Purchase Blanket Order Line | 1:N | Document No. on the line |
| Purchase Blanket Order Line | Item | N:1 | No. (Item No.) |
| Purchase Line Discount *(new in v3.1.1)* | Vendor / Item | N:1 | Vendor No. + Item No. (discount applies to the vendor-item pair) |
| Vendor Invoice Disc. *(new in v3.1.1)* | Vendor | N:1 | Code = Vendor's Invoice Disc. Code (vendor discount group) |
| Over-Receipt Code | Purchase Line / Warehouse Receipt Line / Vendor / Item | 1:N | Over-Receipt Code *(v3.1.9)* |
| Purchase Line (Charge (Item)) | Item Charge Assignment (Purch) | 1:N | Document Type + Document No. + Document Line No.; Applies-to Doc. Type/No./Line No. point to the receipt, transfer receipt, return shipment, sales shipment or order line that carries the charge *(v3.1.10)* |
| Req. Wksh. Template | Requisition Wksh. Name → Requisition Line | 1:N | Worksheet Template Name (+ Journal Batch Name); the template type tells requisition, planning and subcontracting worksheets apart *(v3.1.10)* |
| Item / Vendor / Location | Requisition Line | 1:N | No. (Type = Item) / Vendor No. / Location Code *(v3.1.10)* |

### 5. Projects and Assets

| Parent table | Child / related table | Relationship | Driving field(s) |
|---|---|---|---|
| Job | Job Task | 1:N | Job No. |
| Job | Job Planning Line | 1:N | Job No. |
| Job | Job Ledger Entry | 1:N | Job No. |
| Job Planning Line | Item | N:1 | No. (Item No.) |
| Job Ledger Entry | Job Posting Group | N:1 | Job Posting Group Code |
| Fixed Asset | FA Ledger Entry | 1:N | Fixed Asset No. |
| Fixed Asset | FA Depreciation Book | 1:N | Fixed Asset No. |
| FA Ledger Entry | FA Posting Group | N:1 | FA Posting Group Code |
| Price List Header | Price List Line | 1:N | Price List Code / Price List No. pattern |
| Price List Line | Item | N:1 | Item No. |
| Gen. Journal Template | Gen. Journal Batch | 1:N | Journal Template Name |
| Gen. Journal Batch | Gen. Journal Line | 1:N | Journal Batch Name |
| Gen. Journal Line | G/L Account / Customer / Vendor / Bank Account / Item | N:1 | Account No. |
| Resource | Time Sheet Header | 1:N | Resource No. *(v3.1.5)* |
| Time Sheet Header | Time Sheet Line | 1:N | Time Sheet No. *(v3.1.5)* |
| Time Sheet Line | Time Sheet Detail | 1:N | Time Sheet No. + Time Sheet Line No. (one row per day) *(v3.1.5)* |
| Time Sheet Header | Time Sheet Comment Line | 1:N | No. + Time Sheet Line No. (0 = comment on the header) *(v3.1.5)* |
| Time Sheet Line | Time Sheet Posting Entry | 1:N | Time Sheet No. + Time Sheet Line No. *(v3.1.5)* |
| Time Sheet Line | Job / Job Task | N:1 | Job No. + Job Task No. (project lines) *(v3.1.5)* |
| Time Sheet Header | Time Sheet Header Archive | 1:1 | No. — the time sheet is moved to the archive once fully posted *(v3.1.5)* |
| Time Sheet Header Archive | Time Sheet Line Archive | 1:N | Time Sheet No. *(v3.1.5)* |
| Time Sheet Line Archive | Time Sheet Detail Archive | 1:N | Time Sheet No. + Time Sheet Line No. *(v3.1.5)* |
| Time Sheet Header Archive | Time Sheet Cmt. Line Archive | 1:N | No. + Time Sheet Line No. *(v3.1.5)* |
| Job Register | Job Ledger Entry | 1:N | From Entry No. – To Entry No. *(v3.1.9)* |
| Job Journal Template | Job Journal Batch → Job Journal Line | 1:N | Journal Template Name (+ Journal Batch Name) *(v3.1.10)* |
| Job + Job Task | Job Journal Line | 1:N | Job No. + Job Task No. *(v3.1.10)* |
| FA Journal Template / FA Reclass. Journal Template / Insurance Journal Template | their batches → lines | 1:N | Journal Template Name (+ Journal Batch Name) *(v3.1.10)* |
| Fixed Asset | FA Journal Line / FA Reclass. Journal Line / Insurance Journal Line | 1:N | FA No. (FA reclass lines also New FA No.) *(v3.1.10)* |
| Insurance | Insurance Journal Line | 1:N | Insurance No. *(v3.1.10)* |
| Gen. Journal Template | Standard General Journal → Standard General Journal Line | 1:N | Journal Template Name + Standard Journal Code *(v3.1.10)* |
| Gen. Journal Template | Posted Gen. Journal Batch → Posted Gen. Journal Line | 1:N | Journal Template Name + Journal Batch Name; G/L Register No. on the line *(v3.1.10)* |

Setup tables in this family (*v3.1.5*): **Jobs Setup** (project number series and defaults) and **FA Setup** (default depreciation book, FA posting dates). Resources Setup (Master Data) holds the time sheet number series and first weekday.

### 6. System and Setup

| Parent table | Child / related table | Relationship | Driving field(s) |
|---|---|---|---|
| Reminder Header | Reminder Line | 1:N | No. on Reminder Line |
| Finance Charge Memo Header | Finance Charge Memo Line | 1:N | No. on Finance Charge Memo Line |
| Workflow Step Instance | Approval Entry | 1:N | Workflow Step Instance ID |
| Document Attachment | Company Information / Customer / Vendor / Item / Document records | N:1 | Table ID + No. / Record ID pattern |
| Warehouse Entry | Item / Location | N:1 | Item No. / Location Code |
| Cust. Ledger Entry | Reminder/Fin. Charge Entry | 1:N | Customer Entry No. *(v3.1.5)* |
| Issued Reminder / Issued Fin. Charge Memo *(not in the catalog)* | Reminder/Fin. Charge Entry | 1:N | Type + No. *(v3.1.5)* |
| No. Series | No. Series Line | 1:N | Series Code (one line per starting date) *(v3.1.9)* |
| No. Series | every setup table, journal batch and template | 1:N | the "… Nos." fields and No. Series fields *(v3.1.9)* |
| Source Code / Reason Code | every ledger entry and register | 1:N | Source Code / Reason Code *(v3.1.9)* |
| Return Reason | Sales / Purchase Line, Item Ledger Entry | 1:N | Return Reason Code *(v3.1.9)* |

Module setup tables (*v3.1.5*): Sales & Receivables Setup, Purchases & Payables Setup, Inventory Setup, Resources Setup, Human Resources Setup, Marketing Setup and Warehouse Setup are one record per company. They hold number series, posting rules and defaults for their module and are not joined by key.

User Setup (*v3.1.7*) is keyed by User ID (the BC user name) and is referenced by the time sheet owner/approver fields on Resource and by approval entries.

### 7. Manufacturing & Assembly *(new in v3.1)*

| Parent table | Child / related table | Relationship | Driving field(s) |
|---|---|---|---|
| Work Center Group | Work Center | 1:N | Work Center Group Code on Work Center |
| Work Center | Machine Center | 1:N | Work Center No. on Machine Center |
| Shop Calendar | Shop Calendar Working Days | 1:N | Shop Calendar Code |
| Work Shift | Shop Calendar Working Days | 1:N | Work Shift Code |
| Shop Calendar | Work Center | 1:N | Shop Calendar Code on Work Center |
| Capacity Unit of Measure | Work Center / Machine Center / Routing Line | 1:N | Unit of Measure Code |
| Work Center / Machine Center | Calendar Entry / Calendar Absence Entry | 1:N | Capacity Type + No. |
| Routing Header | Routing Line | 1:N | Routing No. (+ Version Code for versioned lines) |
| Routing Header | Routing Version | 1:N | Routing No. + Version Code |
| Routing Header | Item | 1:N | Routing No. on Item |
| Standard Task | Routing Line | 1:N | Standard Task Code |
| Routing Link | Routing Line / Prod. Order Component | 1:N | Routing Link Code (ties components to operations for JIT flushing) |
| Work Center / Machine Center | Routing Line / Prod. Order Routing Line | 1:N | Type + No. on the routing line |
| Production BOM Header | Production BOM Line | 1:N | Production BOM No. (+ Version Code for versioned lines) |
| Production BOM Header | Production BOM Version | 1:N | Production BOM No. + Version Code |
| Production BOM Header | Item | 1:N | Production BOM No. on Item |
| Production BOM Line | Item | N:1 | Type = Item + No. |
| Family | Family Line | 1:N | Family No. |
| Family Line | Item | N:1 | Item No. |
| Production Order | Prod. Order Line | 1:N | Status + Prod. Order No. |
| Prod. Order Line | Prod. Order Component | 1:N | Status + Prod. Order No. + Prod. Order Line No. |
| Prod. Order Line | Prod. Order Routing Line | 1:N | Status + Prod. Order No. + Routing Reference No. |
| Prod. Order Routing Line | Prod. Order Capacity Need | 1:N | Status + Prod. Order No. + Routing Reference No. + Operation No. |
| Production Order | Capacity Ledger Entry / Item Ledger Entry | 1:N | Order Type = Production + Order No. |
| Stop / Scrap | Capacity Ledger Entry | 1:N | Stop Code / Scrap Code |
| Item | BOM Component | 1:N | Parent Item No. |
| BOM Component | Item / Resource | N:1 | Type + No. |
| Assembly Header | Assembly Line | 1:N | Document Type + Document No. |
| Assembly Header | Item | N:1 | Item No. (the assembled item) |
| Assembly Line | Item / Resource | N:1 | Type + No. |
| Assembly Header | Posted Assembly Header | 1:N | Order No. on Posted Assembly Header |
| Posted Assembly Header | Posted Assembly Line | 1:N | Document No. |
| Requisition Line (planning worksheet) | Planning Component / Planning Routing Line | 1:N | Worksheet Template Name + Worksheet Batch Name + Worksheet Line No. *(v3.1.10)* |
| Standard Cost Worksheet Name | Standard Cost Worksheet | 1:N | Standard Cost Worksheet Name; Type + No. name the item, work center, machine center or resource *(v3.1.10)* |

### 8. Service Management *(new in v3.1)*

| Parent table | Child / related table | Relationship | Driving field(s) |
|---|---|---|---|
| Customer | Service Item / Service Header / Service Contract Header | 1:N | Customer No. |
| Item | Service Item | 1:N | Item No. on Service Item |
| Service Item Group | Service Item | 1:N | Service Item Group Code |
| Service Item | Service Item Component | 1:N | Parent Service Item No. |
| Service Header | Service Item Line | 1:N | Document Type + Document No. |
| Service Header | Service Line | 1:N | Document Type + Document No. (+ Service Item Line No.) |
| Service Item | Service Item Line | 1:N | Service Item No. |
| Service Order Type | Service Header | 1:N | Service Order Type Code |
| Ship-to Address | Service Header | 1:N | Customer No. + Ship-to Code |
| Repair Status | Service Item Line | 1:N | Repair Status Code |
| Fault Area / Symptom Code / Fault Code / Fault Reason Code / Resolution Code | Service Item Line | 1:N | Fault Area Code / Symptom Code / Fault Code / Fault Reason Code / Resolution Code (fault reporting) |
| Service Cost | Service Line | 1:N | Service Cost Code (Type = Cost) |
| Service Zone | Ship-to Address / Customer | 1:N | Service Zone Code |
| Loaner | Loaner Entry | 1:N | Loaner No. |
| Service Header | Loaner Entry | 1:N | Document Type + Document No. |
| Service Contract Header | Service Contract Line | 1:N | Contract Type + Contract No. |
| Service Item | Service Contract Line | 1:N | Service Item No. |
| Contract Group | Service Contract Header | 1:N | Contract Group Code |
| Service Item | Service Ledger Entry / Warranty Ledger Entry | 1:N | Service Item No. (Description) |
| Service Contract Header | Service Ledger Entry | 1:N | Service Contract No. |
| Service Register | Service Ledger Entry | 1:N | From Entry No. / To Entry No. range |
| Service Header | Service Shipment Header / Service Invoice Header / Service Cr.Memo Header | 1:N | Order No. / Pre-Assigned No. patterns |
| Service Shipment Header | Service Shipment Line | 1:N | Document No. |
| Service Invoice Header | Service Invoice Line | 1:N | Document No. |
| Service Cr.Memo Header | Service Cr.Memo Line | 1:N | Document No. |

---

### 9. Access Control *(new in v3.1.3)*

Platform virtual tables in `System.Security.AccessControl`. These are keyed by natural composite keys, not `SystemId`.

| Parent table | Child / related table | Relationship | Driving field(s) |
|---|---|---|---|
| Aggregate Permission Set | Expanded Permission | 1:N | Scope + App ID + Role ID |
| Aggregate Permission Set | Access Control | 1:N | App ID + Role ID (+ Scope) |
| User | Access Control | 1:N | User Security ID — individual users only (assigning a permission set to a security group is done in the BC UI, not this API) |
| Access Control | Company (Company Name) | N:1 | Company Name (blank = all companies) |

### 10. Warehouse & Inventory *(new in v3.1.6)*

| Parent table | Child / related table | Relationship | Driving field(s) |
|---|---|---|---|
| Transfer Header | Transfer Line | 1:N | Document No. |
| Location | Transfer Header | 1:N | Transfer-from Code / Transfer-to Code / In-Transit Code |
| Transfer Header | Transfer Shipment Header / Transfer Receipt Header | 1:N | Transfer Order No. |
| Transfer Shipment Header | Transfer Shipment Line | 1:N | Document No. |
| Transfer Receipt Header | Transfer Receipt Line | 1:N | Document No. |
| Direct Trans. Header | Direct Trans. Line | 1:N | Document No. |
| Item Journal Template | Item Journal Batch | 1:N | Journal Template Name |
| Item Journal Batch | Item Journal Line | 1:N | Journal Template Name + Journal Batch Name (reclassification lines: Entry Type = Transfer) |
| Warehouse Journal Template | Warehouse Journal Batch | 1:N | Journal Template Name (+ Location Code) |
| Warehouse Journal Batch | Warehouse Journal Line | 1:N | Journal Template Name + Journal Batch Name + Location Code (reclassification lines: Entry Type = Movement) |
| Warehouse Receipt Header | Warehouse Receipt Line | 1:N | No. |
| Warehouse Shipment Header | Warehouse Shipment Line | 1:N | No. |
| Warehouse Receipt / Shipment / Activity Line | Purchase Line / Sales Line / Transfer Line / Prod. Order Component / … | N:1 | Source Type + Source Subtype + Source No. + Source Line No. |
| Posted Whse. Receipt Header | Posted Whse. Receipt Line | 1:N | No. (Whse. Receipt No. links back to the open receipt) |
| Posted Whse. Shipment Header | Posted Whse. Shipment Line | 1:N | No. (Whse. Shipment No. links back to the open shipment) |
| Warehouse Activity Header | Warehouse Activity Line | 1:N | Type + No. (Activity Type + No. on the line) |
| Registered Whse. Activity Hdr. | Registered Whse. Activity Line | 1:N | Type + No. (Whse. Activity No. links back to the activity) |
| Whse. Internal Put-away Header / Pick Header | Whse. Internal Put-away Line / Pick Line | 1:N | No. |
| Posted Invt. Put-away Header / Posted Invt. Pick Header / Registered Invt. Movement Hdr. | their lines | 1:N | No. |
| Location | Warehouse Request | 1:N | Location Code (+ Type, Source Type, Source Subtype, Source No.) |
| Item | Transfer Line / Item Journal Line / Warehouse documents | 1:N | Item No. |
| Location | Zone | 1:N | Location Code *(v3.1.7)* |
| Zone | Bin | 1:N | Location Code + Zone Code *(v3.1.7)* |
| Bin | Bin Content | 1:N | Location Code + Bin Code *(v3.1.7)* |
| Item | Bin Content | 1:N | Item No. (+ Variant Code, Unit of Measure Code) *(v3.1.7)* |
| Invt. Document Header | Invt. Document Line | 1:N | Document Type + Document No. (Receipt or Shipment) *(v3.1.7)* |
| Invt. Receipt Header / Invt. Shipment Header | Invt. Receipt Line / Invt. Shipment Line | 1:N | Document No. *(v3.1.7)* |
| Invt. Document Header | Invt. Receipt Header / Invt. Shipment Header | 1:N | Receipt No. / Shipment No. on the posted header *(v3.1.7)* |
| Location | Warehouse Employee | 1:N | Location Code (+ User ID) *(v3.1.9)* |
| Bin Type / Warehouse Class / Special Equipment | Bin / Zone / Bin Content / Bin Template | 1:N | Bin Type Code / Warehouse Class Code / Special Equipment Code *(v3.1.9)* |
| Put-away Template Header | Put-away Template Line | 1:N | Put-away Template Code *(v3.1.9)* |
| Put-away Template Header | Item / Stockkeeping Unit / Location | 1:N | Put-away Template Code *(v3.1.9)* |
| Location (from) + Location (to) | Transfer Route | 1:1 | Transfer-from Code + Transfer-to Code; supplies In-Transit Code and shipping agent to new transfer orders *(v3.1.9)* |
| Warehouse Register | Warehouse Entry | 1:N | From Entry No. – To Entry No. *(v3.1.9)* |
| Item (+ Variant) | Lot / Serial / Package No. Information | 1:N | Item No. + Variant Code + Lot No. / Serial No. / Package No. *(v3.1.9)* |
| Warehouse Reason Code | Warehouse Activity Line | 1:N | Reason Code *(v3.1.9)* |
| Phys. Invt. Counting Period | Item / Stockkeeping Unit | 1:N | Phys Invt Counting Period Code *(v3.1.9)* |
| Whse. Worksheet Template | Whse. Worksheet Name → Whse. Worksheet Line | 1:N | Worksheet Template Name + Name + Location Code; the template type tells pick, put-away and movement worksheets apart *(v3.1.10)* |
| Whse. Pick Request / Whse. Put-away Request | Whse. Worksheet Line | 1:N | Get Warehouse Documents turns requests into worksheet lines (Whse. Document Type + No.) *(v3.1.10)* |
| Bin Creation Wksh. Template | Bin Creation Wksh. Name → Bin Creation Worksheet Line | 1:N | Worksheet Template Name + Name + Location Code; Type = Bin or Bin Content *(v3.1.10)* |
| Phys. Invt. Order Header | Phys. Invt. Order Line / Phys. Invt. Record Header / Phys. Invt. Comment Line | 1:N | Document No. / Order No. *(v3.1.10)* |
| Phys. Invt. Record Header | Phys. Invt. Record Line | 1:N | Order No. + Recording No.; the line's Order Line No. points to the order line it counts *(v3.1.10)* |
| Phys. Invt. Order Line | Exp. Invt. Order Tracking / Invt. Order Tracking | 1:N | Order No. + Order Line No. (expected and counted serial, lot and package numbers) *(v3.1.10)* |
| Pstd. Phys. Invt. Order Hdr | Pstd. Phys. Invt. Order Line / Pstd. Phys. Invt. Record Hdr → Line / Pstd. Phys. Invt. Tracking / Pstd.Exp.Invt.Order.Tracking | 1:N | No. / Order No. *(v3.1.10)* |
| Item | Phys. Inventory Ledger Entry | 1:N | Item No. (one entry per counted item and posting) *(v3.1.10)* |
| Item Journal Template | Standard Item Journal → Standard Item Journal Line | 1:N | Journal Template Name + Standard Journal Code *(v3.1.10)* |

---

## Practical Integration View

For API integration, the most valuable join paths are:

1. Customer → Sales Header → Sales Line → Posted Sales Document
2. Vendor → Purchase Header → Purchase Line → Posted Purchase Document
3. Item → Sales Line / Purchase Line → Item Ledger Entry / Value Entry / Stockkeeping Unit
4. G/L Account → G/L Entry → G/L Register
5. Dimension Set Entry → Financial / sales / purchasing / project / fixed asset entries
6. Job / Fixed Asset → Ledger entries and posting groups
7. Document header → line → posted document line
8. Customer → Ship-to Address → Sales/Service Header (delivery-address resolution) *(v3.1)*
9. Item → Routing / Production BOM → Production Order → Prod. Order Lines/Components/Routing Lines → Capacity & Item Ledger Entries *(v3.1)*
10. Customer → Service Item → Service Order (Item Lines → Lines) → Posted Service Documents, and Service Contract → Service Ledger Entries *(v3.1)*
11. Permission Set → Permission Set Permissions, and Permission Set → Permission Set Assignment → User *(v3.1.3)*
12. Resource → Time Sheet Header → Time Sheet Line → Time Sheet Detail (hours per day) → Time Sheet Posting Entry, and the archived copies once posted *(v3.1.5)*
13. Customer → Cust. Ledger Entry → Dispute Status / Reminder/Fin. Charge Entry (collections trail) *(v3.1.5)*
14. Sales / Purchase / Transfer order → Warehouse Request → Warehouse Shipment / Receipt → Warehouse Activity (pick / put-away) → posted and registered documents *(v3.1.6)*
15. Location → Transfer Order → Transfer Shipment → Transfer Receipt *(v3.1.6)*
16. Location → Zone → Bin → Bin Content → Item *(v3.1.7)*
17. Item → Item Variant / Item Reference → document line (Variant Code, Item Reference No.); Item → Lot / Serial / Package No. Information → Item Ledger Entry (tracking numbers) *(v3.1.9)*
18. Item / Value / Warehouse / Resource / Job ledger entries → their registers (one per posting run) → Source Code *(v3.1.9)*
19. No. Series → No. Series Line → the number on every document and card *(v3.1.9)*
20. Journal Template → Journal Batch → Journal Line for every journal type (general, item, warehouse, resource, project, fixed asset, FA reclassification, insurance, cost) *(v3.1.10)*
21. Phys. Invt. Order → Recordings → counted lines → posted order → Phys. Inventory Ledger Entry / Item Ledger Entry *(v3.1.10)*
22. Requisition / planning worksheet line → Planning Components and Planning Routing Lines → (carried out in BC) purchase, transfer or production order *(v3.1.10)*

## Summary

The OCPF API catalog exposes a standard Business Central transactional model in which:

- Master data such as Customer, Vendor, Item, Location, and Employee act as the backbone of transactions.
- Sales and purchase documents are header/line structures tied to their parent customer/vendor and item lines.
- Ledger and posting tables capture the financial, inventory, and cost impact of those documents.
- Dimensions and posting groups provide cross-cutting classification and posting context.
- Manufacturing (v3.1) follows the same pattern: Routings and Production BOMs are the master definitions, Production Orders are header/line documents, and Capacity/Item Ledger Entries capture the posted result.
- Service Management (v3.1) centers on the Service Item: service orders (header → item line → line), contracts, and their posted documents and ledgers all key back to Service Item No. and Customer No.

The relationship-driving fields above are the fields most often used to join these entities in API queries, reporting, and downstream integration logic.
