# Build Change Log

## v3.1.10 — Every journal type, worksheets, physical inventory orders, cost accounting (2026-12-03)

61 new pages, `APIVersion = 'v3.1'` only, object IDs **91100–91160**. The app's `idRanges` was widened from
90800–91099 to **90800–91199** (`app.json` 3.1.9.0 → 3.1.10.0; entity count 300 → 361, editable 211 → 259, read-only
89 → 102). No existing endpoint or field changed. All 61 are declarative pages over Base Application tables, keyed on
`SystemId`; no custom AL, no actions. `OCPF - API ACCESS` now grants Execute on all 361 pages.

| Page | ID | Source table | Category | Access | Fields |
|---|---|---|---|---|---|
| `ocpfWhseWorksheetTemplates` | 91100 | Whse. Worksheet Template (7328) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 6 |
| `ocpfWhseWorksheetNames` | 91101 | Whse. Worksheet Name (7327) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 6 |
| `ocpfWhseWorksheetLines` | 91102 | Whse. Worksheet Line (7326) | Warehouse & Inventory | GET / PATCH / DELETE | 46 |
| `ocpfMovementWorksheetLines` | 91103 | Whse. Worksheet Line (7326) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 46 |
| `ocpfBinCreationWkshTemplates` | 91104 | Bin Creation Wksh. Template (7336) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 6 |
| `ocpfBinCreationWkshNames` | 91105 | Bin Creation Wksh. Name (7337) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 6 |
| `ocpfBinCreationWorksheetLines` | 91106 | Bin Creation Worksheet Line (7338) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 27 |
| `ocpfBinContentWkshLines` | 91107 | Bin Creation Worksheet Line (7338) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 27 |
| `ocpfWhsePickRequests` | 91108 | Whse. Pick Request (7325) | Warehouse & Inventory | GET | 12 |
| `ocpfWhsePutAwayRequests` | 91109 | Whse. Put-away Request (7324) | Warehouse & Inventory | GET | 8 |
| `ocpfPhysInvtOrders` | 91110 | Phys. Invt. Order Header (5875) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 20 |
| `ocpfPhysInvtOrderLines` | 91111 | Phys. Invt. Order Line (5876) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 41 |
| `ocpfPhysInvtRecordings` | 91112 | Phys. Invt. Record Header (5877) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 14 |
| `ocpfPhysInvtRecordingLines` | 91113 | Phys. Invt. Record Line (5878) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 33 |
| `ocpfPhysInvtCommentLines` | 91114 | Phys. Invt. Comment Line (5883) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 8 |
| `ocpfExpInvtOrderTrackingLines` | 91115 | Exp. Invt. Order Tracking (6026) | Warehouse & Inventory | GET | 8 |
| `ocpfInvtOrderTrackingLines` | 91116 | Invt. Order Tracking (6025) | Warehouse & Inventory | GET | 11 |
| `ocpfPostedPhysInvtOrders` | 91117 | Pstd. Phys. Invt. Order Hdr (5879) | Warehouse & Inventory | GET (read replica) | 21 |
| `ocpfPostedPhysInvtOrderLines` | 91118 | Pstd. Phys. Invt. Order Line (5880) | Warehouse & Inventory | GET (read replica) | 39 |
| `ocpfPostedPhysInvtRecordings` | 91119 | Pstd. Phys. Invt. Record Hdr (5881) | Warehouse & Inventory | GET (read replica) | 13 |
| `ocpfPostedPhysInvtRecLines` | 91120 | Pstd. Phys. Invt. Record Line (5882) | Warehouse & Inventory | GET (read replica) | 26 |
| `ocpfPostedExpInvtTrackLines` | 91121 | Pstd.Exp.Invt.Order.Tracking (6027) | Warehouse & Inventory | GET (read replica) | 8 |
| `ocpfPostedPhysInvtTrackLines` | 91122 | Pstd. Phys. Invt. Tracking (5884) | Warehouse & Inventory | GET (read replica) | 16 |
| `ocpfPhysInventoryLedgerEntries` | 91123 | Phys. Inventory Ledger Entry (281) | Warehouse & Inventory | GET (read replica) | 39 |
| `ocpfReqWkshTemplates` | 91124 | Req. Wksh. Template (244) | Purchasing | GET / POST / PATCH / DELETE | 8 |
| `ocpfReqWkshNames` | 91125 | Requisition Wksh. Name (245) | Purchasing | GET / POST / PATCH / DELETE | 6 |
| `ocpfRequisitionLines` | 91126 | Requisition Line (246) | Purchasing | GET / POST / PATCH / DELETE | 119 |
| `ocpfItemChargeAssignmentsPurch` | 91127 | Item Charge Assignment (Purch) (5805) | Purchasing | GET / PATCH / DELETE | 18 |
| `ocpfItemChargeAssignmentsSales` | 91128 | Item Charge Assignment (Sales) (5809) | Sales | GET / PATCH / DELETE | 18 |
| `ocpfPlanningComponents` | 91129 | Planning Component (99000829) | Manufacturing | GET / POST / PATCH / DELETE | 56 |
| `ocpfPlanningRoutingLines` | 91130 | Planning Routing Line (99000830) | Manufacturing | GET / POST / PATCH / DELETE | 52 |
| `ocpfStandardCostWkshNames` | 91131 | Standard Cost Worksheet Name (5840) | Manufacturing | GET / POST / PATCH / DELETE | 3 |
| `ocpfStandardCostWorksheetLines` | 91132 | Standard Cost Worksheet (5841) | Manufacturing | GET / POST / PATCH / DELETE | 33 |
| `ocpfStandardItemJournals` | 91133 | Standard Item Journal (752) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 4 |
| `ocpfStandardItemJournalLines` | 91134 | Standard Item Journal Line (753) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 51 |
| `ocpfResourceJournalTemplates` | 91135 | Res. Journal Template (206) | Master Data | GET / POST / PATCH / DELETE | 16 |
| `ocpfResourceJournalBatches` | 91136 | Res. Journal Batch (236) | Master Data | GET / POST / PATCH / DELETE | 8 |
| `ocpfResourceJournalLines` | 91137 | Res. Journal Line (207) | Master Data | GET / POST / PATCH / DELETE | 42 |
| `ocpfProjectJournalTemplates` | 91138 | Job Journal Template (209) | Projects & Assets | GET / POST / PATCH / DELETE | 16 |
| `ocpfProjectJournalBatches` | 91139 | Job Journal Batch (237) | Projects & Assets | GET / POST / PATCH / DELETE | 8 |
| `ocpfProjectJournalLines` | 91140 | Job Journal Line (210) | Projects & Assets | GET / POST / PATCH / DELETE | 90 |
| `ocpfFaJournalTemplates` | 91141 | FA Journal Template (5619) | Projects & Assets | GET / POST / PATCH / DELETE | 18 |
| `ocpfFaJournalBatches` | 91142 | FA Journal Batch (5620) | Projects & Assets | GET / POST / PATCH / DELETE | 8 |
| `ocpfFaJournalLines` | 91143 | FA Journal Line (5621) | Projects & Assets | GET / POST / PATCH / DELETE | 41 |
| `ocpfFaReclassJournalTemplates` | 91144 | FA Reclass. Journal Template (5622) | Projects & Assets | GET / POST / PATCH / DELETE | 6 |
| `ocpfFaReclassJournalBatches` | 91145 | FA Reclass. Journal Batch (5623) | Projects & Assets | GET / POST / PATCH / DELETE | 4 |
| `ocpfFaReclassJournalLines` | 91146 | FA Reclass. Journal Line (5624) | Projects & Assets | GET / POST / PATCH / DELETE | 22 |
| `ocpfInsurancePolicies` | 91147 | Insurance (5628) | Projects & Assets | GET / POST / PATCH / DELETE | 23 |
| `ocpfInsuranceJournalTemplates` | 91148 | Insurance Journal Template (5633) | Projects & Assets | GET / POST / PATCH / DELETE | 15 |
| `ocpfInsuranceJournalBatches` | 91149 | Insurance Journal Batch (5634) | Projects & Assets | GET / POST / PATCH / DELETE | 7 |
| `ocpfInsuranceJournalLines` | 91150 | Insurance Journal Line (5635) | Projects & Assets | GET / POST / PATCH / DELETE | 21 |
| `ocpfStandardGeneralJournals` | 91151 | Standard General Journal (750) | Projects & Assets | GET / POST / PATCH / DELETE | 4 |
| `ocpfStandardGenJournalLines` | 91152 | Standard General Journal Line (751) | Projects & Assets | GET / POST / PATCH / DELETE | 76 |
| `ocpfPostedGenJournalBatches` | 91153 | Posted Gen. Journal Batch (182) | Projects & Assets | GET (read replica) | 15 |
| `ocpfPostedGenJournalLines` | 91154 | Posted Gen. Journal Line (181) | Projects & Assets | GET (read replica) | 191 |
| `ocpfCostTypes` | 91155 | Cost Type (1103) | Core Financial | GET / POST / PATCH / DELETE | 35 |
| `ocpfCostCenters` | 91156 | Cost Center (1112) | Core Financial | GET / POST / PATCH / DELETE | 18 |
| `ocpfCostObjects` | 91157 | Cost Object (1113) | Core Financial | GET / POST / PATCH / DELETE | 15 |
| `ocpfCostJournalTemplates` | 91158 | Cost Journal Template (1100) | Core Financial | GET / POST / PATCH / DELETE | 7 |
| `ocpfCostJournalBatches` | 91159 | Cost Journal Batch (1102) | Core Financial | GET / POST / PATCH / DELETE | 9 |
| `ocpfCostJournalLines` | 91160 | Cost Journal Line (1101) | Core Financial | GET / POST / PATCH / DELETE | 29 |

Purpose: close the remaining gaps around inventory and journals in one release. Requested: warehouse worksheets (pick
and movement), requisition and planning worksheets, item charge assignment, the standard cost worksheet, and physical
inventory orders and recordings; then every journal type that had no endpoint (resource, project, fixed asset, FA
reclassification, insurance and cost journals, standard journals, posted general journals). Added with them: put-away
worksheets (same table as pick), bin creation worksheets, pick/put-away requests, the posted physical inventory documents and
tracking, the Phys. Inventory Ledger Entry, planning components and routing lines, and the master tables the new journals
point to (Insurance, Cost Type, Cost Center, Cost Object).

Design notes / limitations:
- **Each page allows what Business Central's own page allows.**
  - `ocpfWhseWorksheetLines` (pick and put-away worksheet lines, every line except movement lines) and the two item charge
    assignment pages have `InsertAllowed = false`: BC creates these lines with Get Warehouse Documents and the Get …
    Lines functions.
  - On those pages the item, variant, description, unit of measure (and from-unit of measure), quantity, zones and bins
    of worksheet lines are locked, as are the applies-to fields, item, item charge, unit cost and amounts of assignments.
    BC's pages lock or hide them, and *Create Pick* / posting trust them.
  - `ocpfMovementWorksheetLines` is the movement worksheet: a view on Whse. Document Type = Whse. Mov.-Worksheet, insertable.
  - The bin creation worksheet is split by Type into `ocpfBinCreationWorksheetLines` and `ocpfBinContentWkshLines`,
    with the bin content page locking bin type, warehouse class and ranking as BC's page does.
- **Locked because posting trusts fields BC's pages don't show:**
  - the posting groups on `ocpfPhysInvtOrderLines`;
  - `postingNo` on `ocpfPhysInvtOrders`;
  - `jobPostingOnly`, `ledgerEntryType` and `ledgerEntryNo` on `ocpfProjectJournalLines`;
  - `faPostingGroup` on `ocpfFaJournalLines`.
- **Unlocked because BC fills them only in page code**, which an API POST does not run (as on BC's Bins page in 3.1.7):
  - the key fields `locationCode` / `lineNo` on movement worksheet lines;
  - `journalTemplateName` / `lineNo` on standard journal lines;
  - `journalTemplateName` on standard item journals;
  - `worksheetTemplateName` on planning routing lines.
- **Field order, found in review** (API pages validate in control order). The fixes follow BC's own pages:
  - movement worksheet lines;
  - project journal lines;
  - requisition lines;
  - standard general and item journal lines;
  - physical inventory order and recording lines (`itemReferenceNo` right after `itemNo`);
  - planning routing lines;
  - physical inventory orders (shortcut dimensions after location).
- **Read-only** (13), served from the read replica (`DataAccessIntent = ReadOnly`) where the rows never change after
  posting (9):
  - the pick and put-away requests;
  - the expected and counted order tracking;
  - the posted physical inventory documents and tracking;
  - the Phys. Inventory Ledger Entry;
  - posted general journal batches and lines.
- **Stays in BC:** Calculate Lines, Make New Recording, Finish, Post, Calculate Plan, Carry Out Action Message, Get
  Warehouse Documents, Create Pick/Movement, Suggest/Implement Standard Cost, Suggest Item Charge Assignment. The API has no actions.
- **Documented, not changed:**
  - BC's journal and worksheet pages fill line numbers, posting dates, document numbers and source codes on new lines;
    API clients send them.
  - `sourceCode` is not editable in BC on resource, project and standard journal lines, so lines created through the
    API post without one.
  - Resource and project journal lines can reference a time sheet line, as in BC.
- Tests: ATS codeunits 50124–50127 (worksheet views and locks, recording lines and item charge assignment locks, journal
  templates/batches and cost types created via the API, the 13 read-only pages); manual tests GT-28 to GT-30 and RT-15
  in UserTestScript.md.

---

## v3.1.9 — Warehouse setup, item variants and tracking, lookup tables (2026-12-03)

42 new pages, `APIVersion = 'v3.1'` only, object IDs **91075–91099, 90825–90829, 90861–90869 and 90927–90929**
(`app.json` 3.1.8.0 → 3.1.9.0; entity count 258 → 300, editable 173 → 211, read-only 85 → 89). No existing endpoint
or field changed. All 42 are declarative pages over Base Application and Business Foundation tables, keyed on
`SystemId`; no custom AL. `OCPF - API ACCESS` now grants Execute on all 300 pages.

| Page | ID | Source table | Category | Access | Fields |
|---|---|---|---|---|---|
| `ocpfWarehouseEmployees` | 91075 | Warehouse Employee (7301) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 5 |
| `ocpfBinTypes` | 91076 | Bin Type (7303) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 7 |
| `ocpfWarehouseClasses` | 91077 | Warehouse Class (7304) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 3 |
| `ocpfSpecialEquipment` | 91078 | Special Equipment (7305) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 3 |
| `ocpfBinTemplates` | 91079 | Bin Template (7335) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 14 |
| `ocpfPutAwayTemplates` | 91080 | Put-away Template Header (7307) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 3 |
| `ocpfPutAwayTemplateLines` | 91081 | Put-away Template Line (7308) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 10 |
| `ocpfTransferRoutes` | 91082 | Transfer Route (5742) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 6 |
| `ocpfWarehouseRegisters` | 91083 | Warehouse Register (7313) | Warehouse & Inventory | GET (read replica) | 9 |
| `ocpfLotNumbers` | 91084 | Lot No. Information (6505) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 14 |
| `ocpfSerialNumbers` | 91085 | Serial No. Information (6504) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 12 |
| `ocpfPackageNumbers` | 91086 | Package No. Information (6515) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 14 |
| `ocpfWhseReasonCodes` | 91087 | Warehouse Reason Code (7389) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 3 |
| `ocpfPhysInvtCountingPeriods` | 91088 | Phys. Invt. Counting Period (7381) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 4 |
| `ocpfItemVariants` | 91089 | Item Variant (5401) | Master Data | GET / POST / PATCH / DELETE | 11 |
| `ocpfItemReferences` | 91090 | Item Reference (5777) | Master Data | GET / POST / PATCH / DELETE | 11 |
| `ocpfItemSubstitutions` | 91091 | Item Substitution (5715) | Master Data | GET / POST / PATCH / DELETE | 16 |
| `ocpfManufacturers` | 91092 | Manufacturer (5720) | Master Data | GET / POST / PATCH / DELETE | 3 |
| `ocpfItemDiscountGroups` | 91093 | Item Discount Group (341) | Master Data | GET / POST / PATCH / DELETE | 3 |
| `ocpfCustomerPriceGroups` | 91094 | Customer Price Group (6) | Master Data | GET / POST / PATCH / DELETE | 9 |
| `ocpfCustomerDiscountGroups` | 91095 | Customer Discount Group (340) | Master Data | GET / POST / PATCH / DELETE | 3 |
| `ocpfPurchasingCodes` | 91096 | Purchasing (5721) | Master Data | GET / POST / PATCH / DELETE | 5 |
| `ocpfResponsibilityCenters` | 91097 | Responsibility Center (5714) | Master Data | GET / POST / PATCH / DELETE | 20 |
| `ocpfShippingAgents` | 91098 | Shipping Agent (291) | Master Data | GET / POST / PATCH / DELETE | 5 |
| `ocpfShippingAgentServices` | 91099 | Shipping Agent Services (5790) | Master Data | GET / POST / PATCH / DELETE | 6 |
| `ocpfTariffNumbers` | 90825 | Tariff Number (260) | Master Data | GET / POST / PATCH / DELETE | 4 |
| `ocpfTransactionTypes` | 90826 | Transaction Type (258) | Master Data | GET / POST / PATCH / DELETE | 3 |
| `ocpfTransportMethods` | 90827 | Transport Method (259) | Master Data | GET / POST / PATCH / DELETE | 3 |
| `ocpfEntryExitPoints` | 90828 | Entry/Exit Point (282) | Master Data | GET / POST / PATCH / DELETE | 3 |
| `ocpfAreas` | 90829 | Area (284) | Master Data | GET / POST / PATCH / DELETE | 3 |
| `ocpfTransactionSpecifications` | 90861 | Transaction Specification (285) | Master Data | GET / POST / PATCH / DELETE | 3 |
| `ocpfWorkTypes` | 90862 | Work Type (200) | Master Data | GET / POST / PATCH / DELETE | 4 |
| `ocpfCausesOfAbsence` | 90863 | Cause of Absence (5206) | Master Data | GET / POST / PATCH / DELETE | 9 |
| `ocpfItemRegisters` | 90864 | Item Register (46) | Master Data | GET (read replica) | 16 |
| `ocpfResourceRegisters` | 90865 | Resource Register (240) | Master Data | GET (read replica) | 9 |
| `ocpfProjectRegisters` | 90866 | Job Register (241) | Projects & Assets | GET (read replica) | 9 |
| `ocpfNoSeries` | 90867 | No. Series (308) | System & Setup | GET / POST / PATCH / DELETE | 6 |
| `ocpfNoSeriesLines` | 90868 | No. Series Line (309) | System & Setup | GET / POST / PATCH / DELETE | 14 |
| `ocpfSourceCodes` | 90869 | Source Code (230) | System & Setup | GET / POST / PATCH / DELETE | 3 |
| `ocpfReasonCodes` | 90927 | Reason Code (231) | System & Setup | GET / POST / PATCH / DELETE | 3 |
| `ocpfReturnReasons` | 90928 | Return Reason (6635) | System & Setup | GET / POST / PATCH / DELETE | 5 |
| `ocpfOverReceiptCodes` | 90929 | Over-Receipt Code (8510) | Purchasing | GET / POST / PATCH / DELETE | 6 |

Purpose: one release for the lookup tables that existing entities point to but that had no endpoint. The candidates
were found by listing every table relation on the fields of the 258 existing pages and keeping the tables with no page:
No. Series (referenced by 90 exposed tables), Item Variant (62), Reason Code (41), Source Code and Responsibility
Center (35), the Intrastat code tables (34 each), Shipping Agent (28), and so on. Bin Type and Warehouse Employee
were requested; the other warehouse setup lists, registers and lot/serial/package information complete the warehouse surface.

Design notes / limitations:
- **Each page allows what Business Central's own page allows.** Every new page except the four registers is a fully
  editable list, as BC's list pages are. `ocpfWarehouseEmployees` is editable (as on BC's Warehouse Employees page):
  it only controls which locations a user works at, unlike User Setup, which stays read-only.
- **Registers** (`ocpfWarehouseRegisters`, `ocpfItemRegisters`, `ocpfResourceRegisters`, `ocpfProjectRegisters`) are
  read-only with `DataAccessIntent = ReadOnly`; BC writes them only when it posts.
- **Field order, found in review:** `ocpfNoSeriesLines` puts `implementation` before `lastNoUsed` (switching a line to
  Sequence re-seeds it and clears Last No. Used, so the other order lost a migrated last number and restarted the
  series). `ocpfItemSubstitutions` puts `substituteType` right after `no` (validating it clears Variant Code,
  Substitute No. and Description).
- Documented, not changed: Sequence number series lines read `lastNoUsed` blank (BC keeps it in a database sequence);
  deleting an interchangeable item substitution needs `interchangeable` set to false first (BC asks for confirmation);
  a responsibility center's global dimension codes must be PATCHed after the POST; `expiredInventory` on lot/serial/
  package information depends on `dateFilter`; re-sending `default: true` on the current default over-receipt code can fail.
- **The app's object ID range (90800–91099) is now full.** Adding entities in a later release first needs a wider range.
- Tests: ATS codeunits 50120–50123 (warehouse setup lists, item variants and tracking, number series and codes, register
  pages read-only); manual tests GT-25 to GT-27 and RT-14 in UserTestScript.md.

---

## v3.1.8 — Permission sets renamed: `OCPF - API ACCESS` (2026-12-03)

Non-breaking. No API page changed (258 pages, same IDs and fields); `app.json` 3.1.7.0 → 3.1.8.0.

| Object | Role ID | Caption | Contents |
|---|---|---|---|
| permissionset 90952 (new) | `OCPF - API ACCESS` | OCPF APIs - API page access | `X` on all 258 API pages |
| permissionset 90950 | `OCPF - READ` | Deprecated: use API ACCESS | `IncludedPermissionSets = "OCPF - API ACCESS"` only |
| permissionset 90951 | `OCPF - READ/WRITE` | Deprecated: use API ACCESS | `IncludedPermissionSets = "OCPF - API ACCESS"` only |

- **Why a new set instead of renaming.** A permission set's name is its Role ID, and user and security-group
  assignments (`Access Control`) reference it. Renaming `OCPF - READ` / `OCPF - READ/WRITE` would have left
  every existing assignment pointing at a set that no longer exists, and the app has no upgrade code to move
  them. The old sets stay assignable and include the new one, so assigned users keep exactly the access they
  had (the old sets always granted the same `X` on every page).
- The old sets will be removed in a future major version; move assignments to `OCPF - API ACCESS` before then.
- Captions are kept within 30 characters (the length of a permission set name in BC).
- Docs updated: README, Documentation.md (*Permission sets — what they do and what they don't*), UserTestScript
  (GT-13 uses `OCPF - API ACCESS`; new GT-24 checks that existing assignments survive the upgrade), and
  bcapi.ai (Getting Started, home page, FAQ). Also removed a leftover fragment of the old GT-13 that the
  previous documentation correction had left in UserTestScript.md.
- **Build:** compiles clean (only the two pre-existing `AL0432` warnings). The package was checked: 258 pages
  with the same IDs as 3.1.7, no codeunits, `OCPF - API ACCESS` holds 258 page permissions, and the two old
  sets hold none of their own and include `OCPF - API ACCESS`.

---

## Documentation correction — permission sets (2026-12-03)

No code change; app version stays 3.1.7.0. Earlier documentation said `OCPF - READ` gives GET only and
`OCPF - READ/WRITE` adds POST, PATCH and DELETE. That is not what they do. Both sets contain only Execute
(`X`) permission on the API page objects — the only permission a page object has — and no table permissions;
`OCPF - READ/WRITE` includes `OCPF - READ`, which already covers every page, so the two grant the same access.
Whether a caller can write is decided by the endpoint (read-only pages, no-insert/no-delete pages, locked
fields) and by the caller's permissions on the underlying tables. README.md, Documentation.md (new section
*Permission sets — what they do and what they don't*), UserTestScript.md (GT-13 rewritten) and bcapi.ai
(Getting Started, home page) now say so. The permission-set objects themselves are unchanged; their captions
("Read Access", "Read/Write Access") still describe the intended use.

---

## v3.1.7 — Bins, zones, bin contents, inventory documents, user setup (2026-12-03)

12 new pages, `APIVersion = 'v3.1'` only, object IDs **91063–91074** (`app.json` 3.1.6.0 → 3.1.7.0;
entity count 246 → 258, editable 166 → 173, read-only 80 → 85). No endpoint or field was added to or removed from an
existing entity; five 3.1.6 entities have their key fields moved first (see below).
All twelve are declarative pages over Base Application tables, keyed on `SystemId`; no custom AL.

| Page | ID | Source table | Category | Access | Fields |
|---|---|---|---|---|---|
| `ocpfZones` | 91063 | Zone (7300) | Warehouse & Inventory | GET / PATCH / DELETE | 9 |
| `ocpfBins` | 91064 | Bin (7354) | Warehouse & Inventory | GET / PATCH / DELETE | 19 |
| `ocpfBinContents` | 91065 | Bin Content (7302) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 34 |
| `ocpfInvtReceipts` | 91066 | Invt. Document Header (5850) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 24 |
| `ocpfInvtReceiptLines` | 91067 | Invt. Document Line (5851) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 55 |
| `ocpfInvtShipments` | 91068 | Invt. Document Header (5850) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 24 |
| `ocpfInvtShipmentLines` | 91069 | Invt. Document Line (5851) | Warehouse & Inventory | GET / POST / PATCH / DELETE | 55 |
| `ocpfPostedInvtReceipts` | 91070 | Invt. Receipt Header (5852) | Warehouse & Inventory | GET (read replica) | 21 |
| `ocpfPostedInvtReceiptLines` | 91071 | Invt. Receipt Line (5853) | Warehouse & Inventory | GET (read replica) | 48 |
| `ocpfPostedInvtShipments` | 91072 | Invt. Shipment Header (5854) | Warehouse & Inventory | GET (read replica) | 21 |
| `ocpfPostedInvtShipmentLines` | 91073 | Invt. Shipment Line (5855) | Warehouse & Inventory | GET (read replica) | 48 |
| `ocpfUserSetup` | 91074 | User Setup (91) | System & Setup | GET | 31 |

Purpose: complete the warehouse surface added in 3.1.6 with the bin structure and bin contents, add the
inventory receipt and shipment documents (item movements without a purchase or sale), and expose per-user
posting and approval settings.

Design notes / limitations:
- **Each page allows what Business Central's own pages allow**, as in 3.1.6:
  - `ocpfZones` and `ocpfBins` reject POST (`InsertAllowed = false`). BC creates zones and bins from the
    location card, which supplies the location; `Location Code` is `Editable = false` on the tables, so an
    API insert could not set it. PATCH and DELETE work. A bin's `Zone Code` is locked on the table but
    BC's Bins page sets `Editable = true` on it, and so does `ocpfBins`.
  - `ocpfInvtReceipts` / `ocpfInvtShipments` lock `status` (BC's pages lock it; Release/Reopen are actions)
    and `postingNo` (not shown on BC's pages; Invt. Doc.-Post Receipt/Shipment uses it as the posted document
    number instead of the number series) with `Editable = false` on the control.
  - `ocpfInvtReceiptLines` / `ocpfInvtShipmentLines` lock `locationCode`, `postingDate`, `documentDate`,
    `postingNoSeries`, `genBusPostingGroup` and `genProdPostingGroup`: BC's subforms do not show them, and
    posting takes the location and dates from the header while writing the line values to the posted line.
  - On a header POST, BC's insert trigger resets `postingDate` / `documentDate` to the work date and rewrites
    `postingDescription`; send other values in a PATCH afterwards. Bin content created for a cross-dock bin
    needs `crossDockBin` sent explicitly (BC's page fills it from the bin).
- **Inventory documents are views by Document Type.** `ocpfInvtReceipts` / `ocpfInvtReceiptLines` filter the
  Invt. Document Header/Line tables on `Document Type = Receipt`, `ocpfInvtShipments` /
  `ocpfInvtShipmentLines` on `Shipment` — the same pattern as the sales and purchase document pages. Rows
  created through a view get that document type automatically. Posting stays in BC.
- **`ocpfUserSetup` is read-only.** User Setup controls what a user may post and approve (posting date ranges,
  posting policies, approval limits, approval administrator). OCPF's permission sets cannot separate read from
  write on an API page — page objects only carry Execute permission, and writes are governed by the caller's
  table permissions, which D365 AUTOMATION grants for User Setup — so the page itself refuses writes. BC's
  page also hides external users on SaaS; this endpoint returns every row.
- **Key fields first.** API pages validate fields in page order. On `ocpfInvtReceiptLines` /
  `ocpfInvtShipmentLines` and on the 3.1.6 pages `ocpfItemJournalLines`, `ocpfItemReclassJournalLines`,
  `ocpfWhseJournalBatches`, `ocpfWhseJournalLines` and `ocpfWhseReclassJournalLines`, a key field came after
  fields whose validation looks up the parent record (e.g. `Item No.` on an inventory document line needs
  `Document No.`), so a POST could fail. Key fields now come first on every generated page; the field set is
  unchanged.
- **Every W1 field is exposed.** Localization fields left out: `FA No.`, `FA Entry No.` and
  `Depreciation Book Code` (IDs 12450–12452) on Invt. Document Line and Invt. Shipment Line.
- Permission sets: all 12 pages added to `OCPF - READ` (now 258); the 7 editable pages added to
  `OCPF - READ/WRITE` (now 173). The four posted pages set `DataAccessIntent = ReadOnly` (77 pages in total).
- **Build:** compiles clean against BC 27.5 symbols (only the two pre-existing `AL0432` warnings). Every new
  page — and the 39 pages of 3.1.6 again — was checked against the Base Application symbols (fields and their
  order, `SourceTableView`, `InsertAllowed`, locked and unlocked controls, `DataAccessIntent`).

---

## v3.1.6 — Warehouse & Inventory category (2026-12-03)

New API group **`ocpf_warehouseAndInventory`** — 39 pages, `APIVersion = 'v3.1'` only, object IDs **91024–91062**
(`app.json` 3.1.5.0 → 3.1.6.0; entity count 207 → 246, editable 146 → 166, read-only 61 → 80).
No existing endpoint or field changed. All 39 are declarative pages over Base Application tables, keyed on
`SystemId`; no custom AL.

| Page | ID | Source table | Access | Fields |
|---|---|---|---|---|
| `ocpfTransferOrders` | 91024 | Transfer Header (5740) | GET / POST / PATCH / DELETE | 56 |
| `ocpfTransferOrderLines` | 91025 | Transfer Line (5741) | GET / POST / PATCH / DELETE | 63 |
| `ocpfPostedTransferShipments` | 91026 | Transfer Shipment Header (5744) | GET (read replica) | 44 |
| `ocpfPostedTransferShptLines` | 91027 | Transfer Shipment Line (5745) | GET (read replica) | 35 |
| `ocpfPostedTransferReceipts` | 91028 | Transfer Receipt Header (5746) | GET (read replica) | 44 |
| `ocpfPostedTransferReceiptLines` | 91029 | Transfer Receipt Line (5747) | GET (read replica) | 32 |
| `ocpfPostedDirectTransfers` | 91030 | Direct Trans. Header (5856) | GET (read replica) | 31 |
| `ocpfPostedDirectTransferLines` | 91031 | Direct Trans. Line (5857) | GET (read replica) | 30 |
| `ocpfItemJournalTemplates` | 91032 | Item Journal Template (82) | GET / POST / PATCH / DELETE | 19 |
| `ocpfItemJournalBatches` | 91033 | Item Journal Batch (233) | GET / POST / PATCH / DELETE | 10 |
| `ocpfItemJournalLines` | 91034 | Item Journal Line (83) | GET / POST / PATCH / DELETE | 170 |
| `ocpfItemReclassJournalLines` | 91035 | Item Journal Line (83) | GET / POST / PATCH / DELETE | 170 |
| `ocpfWhseJournalTemplates` | 91036 | Warehouse Journal Template (7309) | GET / POST / PATCH / DELETE | 16 |
| `ocpfWhseJournalBatches` | 91037 | Warehouse Journal Batch (7310) | GET / POST / PATCH / DELETE | 10 |
| `ocpfWhseJournalLines` | 91038 | Warehouse Journal Line (7311) | GET / POST / PATCH / DELETE | 58 |
| `ocpfWhseReclassJournalLines` | 91039 | Warehouse Journal Line (7311) | GET / POST / PATCH / DELETE | 58 |
| `ocpfWarehouseReceipts` | 91040 | Warehouse Receipt Header (7316) | GET / POST / PATCH / DELETE | 20 |
| `ocpfWarehouseReceiptLines` | 91041 | Warehouse Receipt Line (7317) | GET / PATCH / DELETE | 42 |
| `ocpfPostedWhseReceipts` | 91042 | Posted Whse. Receipt Header (7318) | GET (read replica) | 14 |
| `ocpfPostedWhseReceiptLines` | 91043 | Posted Whse. Receipt Line (7319) | GET (read replica) | 44 |
| `ocpfWarehouseShipments` | 91044 | Warehouse Shipment Header (7320) | GET / POST / PATCH / DELETE | 24 |
| `ocpfWarehouseShipmentLines` | 91045 | Warehouse Shipment Line (7321) | GET / PATCH | 45 |
| `ocpfPostedWhseShipments` | 91046 | Posted Whse. Shipment Header (7322) | GET (read replica) | 17 |
| `ocpfPostedWhseShipmentLines` | 91047 | Posted Whse. Shipment Line (7323) | GET (read replica) | 32 |
| `ocpfWarehouseActivityHeaders` | 91048 | Warehouse Activity Header (5766) | GET / PATCH / DELETE | 34 |
| `ocpfWarehouseActivityLines` | 91049 | Warehouse Activity Line (5767) | GET / PATCH / DELETE | 65 |
| `ocpfRegWhseActivityHeaders` | 91050 | Registered Whse. Activity Hdr. (5772) | GET (read replica) | 13 |
| `ocpfRegWhseActivityLines` | 91051 | Registered Whse. Activity Line (5773) | GET (read replica) | 44 |
| `ocpfWhseInternalPutAways` | 91052 | Whse. Internal Put-away Header (7331) | GET / POST / PATCH / DELETE | 14 |
| `ocpfWhseInternalPutAwayLines` | 91053 | Whse. Internal Put-away Line (7332) | GET / POST / PATCH / DELETE | 26 |
| `ocpfWhseInternalPicks` | 91054 | Whse. Internal Pick Header (7333) | GET / POST / PATCH / DELETE | 14 |
| `ocpfWhseInternalPickLines` | 91055 | Whse. Internal Pick Line (7334) | GET / POST / PATCH / DELETE | 26 |
| `ocpfPostedInvtPutAways` | 91056 | Posted Invt. Put-away Header (7340) | GET (read replica) | 21 |
| `ocpfPostedInvtPutAwayLines` | 91057 | Posted Invt. Put-away Line (7341) | GET (read replica) | 37 |
| `ocpfPostedInvtPicks` | 91058 | Posted Invt. Pick Header (7342) | GET (read replica) | 21 |
| `ocpfPostedInvtPickLines` | 91059 | Posted Invt. Pick Line (7343) | GET (read replica) | 37 |
| `ocpfRegInvtMovements` | 91060 | Registered Invt. Movement Hdr. (7344) | GET (read replica) | 21 |
| `ocpfRegInvtMovementLines` | 91061 | Registered Invt. Movement Line (7345) | GET (read replica) | 37 |
| `ocpfWarehouseRequests` | 91062 | Warehouse Request (5765) | GET | 19 |

Purpose: let integrations, scanners and agents work with inventory movement end to end — create and maintain
transfer orders and item and warehouse journal lines, follow warehouse receipts, shipments, put-aways and picks,
set the quantities a warehouse worker handles, and read every posted and registered warehouse document.

Design notes / limitations:
- **Each page allows what Business Central's own pages allow.** Warehouse activities and receipt, shipment and
  activity lines are created only by BC actions (Get Source Documents, Create Whse. Receipt/Shipment, Create
  Put-away, Create Pick, …), and BC's pages set `InsertAllowed = false`; the API pages do the same.
  `ocpfWarehouseShipmentLines` also sets `DeleteAllowed = false`, because BC's shipment subform runs a
  direct-transfer check in page code when a line is deleted. BC locks source and identity fields on the tables.
- **Fields BC protects only in page code are locked on the API page** (`Editable = false` on the control) — a
  first for this catalog, found in review against BC's posting code:
  - `ocpfWarehouseReceipts`: `createPostedHeader`, `receivingNo`, `lastReceivingNo`; `ocpfWarehouseShipments`:
    `createPostedHeader`, `shippingNo`, `lastShippingNo`. Whse.-Post Receipt/Shipment reuse an existing posted
    document when these are set, so a write could append lines to an old posted receipt or shipment.
  - `ocpfWarehouseActivityHeaders`: `registeringNo`, `lastRegisteringNo` (override the number series).
  - `ocpfWarehouseActivityLines`: `breakbulkNo`, `originalBreakbulk`, `breakbulk`, `quantity`.
  - `ocpfItemJournalLines` / `ocpfItemReclassJournalLines`: `valueEntryType`, `correction`, `adjustment`,
    `appliesToValueEntry`, `warehouseAdjustment` and the single-level / rolled-up cost fields — set by BC's cost
    adjustment; Item Jnl.-Check Line skips the location and negative-transfer checks when they are set.
  - `ocpfTransferOrderLines`: `derivedFromLineNo`, `directTransfer`.
  Documentation.md marks them "— locked by this API".
- **Known limits, documented rather than enforced:** `directTransfer` and `shipmentMethodCode` on a transfer
  header are not status-checked by the table (BC's page locks them once the order is released or shipped);
  bins/zones on activity lines are writable on every line, where BC's pages allow them only on place lines that
  are not breakbulk; API pages are not filtered by warehouse employee, unlike BC's receipt, shipment and pick
  pages.
- **Transfer orders and journals are editable**, like sales orders and general journals. BC's table triggers
  reject changes on a released transfer order to the locations, dates, shipping agent and handling times, and
  line items and quantities (`TestStatusOpen`). Releasing, shipping, receiving, posting and registering stay in BC.
- **Reclassification views.** `ocpfItemReclassJournalLines` is `Item Journal Line` filtered on
  `Entry Type = Transfer`; `ocpfWhseReclassJournalLines` is `Warehouse Journal Line` filtered on
  `Entry Type = Movement`. Lines created through them get that entry type automatically. The same lines also
  appear in `ocpfItemJournalLines` / `ocpfWhseJournalLines`. The views filter on the entry type only, not on
  the journal template's type.
- **One activity entity for six document types.** `ocpfWarehouseActivityHeaders` / `Lines` cover warehouse and
  inventory put-aways, picks and movements; filter on `type` / `activityType`.
- **Every W1 field is exposed**, including the fields table extensions add to Item Journal Line (manufacturing,
  service). Localization fields (IDs 10000–29999) are left out: 62 fields on transfer headers, lines and
  shipments, almost all of them the Mexican CFDI / SAT electronic-invoicing and Carta Porte (transport) fields.
- 18 read-only pages set `DataAccessIntent = ReadOnly` (73 pages in total now do). `ocpfWarehouseRequests`
  does not: its rows change as source documents are released and handled. Posted warehouse receipt lines
  update their put-away status later, so they can lag a few seconds on the replica.
- Object names follow BC's abbreviations where the full name exceeds AL's 30-character limit:
  `ocpfPostedTransferShptLines`, and `Reg` for registered documents (`ocpfRegWhseActivityHeaders`,
  `ocpfRegInvtMovements`, …).
- Permission sets: all 39 pages added to `OCPF - READ` (now 246); the 20 editable pages added to
  `OCPF - READ/WRITE` (now 166).
- **Build:** compiles clean against BC 27.5 symbols (only the two pre-existing `AL0432` warnings). Every new
  page was checked against the Base Application symbols: each exposed control maps to a real field, no
  localization or obsolete field is exposed, no other field is missing, and the page properties
  (editability, `InsertAllowed`, `DeleteAllowed`, locked controls, `DataAccessIntent`, `SourceTableView`) are as
  listed above. Also fixed: the `Source Table View` rows of the 20 sales and purchase document entities in
  Documentation.md were missing a closing parenthesis.

---

## v3.1.5 — Time sheets, module setup tables, dispute statuses, reminder entries (2026-12-03)

20 new pages, `APIVersion = 'v3.1'` only, object IDs **91004–91023** (`app.json` 3.1.4.0 → 3.1.5.0;
entity count 187 → 207, editable 135 → 146, read-only 52 → 61). No existing endpoint or field changed.
All twenty are plain declarative pages over Base Application tables, keyed on `SystemId`; no custom AL.

| Page | ID | Source table | Category | Access | Fields |
|---|---|---|---|---|---|
| `ocpfDisputeStatuses` | 91004 | Dispute Status (142) | Core Financial | GET / POST / PATCH / DELETE | 4 |
| `ocpfInventorySetup` | 91005 | Inventory Setup (313) | Master Data | GET / POST / PATCH / DELETE | 55 |
| `ocpfResourcesSetup` | 91006 | Resources Setup (314) | Master Data | GET / POST / PATCH / DELETE | 8 |
| `ocpfHumanResourcesSetup` | 91007 | Human Resources Setup (5218) | Master Data | GET / POST / PATCH / DELETE | 7 |
| `ocpfMarketingSetup` | 91008 | Marketing Setup (5079) | Master Data | GET / POST / PATCH / DELETE | 37 |
| `ocpfSalesReceivablesSetup` | 91009 | Sales & Receivables Setup (311) | Sales | GET / POST / PATCH / DELETE | 91 |
| `ocpfPurchasesPayablesSetup` | 91010 | Purchases & Payables Setup (312) | Purchasing | GET / POST / PATCH / DELETE | 69 |
| `ocpfProjectsSetup` | 91011 | Jobs Setup (315) | Projects & Assets | GET / POST / PATCH / DELETE | 17 |
| `ocpfFaSetup` | 91012 | FA Setup (5603) | Projects & Assets | GET / POST / PATCH / DELETE | 10 |
| `ocpfTimeSheetHeaders` | 91013 | Time Sheet Header (950) | Projects & Assets | GET | 29 |
| `ocpfTimeSheetLines` | 91014 | Time Sheet Line (951) | Projects & Assets | GET | 24 |
| `ocpfTimeSheetDetails` | 91015 | Time Sheet Detail (952) | Projects & Assets | GET | 20 |
| `ocpfTimeSheetCommentLines` | 91016 | Time Sheet Comment Line (953) | Projects & Assets | GET / POST / PATCH / DELETE | 7 |
| `ocpfTimeSheetPostingEntries` | 91017 | Time Sheet Posting Entry (958) | Projects & Assets | GET (read replica) | 9 |
| `ocpfTimeSheetHeaderArchives` | 91018 | Time Sheet Header Archive (954) | Projects & Assets | GET (read replica) | 17 |
| `ocpfTimeSheetLineArchives` | 91019 | Time Sheet Line Archive (955) | Projects & Assets | GET (read replica) | 22 |
| `ocpfTimeSheetDetailArchives` | 91020 | Time Sheet Detail Archive (956) | Projects & Assets | GET (read replica) | 19 |
| `ocpfTimeSheetCmtLineArchives` | 91021 | Time Sheet Cmt. Line Archive (957) | Projects & Assets | GET (read replica) | 7 |
| `ocpfWarehouseSetup` | 91022 | Warehouse Setup (5769) | System & Setup | GET / POST / PATCH / DELETE | 22 |
| `ocpfReminderFinChargeEntries` | 91023 | Reminder/Fin. Charge Entry (300) | System & Setup | GET (read replica) | 17 |

Purpose: close the roadmap items for time sheets, the module setup tables, dispute statuses and the
reminder/finance charge entry log, so integrations can read time sheet data end to end, read and adjust
company configuration per module, and follow the collections trail of a customer entry.

Design notes / limitations:
- **Time sheet headers, lines and details are read-only.** Business Central guards them in its time sheet
  pages and actions (Create Time Sheets, Submit, Approve, Post), not in the tables. On the tables, a line's
  `Job No.` / `Job Task No.` / `Work Type Code` / `Chargeable` can change on a submitted or approved line
  (only `Type` and `Description` check the status), a header's resource and period can change under
  approved lines, and a detail's `Posted` / `Posted Quantity` are plain fields that the job journal
  suggestion reads (`Posted = false`, `Quantity - Posted Quantity`), so a direct write could post hours
  twice. A declarative API page cannot add those guards, so the three pages are `Editable = false`.
  They do not set `DataAccessIntent`, because BC keeps changing these rows. Comments stay editable.
  Hours are also not writable on the table itself (`Time Sheet Detail.Quantity` is `Editable = false`).
- **Every W1 field is exposed**, with the usual exclusions: fields with IDs 10000–29999 (localization —
  `Posting Date Check on Posting` on both setups, and `Combine Special Orders Default`,
  `Use Vendor's Tax Area Code` and `Check Doc. Total Amounts` on Purchases & Payables Setup) and fields
  marked `ObsoleteState = Pending/Removed` (for example `Create Item from Item No.`).
  Inventory Setup includes `Disable Cost Adjmt. Signals` from the `Cost Adjmt. Inventory Setup` table extension.
- **`ocpfMarketingSetup` leaves out `Exchange Account Password Key` and `Exchange Tenant Id Key`.**
  They are references to secrets in isolated storage and have no place on a writable API.
- **Setup pages are singletons** (one record per company) and editable, like `ocpfGeneralLedgerSetup`.
  `ocpfProjectsSetup` is backed by the table still named `Jobs Setup`. Like the General Ledger Setup page,
  `primaryKey` is exposed; do not PATCH it. On `ocpfWarehouseSetup`, `lastWhsePostingRefSeq` is marked
  not editable by BC ("— not editable in BC" in Documentation.md).
- **`ocpfTimeSheetCmtLineArchives`** follows BC's own table name (*Time Sheet Cmt. Line Archive*);
  the longer name would exceed AL's 30-character object-name limit.
- `ocpfReminderFinChargeEntries` uses `DataAccessIntent = ReadOnly` like the ledger pages; its `canceled`
  flag changes when an issued reminder is cancelled and can lag by a few seconds on the replica.
- Permission sets: all 20 pages added to `OCPF - READ` (now 207); the 11 editable pages added to
  `OCPF - READ/WRITE` (now 146). `DataAccessIntent = ReadOnly` is now on 55 pages.
- **Build:** compiles clean against BC 27.5 symbols (only the two pre-existing `AL0432` warnings). Every
  new page was checked against the Base Application symbols: each exposed control maps to a real field,
  no localization or obsolete field is exposed, and no other field of the source table is missing.

---

## v3.1.4 — Production fields on `ocpfItems` (2026-10-12)

In BC 27 the manufacturing fields moved from the `Item` table to the `Mfg. Item` table extension, so
`ocpfItems` (page 90846) no longer exposed them. 13 fields are added back (`app.json` 3.1.3.0 → 3.1.4.0;
`ocpfItems` field count 204 → 217; entity count unchanged at 187).

| Identifier | BC field | Editable |
|---|---|---|
| `productionBomNo` | Production BOM No. | ✅ |
| `routingNo` | Routing No. | ✅ |
| `productionBlocked` | Production Blocked | ✅ |
| `costOfOpenProductionOrders` | Cost of Open Production Orders | 🧮 computed |
| `scheduledReceiptQty` | Scheduled Receipt (Qty.) | 🧮 computed |
| `plannedOrderReceiptQty` | Planned Order Receipt (Qty.) | 🧮 computed |
| `fpOrderReceiptQty` | FP Order Receipt (Qty.) | 🧮 computed |
| `relOrderReceiptQty` | Rel. Order Receipt (Qty.) | 🧮 computed |
| `plannedOrderReleaseQty` | Planned Order Release (Qty.) | 🧮 computed |
| `qtyOnProdOrder` | Qty. on Prod. Order | 🧮 computed |
| `qtyOnComponentLines` | Qty. on Component Lines | 🧮 computed |
| `reservedQtyOnProdOrder` | Reserved Qty. on Prod. Order | 🧮 computed |
| `resQtyOnProdOrderComp` | Res. Qty. on Prod. Order Comp. | 🧮 computed |

Purpose: let integrations and agents (such as the Copilot bakery agent) read an item's production BOM,
routing and production-blocked status, and its open production order and component quantities.

- **Additive only:** no field removed or renamed; the fields are served at both `/v3.0/` and `/v3.1/`,
  like every other `ocpfItems` field.
- The three stored fields are writable through POST/PATCH; the ten FlowFields are calculated on read.

---

## v3.1.3 — Access Control category (2026-09-09)

New API group **`ocpf_accessControl`** — 4 pages, `APIVersion = 'v3.1'` only, object IDs **91000–91003**
(the app's ID range was extended from `90800–90999` to `90800–91099`; `app.json` 3.1.2.0 → 3.1.3.0;
entity count 183 → 187, editable 134 → 135, read-only 49 → 52).
All four are plain declarative pages over BC platform tables (`System.Security.AccessControl`); no custom AL.

| Page | ID | Source table | Access |
|---|---|---|---|
| `ocpfPermissionSets` | 91000 | Aggregate Permission Set (2000000167) | GET |
| `ocpfPermissionSetPermissions` | 91001 | Expanded Permission (2000000254) | GET |
| `ocpfUsers` | 91002 | User (2000000120) | GET |
| `ocpfPermissionSetAssignments` | 91003 | Access Control (2000000053) | GET / POST / DELETE |

Purpose: let an automation or agent (1) enumerate every permission set — base, extension/AppSource/PTE,
and tenant — with its `scope` and `appId`; (2) read the expanded object-level permissions of any set;
(3) resolve users; and (4) assign an existing permission set to an individual user (POST) or revoke it
(DELETE).

Design notes / limitations:
- **Read-only for sets and permissions.** Creating tenant permission sets and editing their permission
  lines is out of scope for this release; only existing sets can be assigned.
- **Assignment is user-only.** `ocpfPermissionSetAssignments` grants a permission set to an individual
  user. Assigning a permission set to a **security group** is not supported through this API — do that
  in the Business Central UI. Security groups do appear in `ocpfUsers` (rows with `licenseType`
  `AAD Group` / `Windows Group`) for reference; the BC `Security Group` table itself is
  `Access = Internal` and cannot back an API page.
- **`Security Filter`** (on `Expanded Permission` / tenant permissions) is a `TableFilter` field and is
  not exposable on an API page, so it is omitted.
- **Keys are natural composite keys**, not `SystemId` — these platform virtual tables do not carry a
  usable `SystemId`. No `DataAccessIntent` (the tables are not on the read replica).
- **`ocpfPermissionSetAssignments` writes** rely on the platform `Access Control` table's own
  insert/delete behaviour (the same path the BC "User by Permission Set" page uses). Callers must send
  `appId` + `scope` matching the target set (from `ocpfPermissionSets`), and hold SUPER or the SECURITY
  permission set. Runtime behaviour of assignment via an extension API page should be verified on a live
  v27.5 tenant.
- Permission sets: all 4 pages added to `OCPF - READ`; `ocpfPermissionSetAssignments` added to
  `OCPF - READ/WRITE`.
- **Build:** compiles clean against BC 27.5 symbols (only the two pre-existing `AL0432` warnings).

---

## v3.1.2 — Editability corrections + `DataAccessIntent = ReadOnly` (2026-09-09)

### 18 pages reclassified from read-only to editable

The v3.0/v3.1 generator had marked these as `Editable = false`; they are in fact safe to write through
the API. Each now has `Editable = false` removed and `DelayedInsert = true` added, and each is included
in the `OCPF - READ/WRITE` permission set (they were already in `OCPF - READ`).

| Category | Pages |
|---|---|
| Projects & Assets | `ocpfProjects`, `ocpfProjectTasks`, `ocpfProjectPlanningLines`, `ocpfProjectPostingGroups`, `ocpfFixedAssets`, `ocpfFaPostingGroups`, `ocpfFaDepreciationBooks`, `ocpfGeneralJournalTemplates`, `ocpfGeneralJournalBatches`, `ocpfPriceListHeaders`, `ocpfPriceListLines` |
| System & Setup | `ocpfCompanyInformation`, `ocpfDocumentAttachments`, `ocpfReminderHeaders`, `ocpfReminderLines`, `ocpfFinanceChargeMemoHeaders`, `ocpfFinanceChargeMemoLines` |
| Manufacturing | `ocpfCalendarAbsenceEntries` (user-maintained "Registered Absence"; `ocpfCalendarEntries` stays read-only — system-calculated) |

Category access counts change: Projects & Assets 1→12, System & Setup 0→6, Manufacturing 28→29 editable;
catalog total 116→**134** editable, 67→**49** read-only. Entity count unchanged at 183.

Per-field `Editable` glyphs for these 18 pages were regenerated from the BC 27.5 Base Application symbol
field classes (676 field rows updated): stored → ✅, FlowField → 🧮, FlowFilter → 🔍, key → 🔑.

### `DataAccessIntent = ReadOnly` on immutable read-only pages

All **49** remaining `Editable = false` API pages also declare `DataAccessIntent = ReadOnly`. Their
GET queries are routed to the Azure SQL read-only replica, which offloads reporting and bulk-extract
traffic from the primary database and improves overall API throughput.

- **Scope (49 pages):** the entities whose data is genuinely immutable once written — G/L / customer /
  vendor / employee / bank / item / value / resource / project / FA / service / warranty / capacity
  ledger entries, G/L and service registers, all posted sales/purchase/service documents and posted
  assembly orders, calendar entries, prod. order capacity needs, dimension set entries, warehouse
  entries, approval entries, workflow step instances.
- **Behavior change:** none to the API contract. The only observable effect is read-replica lag
  (typically a few seconds) — a client that writes via an editable page and then immediately reads a
  related read-only entity may briefly see the pre-write state. Consumers that need
  read-your-own-write consistency on those entities should re-read after a short delay.
- **Editable pages:** unchanged (`DataAccessIntent` defaults to `Automatic` → primary).
- **Endpoints:** applies to both `/v3.0/` and `/v3.1/` (the read-only page objects are dual-versioned).
- **Coupling note for maintainers:** if one of the 49 is ever switched to `Editable`, its
  `DataAccessIntent = ReadOnly` line **must** be removed in the same change, or writes through it will fail.
- **App version:** `app.json` 3.1.1.0 → 3.1.2.0.
- **Build:** compiles clean against BC 27.5 symbols (only the two pre-existing `AL0432` obsolete-table
  warnings on Sales/Purchase Line Discount).

---

## v3.1.1 — Discount API pages note (2026-07-08)

The new Sales Line Discount and Purchase Line Discount API pages are included in this release. Although the underlying Business Central tables are currently marked for deprecation, these API pages remain maintained for now because the V16 pricing model is still an opt-in feature in BC. We will revisit and adjust this in the future once Microsoft enables the new pricing tables by default.

---

## Documentation correction — per-field Editable column (2026-07-08)

The Editable column in Documentation.md previously reflected only page-level access (✅ on every
field of an editable page), overstating writability: FlowFields such as Customer `Credit Amount`
are computed and can never be written via the API. The column is now derived from the BC 27.5
symbol field classes for all 178 entities: 🔑 key · ✅ writable stored field · 🧮 computed
(FlowField) · 🔍 filter (FlowFilter) · — stored field on a read-only page.
Result across 11,397 field rows: 5,960 writable · 1,036 computed · 190 filters · 4,033 read-only ·
178 keys. API behavior is unchanged — this was a documentation error only.

---

## v3.1 — New Entities: Ship-to Addresses, Manufacturing, Assembly, Service Management (2026-07-07)

**65 new API pages**, published as **v3.1-only** (`APIVersion = 'v3.1';`) — they do not exist on
v3.0 endpoints. This is the reason new integrations should use the `/v3.1/` base URL.

- `MasterData` (+1): Ship-to Address → `ocpfShipToAddresses` (Page 90859)
- New category `Manufacturing` / API group `ocpf_manufacturing` (+34): pages 90939–90972 —
  manufacturing setup, work/machine centers, shop calendars, capacities, routings, production BOMs,
  families, production orders (incl. components, routing lines, capacity needs), capacity ledger,
  and assembly (setup, BOM components, open + posted assembly orders)
- New category `ServiceManagement` / API group `ocpf_serviceManagement` (+30): pages 90924–90926 & 90973–90999 —
  service setup and code tables, service items/components, service documents (headers, item lines, lines),
  contracts, loaners, service/warranty ledgers, registers, and posted service documents

Field selection follows the catalog rules: all standard fields except localization ranges (10000–29999),
obsolete fields, and Blob/Media fields. JSON names use the title-case convention (`amountLcy` style).
Editability: masters, setups, code tables, and open documents are editable; ledgers, registers, calendar
entries, capacity needs, and posted documents are read-only.

Permission sets updated: `OCPF - READ` now covers 178 pages; `OCPF - READ/WRITE` grants write on 111.

| Page ID | Entity Set | Source Table | Editable | Fields |
|---|---|---|---|---|
| 90859 | ocpfShipToAddresses | Ship-to Address (222) | ✅ | 28 |
| 90924 | ocpfServiceMgtSetup | Service Mgt. Setup (5911) | ✅ | 71 |
| 90925 | ocpfServiceOrderTypes | Service Order Type (5903) | ✅ | 3 |
| 90926 | ocpfServiceCosts | Service Cost (5905) | ✅ | 10 |
| 90939 | ocpfManufacturingSetup | Manufacturing Setup (99000765) | ✅ | 27 |
| 90940 | ocpfWorkShifts | Work Shift (99000750) | ✅ | 3 |
| 90941 | ocpfShopCalendars | Shop Calendar (99000751) | ✅ | 3 |
| 90942 | ocpfShopCalendarWorkingDays | Shop Calendar Working Days (99000752) | ✅ | 6 |
| 90943 | ocpfWorkCenterGroups | Work Center Group (99000756) | ✅ | 9 |
| 90944 | ocpfWorkCenters | Work Center (99000754) | ✅ | 50 |
| 90945 | ocpfMachineCenters | Machine Center (99000758) | ✅ | 54 |
| 90946 | ocpfCapacityUnitsOfMeasure | Capacity Unit of Measure (99000780) | ✅ | 4 |
| 90947 | ocpfCalendarEntries | Calendar Entry (99000757) | — | 17 |
| 90948 | ocpfCalendarAbsenceEntries | Calendar Absence Entry (99000760) | — | 13 |
| 90949 | ocpfStops | Stop (99000761) | ✅ | 3 |
| 90950 | ocpfScraps | Scrap (99000762) | ✅ | 3 |
| 90951 | ocpfRoutingLinks | Routing Link (99000777) | ✅ | 3 |
| 90952 | ocpfStandardTasks | Standard Task (99000778) | ✅ | 3 |
| 90953 | ocpfRoutingHeaders | Routing Header (99000763) | ✅ | 11 |
| 90954 | ocpfRoutingLines | Routing Line (99000764) | ✅ | 35 |
| 90955 | ocpfRoutingVersions | Routing Version (99000786) | ✅ | 9 |
| 90956 | ocpfProductionBomHeaders | Production BOM Header (99000771) | ✅ | 13 |
| 90957 | ocpfProductionBomLines | Production BOM Line (99000772) | ✅ | 25 |
| 90958 | ocpfProductionBomVersions | Production BOM Version (99000779) | ✅ | 9 |
| 90959 | ocpfFamilies | Family (99000773) | ✅ | 8 |
| 90960 | ocpfFamilyLines | Family Line (99000774) | ✅ | 9 |
| 90961 | ocpfProductionOrders | Production Order (5405) | ✅ | 56 |
| 90962 | ocpfProdOrderLines | Prod. Order Line (5406) | ✅ | 65 |
| 90963 | ocpfProdOrderComponents | Prod. Order Component (5407) | ✅ | 60 |
| 90964 | ocpfProdOrderRoutingLines | Prod. Order Routing Line (5409) | ✅ | 63 |
| 90965 | ocpfProdOrderCapacityNeeds | Prod. Order Capacity Need (5410) | — | 29 |
| 90966 | ocpfCapacityLedgerEntries | Capacity Ledger Entry (5832) | — | 40 |
| 90967 | ocpfAssemblySetup | Assembly Setup (905) | ✅ | 12 |
| 90968 | ocpfBomComponents | BOM Component (90) | ✅ | 19 |
| 90969 | ocpfAssemblyHeaders | Assembly Header (900) | ✅ | 50 |
| 90970 | ocpfAssemblyLines | Assembly Line (901) | ✅ | 50 |
| 90971 | ocpfPostedAssemblyHeaders | Posted Assembly Header (910) | — | 37 |
| 90972 | ocpfPostedAssemblyLines | Posted Assembly Line (911) | — | 32 |
| 90973 | ocpfServiceZones | Service Zone (5957) | ✅ | 3 |
| 90974 | ocpfServiceItemGroups | Service Item Group (5904) | ✅ | 7 |
| 90975 | ocpfRepairStatuses | Repair Status (5927) | ✅ | 19 |
| 90976 | ocpfFaultAreas | Fault Area (5915) | ✅ | 3 |
| 90977 | ocpfSymptomCodes | Symptom Code (5916) | ✅ | 3 |
| 90978 | ocpfFaultCodes | Fault Code (5918) | ✅ | 5 |
| 90979 | ocpfFaultReasonCodes | Fault Reason Code (5917) | ✅ | 5 |
| 90980 | ocpfResolutionCodes | Resolution Code (5919) | ✅ | 3 |
| 90981 | ocpfLoaners | Loaner (5913) | ✅ | 14 |
| 90982 | ocpfLoanerEntries | Loaner Entry (5914) | — | 14 |
| 90983 | ocpfServiceItems | Service Item (5940) | ✅ | 82 |
| 90984 | ocpfServiceItemComponents | Service Item Component (5941) | ✅ | 14 |
| 90985 | ocpfServiceHeaders | Service Header (5900) | ✅ | 156 |
| 90986 | ocpfServiceItemLines | Service Item Line (5901) | ✅ | 64 |
| 90987 | ocpfServiceLines | Service Line (5902) | ✅ | 157 |
| 90988 | ocpfServiceLedgerEntries | Service Ledger Entry (5907) | — | 64 |
| 90989 | ocpfWarrantyLedgerEntries | Warranty Ledger Entry (5908) | — | 42 |
| 90990 | ocpfServiceRegisters | Service Register (5934) | — | 10 |
| 90991 | ocpfServiceContractHeaders | Service Contract Header (5965) | ✅ | 107 |
| 90992 | ocpfServiceContractLines | Service Contract Line (5964) | ✅ | 32 |
| 90993 | ocpfContractGroups | Contract Group (5966) | ✅ | 6 |
| 90994 | ocpfServiceShipmentHeaders | Service Shipment Header (5990) | — | 133 |
| 90995 | ocpfServiceShipmentLines | Service Shipment Line (5991) | — | 102 |
| 90996 | ocpfServiceInvoiceHeaders | Service Invoice Header (5992) | — | 147 |
| 90997 | ocpfServiceInvoiceLines | Service Invoice Line (5993) | — | 106 |
| 90998 | ocpfServiceCrMemoHeaders | Service Cr.Memo Header (5994) | — | 137 |
| 90999 | ocpfServiceCrMemoLines | Service Cr.Memo Line (5995) | — | 99 |

---

## v3.1 — Missing Standard Fields (2026-07-07)

**Root cause fixed:** the v3.0 generator silently skipped every table field whose name contains
parentheses — e.g. `Credit Limit (LCY)`, `Cost Amount (Actual)`, all `(LCY)`/`(Qty.)` FlowFields.
This contradicted the documented contract ("every non-localization field ... including flow fields").
Localization-specific fields (IDs 10000–29999) remain excluded by design. Obsolete fields are not added.

**Versioning:** all API pages are now dual-versioned — `APIVersion = 'v3.0', 'v3.1';`.
Existing v3.0 endpoints keep working unchanged (the added fields appear there too, which is additive and
non-breaking for OData clients). New entities introduced from now on will be published as v3.1-only,
so new integrations should use the `/v3.1/` base URL. `app.json` version: 3.0.0.0 → 3.1.0.0.

**Fields added: 170 across 22 pages.**

| Entity | File | Fields added (JSON name — BC field) |
|---|---|---|
| ocpfCustLedgerEntries | CoreFinancial/API.CustLedgerEntries.al | `originalAmtLcy` — Original Amt. (LCY)<br>`remainingAmtLcy` — Remaining Amt. (LCY)<br>`amountLcy` — Amount (LCY)<br>`salesLcy` — Sales (LCY)<br>`profitLcy` — Profit (LCY)<br>`invDiscountLcy` — Inv. Discount (LCY)<br>`pmtDiscGivenLcy` — Pmt. Disc. Given (LCY)<br>`origPmtDiscPossibleLcy` — Orig. Pmt. Disc. Possible(LCY)<br>`closedByAmountLcy` — Closed by Amount (LCY)<br>`debitAmountLcy` — Debit Amount (LCY)<br>`creditAmountLcy` — Credit Amount (LCY)<br>`pmtToleranceLcy` — Pmt. Tolerance (LCY) |
| ocpfDetailedCustLedgerEntries | CoreFinancial/API.DetailedCustLedgerEntries.al | `amountLcy` — Amount (LCY)<br>`debitAmountLcy` — Debit Amount (LCY)<br>`creditAmountLcy` — Credit Amount (LCY) |
| ocpfDtldVendorLedgEntries | CoreFinancial/API.DetailedVendorLedgerEntries.al | `amountLcy` — Amount (LCY)<br>`debitAmountLcy` — Debit Amount (LCY)<br>`creditAmountLcy` — Credit Amount (LCY) |
| ocpfEmployeeLedgerEntries | CoreFinancial/API.EmployeeLedgerEntries.al | `originalAmtLcy` — Original Amt. (LCY)<br>`remainingAmtLcy` — Remaining Amt. (LCY)<br>`amountLcy` — Amount (LCY)<br>`closedByAmountLcy` — Closed by Amount (LCY)<br>`debitAmountLcy` — Debit Amount (LCY)<br>`creditAmountLcy` — Credit Amount (LCY) |
| ocpfGeneralLedgerSetup | CoreFinancial/API.GeneralLedgerSetup.al | `invRoundingPrecisionLcy` — Inv. Rounding Precision (LCY)<br>`invRoundingTypeLcy` — Inv. Rounding Type (LCY) |
| ocpfGeneralPostingSetup | CoreFinancial/API.GeneralPostingSetup.al | `invtAccrualAccInterim` — Invt. Accrual Acc. (Interim)<br>`cogsAccountInterim` — COGS Account (Interim) |
| ocpfVendorLedgerEntries | CoreFinancial/API.VendorLedgerEntries.al | `originalAmtLcy` — Original Amt. (LCY)<br>`remainingAmtLcy` — Remaining Amt. (LCY)<br>`amountLcy` — Amount (LCY)<br>`purchaseLcy` — Purchase (LCY)<br>`invDiscountLcy` — Inv. Discount (LCY)<br>`pmtDiscRcdLcy` — Pmt. Disc. Rcd.(LCY)<br>`origPmtDiscPossibleLcy` — Orig. Pmt. Disc. Possible(LCY)<br>`closedByAmountLcy` — Closed by Amount (LCY)<br>`debitAmountLcy` — Debit Amount (LCY)<br>`creditAmountLcy` — Credit Amount (LCY)<br>`pmtToleranceLcy` — Pmt. Tolerance (LCY) |
| ocpfBankAccountLedgerEntries | MasterData/API.BankAccountLedgerEntries.al | `amountLcy` — Amount (LCY)<br>`debitAmountLcy` — Debit Amount (LCY)<br>`creditAmountLcy` — Credit Amount (LCY) |
| ocpfBankAccounts | MasterData/API.BankAccounts.al | `balanceLcy` — Balance (LCY)<br>`netChangeLcy` — Net Change (LCY)<br>`balanceAtDateLcy` — Balance at Date (LCY)<br>`debitAmountLcy` — Debit Amount (LCY)<br>`creditAmountLcy` — Credit Amount (LCY) |
| ocpfContacts | MasterData/API.Contacts.al | `costLcy` — Cost (LCY)<br>`durationMin` — Duration (Min.)<br>`estimatedValueLcy` — Estimated Value (LCY)<br>`calcdCurrentValueLcy` — Calcd. Current Value (LCY) |
| ocpfCurrencies | MasterData/API.Currencies.al | `customerBalanceLcy` — Customer Balance (LCY)<br>`vendorBalanceLcy` — Vendor Balance (LCY) |
| ocpfCustomers | MasterData/API.Customers.al | `creditLimitLcy` — Credit Limit (LCY)<br>`balanceLcy` — Balance (LCY)<br>`netChangeLcy` — Net Change (LCY)<br>`salesLcy` — Sales (LCY)<br>`profitLcy` — Profit (LCY)<br>`invDiscountsLcy` — Inv. Discounts (LCY)<br>`pmtDiscountsLcy` — Pmt. Discounts (LCY)<br>`balanceDueLcy` — Balance Due (LCY)<br>`paymentsLcy` — Payments (LCY)<br>`invAmountsLcy` — Inv. Amounts (LCY)<br>`crMemoAmountsLcy` — Cr. Memo Amounts (LCY)<br>`finChargeMemoAmountsLcy` — Fin. Charge Memo Amounts (LCY)<br>`debitAmountLcy` — Debit Amount (LCY)<br>`creditAmountLcy` — Credit Amount (LCY)<br>`reminderAmountsLcy` — Reminder Amounts (LCY)<br>`outstandingOrdersLcy` — Outstanding Orders (LCY)<br>`shippedNotInvoicedLcy` — Shipped Not Invoiced (LCY)<br>`pmtDiscToleranceLcy` — Pmt. Disc. Tolerance (LCY)<br>`pmtToleranceLcy` — Pmt. Tolerance (LCY)<br>`refundsLcy` — Refunds (LCY)<br>`otherAmountsLcy` — Other Amounts (LCY)<br>`outstandingInvoicesLcy` — Outstanding Invoices (LCY) |
| ocpfEmployees | MasterData/API.Employees.al | `totalAbsenceBase` — Total Absence (Base)<br>`balanceLcy` — Balance (LCY)<br>`payrollLcy` — Payroll (LCY) |
| ocpfItemLedgerEntries | MasterData/API.ItemLedgerEntries.al | `costAmountExpected` — Cost Amount (Expected)<br>`costAmountActual` — Cost Amount (Actual)<br>`costAmountNonInvtbl` — Cost Amount (Non-Invtbl.)<br>`costAmountExpectedAcy` — Cost Amount (Expected) (ACY)<br>`costAmountActualAcy` — Cost Amount (Actual) (ACY)<br>`costAmountNonInvtblAcy` — Cost Amount (Non-Invtbl.)(ACY)<br>`purchaseAmountExpected` — Purchase Amount (Expected)<br>`purchaseAmountActual` — Purchase Amount (Actual)<br>`salesAmountExpected` — Sales Amount (Expected)<br>`salesAmountActual` — Sales Amount (Actual) |
| ocpfItems | MasterData/API.Items.al | `purchasesQty` — Purchases (Qty.)<br>`salesQty` — Sales (Qty.)<br>`positiveAdjmtQty` — Positive Adjmt. (Qty.)<br>`negativeAdjmtQty` — Negative Adjmt. (Qty.)<br>`purchasesLcy` — Purchases (LCY)<br>`salesLcy` — Sales (LCY)<br>`positiveAdjmtLcy` — Positive Adjmt. (LCY)<br>`negativeAdjmtLcy` — Negative Adjmt. (LCY)<br>`cogsLcy` — COGS (LCY)<br>`vatBusPostingGrPrice` — VAT Bus. Posting Gr. (Price)<br>`transferredQty` — Transferred (Qty.)<br>`transferredLcy` — Transferred (LCY)<br>`planningTransferShipQty` — Planning Transfer Ship. (Qty).<br>`planningWorksheetQty` — Planning Worksheet (Qty.)<br>`transOrdReceiptQty` — Trans. Ord. Receipt (Qty.)<br>`transOrdShipmentQty` — Trans. Ord. Shipment (Qty.)<br>`planningIssuesQty` — Planning Issues (Qty.)<br>`planningReceiptQty` — Planning Receipt (Qty.)<br>`planningReleaseQty` — Planning Release (Qty.)<br>`purchReqReceiptQty` — Purch. Req. Receipt (Qty.)<br>`purchReqReleaseQty` — Purch. Req. Release (Qty.)<br>`prodForecastQuantityBase` — Prod. Forecast Quantity (Base) |
| ocpfResourceGroups | MasterData/API.ResourceGroups.al | `qtyOnOrderJob` — Qty. on Order (Job)<br>`qtyQuotedJob` — Qty. Quoted (Job)<br>`usageQty` — Usage (Qty.)<br>`usageCost` — Usage (Cost)<br>`usagePrice` — Usage (Price)<br>`salesQty` — Sales (Qty.)<br>`salesCost` — Sales (Cost)<br>`salesPrice` — Sales (Price) |
| ocpfResourceLedgerEntries | MasterData/API.ResourceLedgerEntries.al | `quantityBase` — Quantity (Base) |
| ocpfResources | MasterData/API.Resources.al | `qtyOnOrderJob` — Qty. on Order (Job)<br>`qtyQuotedJob` — Qty. Quoted (Job)<br>`usageQty` — Usage (Qty.)<br>`usageCost` — Usage (Cost)<br>`usagePrice` — Usage (Price)<br>`salesQty` — Sales (Qty.)<br>`salesCost` — Sales (Cost)<br>`salesPrice` — Sales (Price) |
| ocpfSalespeople | MasterData/API.Salespeople.al | `estimatedValueLcy` — Estimated Value (LCY)<br>`calcdCurrentValueLcy` — Calcd. Current Value (LCY)<br>`costLcy` — Cost (LCY)<br>`durationMin` — Duration (Min.)<br>`avgEstimatedValueLcy` — Avg. Estimated Value (LCY)<br>`avgCalcdCurrentValueLcy` — Avg.Calcd. Current Value (LCY) |
| ocpfStockkeepingUnits | MasterData/API.StockkeepingUnits.al | `transOrdReceiptQty` — Trans. Ord. Receipt (Qty.)<br>`transOrdShipmentQty` — Trans. Ord. Shipment (Qty.)<br>`purchReqReceiptQty` — Purch. Req. Receipt (Qty.)<br>`purchReqReleaseQty` — Purch. Req. Release (Qty.) |
| ocpfValueEntries | MasterData/API.ValueEntries.al | `salesAmountActual` — Sales Amount (Actual)<br>`costAmountActual` — Cost Amount (Actual)<br>`costAmountActualAcy` — Cost Amount (Actual) (ACY)<br>`costPostedToGLAcy` — Cost Posted to G/L (ACY)<br>`costPerUnitAcy` — Cost per Unit (ACY)<br>`purchaseAmountActual` — Purchase Amount (Actual)<br>`purchaseAmountExpected` — Purchase Amount (Expected)<br>`salesAmountExpected` — Sales Amount (Expected)<br>`costAmountExpected` — Cost Amount (Expected)<br>`costAmountNonInvtbl` — Cost Amount (Non-Invtbl.)<br>`costAmountExpectedAcy` — Cost Amount (Expected) (ACY)<br>`costAmountNonInvtblAcy` — Cost Amount (Non-Invtbl.)(ACY)<br>`expCostPostedToGLAcy` — Exp. Cost Posted to G/L (ACY) |
| ocpfVendors | MasterData/API.Vendors.al | `balanceLcy` — Balance (LCY)<br>`netChangeLcy` — Net Change (LCY)<br>`purchasesLcy` — Purchases (LCY)<br>`invDiscountsLcy` — Inv. Discounts (LCY)<br>`pmtDiscountsLcy` — Pmt. Discounts (LCY)<br>`balanceDueLcy` — Balance Due (LCY)<br>`paymentsLcy` — Payments (LCY)<br>`invAmountsLcy` — Inv. Amounts (LCY)<br>`crMemoAmountsLcy` — Cr. Memo Amounts (LCY)<br>`finChargeMemoAmountsLcy` — Fin. Charge Memo Amounts (LCY)<br>`debitAmountLcy` — Debit Amount (LCY)<br>`creditAmountLcy` — Credit Amount (LCY)<br>`reminderAmountsLcy` — Reminder Amounts (LCY)<br>`outstandingOrdersLcy` — Outstanding Orders (LCY)<br>`amtRcdNotInvoicedLcy` — Amt. Rcd. Not Invoiced (LCY)<br>`pmtDiscToleranceLcy` — Pmt. Disc. Tolerance (LCY)<br>`pmtToleranceLcy` — Pmt. Tolerance (LCY)<br>`refundsLcy` — Refunds (LCY)<br>`otherAmountsLcy` — Other Amounts (LCY)<br>`outstandingInvoicesLcy` — Outstanding Invoices (LCY) |

**Tooltip corrections:** the same generator bug shifted some tooltips onto neighboring fields
(a skipped field's tooltip landed on the next emitted field). Fixed:

- `MasterData/API.Customers.al`: **Budgeted Amount** carried the tooltip of *Credit Limit (LCY)* (fixed in the same pass)

Tooltips for the newly added fields are sourced from BC 27.5 Base Application symbols (table-level
tooltips, falling back to standard page-control tooltips, falling back to generic text).

---
## OCPFAPIs v3.0 — Deviations from TDD

This log records every case where the actual generated AL code deviated from the TDD specification, along with the reason. It is maintained per batch and serves as an audit trail for design decisions made during implementation.

---

## Gap Fill — Post-Review Additions (7 pages)

Following gap analysis comparing FRD, TDD, and as-built implementation, three entities previously marked "out of scope for v3.0" were added. IDs allocated from reserved growth slots per batch.

| ID | File | Batch | Entity | Reason Added |
|---|---|---|---|---|
| 90824 | API.InventoryPostingSetup.al | CoreFinancial | Inventory Posting Setup (Table 5813) | GAP-06: maps posting groups to locations for G/L resolution |
| 90886 | API.SalesBlanketOrders.al | Sales | Sales Header / Blanket Order filter | GAP-07: long-term customer agreements |
| 90887 | API.SalesBlanketOrderLines.al | Sales | Sales Line / Blanket Order filter | GAP-07 |
| 90904 | API.PurchaseQuotes.al | Purchasing | Purchase Header / Quote filter | GAP-05: vendor pricing requests |
| 90905 | API.PurchaseQuoteLines.al | Purchasing | Purchase Line / Quote filter | GAP-05 |
| 90906 | API.PurchaseBlanketOrders.al | Purchasing | Purchase Header / Blanket Order filter | GAP-07: long-term vendor agreements |
| 90907 | API.PurchaseBlanketOrderLines.al | Purchasing | Purchase Line / Blanket Order filter | GAP-07 |

**Notes:**
- Inventory Posting Setup table is **5813**, not 457 (which is "Posted Approval Comment Line"). Correct ID sourced from BC v27.5 symbols.
- Sales blanket order files required `%→Pct` fix (same as Batch 3 CR — cached field JSON predated the fix).
- `"Blanket Order"` is a multi-word enum value — correctly quoted in `const()`.
- Permission sets regenerated: now cover **113 pages** (62 editable, 51 read-only).
- Library total: **113 API pages** across 6 API groups.

---

## Batch 6 — SystemAndSetup

No corrections. All 9 pages passed pre-flight validation on first run.

**Notes:**
- `Approval Entry` and `Workflow Step Instance` source from `System.Automation` namespace (not a `Microsoft.*` namespace) — this is correct for BC system automation tables.
- All 9 pages are read-only (`Editable = false`) — document attachments, company information, warehouse entries, reminders, finance charges, approvals, and workflow instances are all consumed read-only by API clients in standard integration scenarios.

---

## Batch 5 — ProjectsAndAssets

### CORRECTION B5-01 — Table Index Pattern Updated to Handle Unquoted Single-Word Table Names

**Problem:** Table 167 (`Job`) and Table 81 (`Gen. Journal Line`) initially extracted 0 fields. Root cause was two distinct issues:

1. **Wrong file matched (Tables 1001 and 81):** The original search pattern `\btable\s+{id}\b` matched table *references* inside codeunit files (e.g., a codeunit that manipulates Job Task records) before finding the actual table definition file. Fixed by searching for `^table\s+{id}\s+` anchored to the start of a line — a table *declaration* pattern, not a reference.

2. **Unquoted table name (Table 167):** The declaration in `Job.Table.al` is `table 167 Job` — no double-quotes around the name. BC convention for single-word table names in older base tables omits quotes. The index builder pattern `table\s+(\d+)\s+"` required a quote and therefore never matched. Fixed by accepting both `table 167 "Job"` and `table 167 Job`.

**Generator rule updated:** Table definition index now uses `^table\s+(\d+)\s+(?:"([^"]+)"|(\w+))` to handle both quoted and unquoted table names, anchored to line start to avoid codeunit reference matches.

**No AL output files were affected** — the fix was caught during field extraction before any files were written.

---

## Batch 4 — Purchasing

### CORRECTION B4-01 — `ocpfPostedPurchaseCreditMemoLines` Exceeded 30-Character Limit

**Names affected:**

| Original | Length | Shortened | Length |
|---|---|---|---|
| `ocpfPostedPurchaseCreditMemoLines` | 33 | `ocpfPostedPurchCrMemoLines` | 26 |
| `ocpfPostedPurchaseCreditMemoLine` | 32 | `ocpfPostedPurchCrMemoLine` | 25 |

**Abbreviation applied:** `Purchase` → `Purch`, `CreditMemo` → `CrMemo` — both are standard BC naming conventions.

**File affected:** `API.PostedPurchaseCreditMemoLines.al`

**Pre-flight check:** Caught by validation script before any compiler involvement. All other 13 Purchasing pages were within the 30-character limit.

---

## Batch 2 — MasterData

### CORRECTION B1-B3 (RETROACTIVE) — All Pages Incorrectly Set to `Editable = false`; Missing `DelayedInsert = true`

**Root cause:** The generator template set `Editable = false` on every API page unconditionally. This was incorrect — master data and setup tables should be writable via the API. The error was masked in Batches 1 and 2 because `Editable = false` suppresses the AL compiler requirement for `DelayedInsert = true`. It only surfaced in Batch 3 when the 8 open-document Sales pages were correctly left without `Editable = false`.

**Rule:** In BC AL, any API page that is editable (explicitly or by default) **must** declare `DelayedInsert = true`. This tells the framework to buffer the inserted record until the client explicitly commits it, which is required for the transactional semantics of the OData API.

**Correct pattern:**
```al
// Editable page (master data, setup, open documents)
ODataKeyFields = SystemId;
DelayedInsert = true;

// Read-only page (posted ledger entries, audit tables, system tables)
ODataKeyFields = SystemId;
Editable = false;
```

**Classification applied across all 69 pages:**

| Category | Editable | Examples |
|---|---|---|
| Master data | ✅ Yes | Customers, Vendors, Items, Employees, Bank Accounts |
| Setup/config | ✅ Yes | GL Setup, Posting Groups, VAT Setup, Payment Terms |
| Open documents | ✅ Yes | Sales Orders/Lines, Quotes/Lines, Invoices/Lines, Credit Memos/Lines |
| Posted ledger entries | ❌ No | GL Entries, Cust/Vend Ledger Entries, Item Ledger Entries |
| Posted documents | ❌ No | Posted Invoices, Shipments, Credit Memos, Return Receipts |
| System/audit tables | ❌ No | GL Registers, Dimension Set Entries, Item Application Entries |

**Pages changed:** 48 pages updated to `DelayedInsert = true` (Editable=false removed); 21 pages confirmed `Editable = false` (no DelayedInsert). All 69 files affected.

**Going forward:** Generator template updated — editable determination is made per page before writing, not defaulted to read-only.

---

### CORRECTION B3-02 — `SourceTableView const()` Syntax: Single-Word Enum Values Must Not Be Quoted

**Symptom:** Red squiggly error on `PageType = API` for all 6 open-document pages using single-word Document Type values (Quote, Order, Invoice). VS Code showed the error at the page declaration because the AL parser failed parsing the `SourceTableView` property and surfaced the error at the start of the page block.

**Root cause:** In AL, `SourceTableView = where(field = const(value))` takes an **enum value identifier**, not a string. Single-word enum values must appear without double-quotes. Multi-word enum identifiers (e.g., `"Credit Memo"`) must keep double-quotes because the space requires quoting in AL. The generator wrapped all values in double-quotes uniformly, which is wrong for single-word values.

| Value | Wrong | Correct |
|---|---|---|
| Quote | `const("Quote")` | `const(Quote)` |
| Order | `const("Order")` | `const(Order)` |
| Invoice | `const("Invoice")` | `const(Invoice)` |
| Credit Memo | `const("Credit Memo")` | `const("Credit Memo")` ✓ (unchanged) |

**Files fixed:** API.SalesQuotes.al, API.SalesQuoteLines.al, API.SalesOrders.al, API.SalesOrderLines.al, API.SalesInvoices.al, API.SalesInvoiceLines.al

**Generator rule added:** When writing `const()` values for enum/option fields in `SourceTableView`, quote only if the value contains spaces.

---

### CORRECTION B3-01 — `%` Character in Field Identifiers (All 16 Sales Files)

**Fields affected:** Any BC field whose name ends with `%` (e.g., `Payment Discount %`, `VAT %`, `Prepayment %`, `Line Discount %`, `Profit %`, `VAT Base Discount %`, `Prepmt. Payment Discount %`, `Prepayment VAT %`)

**Problem:** The `to_camel()` generator function did not strip the `%` character. AL identifiers may only contain letters, digits, and underscores — `%` is illegal and causes a compiler error.

**Fix:** Appended `Pct` suffix to replace the trailing `%` in the identifier. Source field reference remains unchanged (still quotes the `%` in the BC field name).

| Before | After |
|---|---|
| `field(paymentDiscount%; Rec."Payment Discount %")` | `field(paymentDiscountPct; Rec."Payment Discount %")` |
| `field(vat%; Rec."VAT %")` | `field(vatPct; Rec."VAT %")` |
| `field(lineDiscount%; Rec."Line Discount %")` | `field(lineDiscountPct; Rec."Line Discount %")` |

**Files affected:** All 16 Sales API pages

**Generator rule added:** Strip all non-alphanumeric characters from camelCase identifiers. Specifically: `%` → `Pct`; apply before the reserved-keyword check.

---

### CORRECTION B2-01 — `Invoice Copies` Field Not Excluded by Existing Obsolete Filter

**Field removed:** `Invoice Copies` (field 40) from Table 18 `Customer`

**Why it slipped through:** The field uses the `#if not CLEAN27` conditional compilation pattern:
- Under `CLEAN27` = not set (default in v27.5 symbol file): `ObsoleteState = Pending`, `ObsoleteTag = '27.0'`
- Under `CLEAN27` = set: `ObsoleteState = Removed`, `ObsoleteTag = '30.0'`

The existing filter excluded `Pending` fields only when `ObsoleteRemovalVersion` was explicitly set and ≤ 28.0. This field has no `ObsoleteRemovalVersion` property — only `ObsoleteTag`, which the filter did not check.

**Policy change:** Exclude **all** `ObsoleteState = Pending` fields regardless of whether `ObsoleteRemovalVersion` is set. A deprecated field has no place in a new API library irrespective of its scheduled removal version.

**Going forward:** The generator for Batches 3–6 treats any `Pending` state as an immediate exclusion, no version check required.

**File affected:** `API.Customers.al`

---

### CORRECTION B2-02 — `Area` Field Identifier Conflicts with AL Page Layout Keyword

**Field fixed:** `Area` (field 62) on Table 32 `Item Ledger Entry`

**Problem:** The `to_camel()` generator function produced `area` as the AL identifier for this field. In BC AL page syntax, `area` is a layout section keyword (`area(content)`, `area(actions)`, `area(factboxes)`). Using it as a `field()` identifier inside a repeater causes a compiler error.

**How identified:** User reported compiler error on the field. Diagnosis confirmed `area` is an AL page-context reserved word. Audit of all 53 Batch 1+2 source tables found this as the only occurrence.

**Fix:** Identifier renamed from `area` to `areaCode` in `API.ItemLedgerEntries.al`.

**Generator rule added:** The following identifiers are treated as reserved page-layout keywords and will be suffixed with their field type (e.g., `Code`, `Option`, `Boolean`) if produced by `to_camel()`:

| Reserved identifier | AL usage context |
|---|---|
| `area` | `area(content)`, `area(actions)` etc. |
| `group` | `group(name)` in page layout |
| `value` | `value(option)` in option definitions |
| `key` | `key(name; fields)` in keys section |
| `label` | `label` keyword |
| `index` | key index definitions |
| `trigger` | `trigger OnXxx()` |
| `field` | `field(id; source)` — the declaration keyword itself |

**File affected:** `API.ItemLedgerEntries.al`

---

## Batch 1 — CoreFinancial

### CORRECTION B1-01 — VAT Business Posting Group: Wrong Table Number in TDD

**TDD stated:** `VAT Business Posting Group (320)`  
**Actual BC v27 table:** `VAT Business Posting Group` = **Table 323**  
**Table 320 in BC v27:** `Tax Jurisdiction` — a US Sales Tax localization table, explicitly out of scope per FRD Section 1.1

**How discovered:** Direct inspection of the BC Base Application v27.5 AL source extracted from the `.alpackages` symbol file. The `TaxJurisdiction.Table.al` file declared `table 320`, not a VAT table.

**Impact:** Object 90817 (`ocpfVatBusinessPostingGroups`) correctly sources from Table 323. Had the TDD number been used, the page would have exposed US localization data in violation of the W1 compatibility requirement.

**TDD/FRD updated:** Yes — both documents corrected from `(320)` to `(323)`.

---

### CORRECTION B1-02 — VAT Product Posting Group: Wrong Table Number in TDD

**TDD stated:** `VAT Product Posting Group (321)`  
**Actual BC v27 table:** `VAT Product Posting Group` = **Table 324**  
**Table 321 in BC v27:** `Tax Group` — a US Sales Tax localization table, explicitly out of scope per FRD Section 1.1

**How discovered:** Same symbol file inspection as B1-01. The `TaxGroup.Table.al` file declared `table 321`.

**Impact:** Object 90818 (`ocpfVatProductPostingGroups`) correctly sources from Table 324.

**TDD/FRD updated:** Yes — both documents corrected from `(321)` to `(324)`.

---

### NOTES (not deviations — confirmed design decisions)

- **FlowFilter fields excluded:** All 24 source tables were scanned. Any field with type `FlowFilter` was excluded from the API pages. FlowFilter fields are virtual filter fields, not real data fields — they cannot be meaningfully returned in an OData response and are not part of the table's stored data.

- **BLOB fields excluded:** No raw BLOB fields were present in any Batch 1 source table. Policy applied cleanly with nothing to exclude.

- **Obsolete fields:** Several fields across Batch 1 tables carried `ObsoleteState = Pending` with removal versions ≤ 28.0 and were excluded per TDD Section 7.6 policy. No `ObsoleteState = Removed` fields were encountered (they no longer exist in the compiled table and cannot be referenced).

- **ToolTip sourcing:** Where the BC source table defined a `ToolTip` on a field, that tooltip was used directly. Where none was defined, a generic description was generated in the form *"Specifies the [field name] for this [table name] record."* This is consistent with BC's own API library convention.

### CORRECTION B1-05 — 44 Localization-Specific Fields Removed Across 5 Files

**Root cause:** The field extraction script filtered on `ObsoleteState` and field type but did not filter on field ID range. In BC, fields with IDs 10000–29999 are reserved for localization-specific content. These fields are physically present in the Base Application `.app` symbol file (which bundles W1 + NA + MX content) and were extracted alongside W1 fields.

**Localizations affected and fields removed:**

| Localization | Tables Affected | Example Fields Removed |
|---|---|---|
| CA (Canada) | G/L Account, G/L Entry, Cust. Ledger Entry | GIFI Code, STE Transaction ID, GST/HST |
| MX (Mexico — CFDI e-invoicing) | G/L Account, Cust. Ledger Entry, GL Setup, VAT Posting Setup | SAT Account Code, CFDI Enabled, PAC Code, CFDI VAT Exemption |
| NA/US | Cust. Ledger Entry, GL Setup, Vendor Ledger Entry | Tax Exemption No., Bank Rec. Adj. Doc. Nos., Deposit Nos. |

**Total removed:** 44 fields across 5 files (`API.ChartOfAccounts.al`, `API.CustLedgerEntries.al`, `API.GeneralLedgerEntries.al`, `API.GeneralLedgerSetup.al`, `API.VatPostingSetup.al`)

**Fields retained from the 10000+ range:** Fields 99000752–99000754 on `General Posting Setup` (Direct Cost Applied Account, Overhead Applied Account, Purchase Variance Account) are W1 Manufacturing module fields, not localization fields, and were correctly retained.

**Going forward:** All future batch generators will exclude fields with IDs 10000–89999 by default, retaining only the 99000000+ range for W1 Manufacturing fields on a case-by-case basis.

---

### CORRECTION B1-06 — IRS 1099 Fields (Vendor Ledger Entry) — Separate Entry

*(These two fields were caught and removed in the same pass as B1-05 above. Documented separately as they were the trigger for the broader audit.)*

**Fields removed:** `IRS 1099 Code` (field 10020), `IRS 1099 Amount` (field 10021) from Table 25.  
See B1-05 for full context.

---

### CORRECTION B1-05 (original) — IRS 1099 Fields Removed from Vendor Ledger Entries

**Fields removed:** `IRS 1099 Code` (field 10020), `IRS 1099 Amount` (field 10021) from Table 25 `Vendor Ledger Entry`

**Why:** Both fields carry `ObsoleteState = Pending` with `ObsoleteTag = '25.0'` and `ObsoleteRemovalVersion = '28.0'`, placing them squarely within the TDD Section 7.6 exclusion rule (`Pending` with removal ≤ 28.0 → exclude). They were included by the initial field extraction script because the conditional compilation block (`#if not CLEAN25`) presented them as Pending rather than Removed in the v27.5 symbol file.

**Additional context:** These are US localization fields (IRS = Internal Revenue Service) that Microsoft has moved to the separate **IRS Forms** app. They were never populated on W1 tenants. On US tenants, Microsoft is actively migrating data to the IRS Forms app. At v28 these fields will be physically removed from the table — keeping them would cause a compile failure at the next major upgrade.

**Decision:** Excluded permanently. US customers needing IRS 1099 data should consume it from the IRS Forms app, not from these deprecated columns. No v3.1 deferral warranted.

**File affected:** `API.VendorLedgerEntries.al`

---

### CORRECTION B1-03 — Four Entity Names Exceeded the 30-Character AL Identifier Limit

**AL rule:** Object names and identifiers must not exceed 30 characters.

The following names from the TDD exceeded this limit and were shortened using standard BC abbreviations (Gen = General, Bus = Business, Prod = Product, Dtld = Detailed, Ledg = Ledger):

| Original (TDD) | Length | Shortened | Length | Used in |
|---|---|---|---|---|
| `ocpfGeneralBusinessPostingGroups` | 32 | `ocpfGenBusPostingGroups` | 24 | Page name, EntitySetName |
| `ocpfGeneralBusinessPostingGroup` | 31 | `ocpfGenBusPostingGroup` | 23 | EntityName |
| `ocpfGeneralProductPostingGroups` | 31 | `ocpfGenProdPostingGroups` | 25 | Page name, EntitySetName |
| `ocpfDetailedVendorLedgerEntries` | 31 | `ocpfDtldVendorLedgEntries` | 25 | Page name, EntitySetName |

`ocpfGeneralProductPostingGroup` (EntityName, 30 chars) and `ocpfDetailedVendorLedgerEntry` (EntityName, 29 chars) were within the limit and unchanged.

**Impact:** The OData API URLs for these three endpoints change to use the shortened names. Since this library had no deployed consumers at time of fix, there is no breaking change.

**Files affected:** `API.GeneralBusinessPostingGroups.al`, `API.GeneralProductPostingGroups.al`, `API.DetailedVendorLedgerEntries.al`

**Going forward:** All entity names for future batches will be pre-checked against the 30-character limit before code generation.

---

### CORRECTION B1-04 — Missing `using` Directives Caused "Source Table Not Found" Errors

- **`using` directives required:** The TDD template did not include `using` directives. Because every AL file declares `namespace OnlyCopilotFans.OCPFAPIsv3;`, the compiler cannot resolve table names from other namespaces (all Microsoft base app tables) without an explicit `using` statement. Every generated file now includes one `using <Microsoft.Namespace>;` line immediately after the namespace declaration, sourced directly from the BC v27.5 symbol files. This is a mandatory AL requirement when namespaces are in use and will apply to all batches. The TDD template has been noted as incomplete in this regard.

- **Folder naming:** TDD Section 5 specified folder name `Batch1_CoreFinancial`. Changed to `CoreFinancial` per project owner instruction. All future batch folders will follow the pattern `<BatchName>` without a numeric prefix.

---
