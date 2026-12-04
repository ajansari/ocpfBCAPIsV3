![OnlyCopilotFans Business Central API Catalog v3.1](images/new-banner-ocpfbcapiv3.png)

# OnlyCopilotFans Business Central API Catalog v3.1

**Publisher:** OnlyCopilotFans  
**API Version:** v3.1 (all endpoints also served at v3.0 for existing integrations)  
**App Version:** 3.1.10.0  
**Object Range:** 90800–91199  
**BC Version:** Business Central 2025 Wave 2 (v27.5+)  
**Date:** June 9, 2026 (v3.0) — updated July 7, 2026 (v3.1) — updated September 9, 2026 (v3.1.2, v3.1.3) — updated October 12, 2026 (v3.1.4) — updated December 3, 2026 (v3.1.5, v3.1.6, v3.1.7, v3.1.8, v3.1.9, v3.1.10)  
**Created by:** AJ Ansari ( [Email](mailto:aj@onlycopilotfans.com) | [LinkedIn](https://linkedin.com/in/ajansari) )

## Overview

**OCPF APIs** is a Microsoft Dynamics 365 Business Central extension that exposes 361 standard BC tables as OData v4 API endpoints. It is designed to be a comprehensive, ready-to-use API layer for integrations, reporting tools, and external applications that need reliable, structured access to Business Central data without requiring custom development per table.

Each API page maps directly to a standard BC source table and exposes every standard field from that table, with the deliberate exception of fields that are specific to country/region localizations. This keeps the API surface globally portable — the same endpoints and field set work consistently across any BC environment regardless of the localization installed.

> ## 🌐 [Website & Documentation](https://bcapi.ai/)
> Install button, searchable endpoint reference, schema, changelog and FAQ. Source of the site: [docs/](docs/).

## App package

The current build, `OnlyCopilotFans_OCPF APIs v3_3.1.10.0.app`, is in the repository root. Every earlier build (3.0.0.0 to 3.1.9.0) is kept in the [OlderAppVersions](OlderAppVersions/) folder.

## For full documentation, view Documentation.md in the [Documentation](https://github.com/ajansari/ocpfBCAPIsV3/blob/main/Documentation/Documentation.md) folder.

## Permissions

Assign **`OCPF - API ACCESS`**. It only grants permission to **run** the 361 API pages and contains no table permissions. The older `OCPF - READ` and `OCPF - READ/WRITE` are deprecated since 3.1.8. They now just include `OCPF - API ACCESS`, so existing assignments keep working; despite their names, neither ever limited writes.

Whether a caller can write is decided by:

- **The endpoint:** the 102 read-only endpoints reject every write, and some editable endpoints reject POST or DELETE or lock fields.
- **The caller's permissions on the underlying Business Central tables**, from their other permission sets.

For a read-only integration, assign `OCPF - API ACCESS` plus read-only table permissions such as `D365 READ`. For one that writes, assign `OCPF - API ACCESS` plus `D365 BUS FULL ACCESS`, `D365 AUTOMATION` or a narrower set with insert/modify/delete. Details: [Permission sets — what they do and what they don't](https://github.com/ajansari/ocpfBCAPIsV3/blob/main/Documentation/Documentation.md#permission-sets--what-they-do-and-what-they-dont).

## What changed

### v3.1.10 (December 2026)

**61 new entities**, v3.1-only, object IDs 91100–91160. Additive and non-breaking: no existing endpoint or field changed. The app's object range is widened to 90800–91199.

- **Every journal type:** resource, project, fixed asset, fixed asset reclassification, insurance and cost journals, each with templates, batches and lines. Also standard (saved) general and item journals, and posted general journal lines (read-only).
- **Worksheets:**
  - pick, put-away and movement worksheets;
  - bin and bin content creation worksheets;
  - requisition and planning worksheets, with planning components and routing lines;
  - standard cost worksheets.
- **Physical inventory orders and recordings,** with their expected and counted lot/serial/package tracking, the posted orders and recordings, and the physical inventory ledger (read-only).
- **Also new:**
  - item charge assignment (purchase and sales);
  - pick and put-away requests (read-only);
  - insurance policies;
  - cost types, cost centers and cost objects.
- Each endpoint allows what BC's own page allows. Pick/put-away worksheet lines and item charge assignments can be updated but not created, because BC creates them with its own functions; their item, bin, quantity and applies-to fields are locked. Calculating, carrying out, finishing and posting stay in BC.
- Catalog: **361 entities (259 editable / 102 read-only)**. `OCPF - API ACCESS` covers all 361. App version 3.1.9.0 → 3.1.10.0.

### v3.1.9 (December 2026)

**42 new entities**, v3.1-only. Additive and non-breaking: no existing endpoint or field changed. Most are lookup tables that existing entities already pointed to, for example a `variantCode`, `reasonCode` or `shippingAgentCode` that had nothing to look up.

- **Warehouse & Inventory:** warehouse employees (editable, as in BC), bin types, warehouse classes, special equipment, bin templates, put-away templates and their lines, transfer routes, warehouse reason codes, counting periods, lot/serial/package number information, and warehouse registers (read-only).
- **Master Data:** item variants, item references, item substitutions, manufacturers, item and customer discount groups, customer price groups, purchasing codes, responsibility centers, shipping agents and their services, tariff numbers, the five Intrastat code tables, work types, causes of absence, and item and resource registers (read-only).
- **Projects & Assets:** project registers (read-only). **System & Setup:** number series and their lines, source codes, reason codes, return reasons. **Purchasing:** over-receipt codes.
- On number series lines and item substitutions, fields come in the order BC needs them to validate correctly. A few BC behaviours are documented on the pages concerned (see the Documentation).
- Catalog: **300 entities (211 editable / 89 read-only)**. `OCPF - API ACCESS` covers all 300. App version 3.1.8.0 → 3.1.9.0.
- The app's object ID range (90800–91099) was full after this release; v3.1.10 widened it to 90800–91199.

### v3.1.8 (December 2026)

- **New permission set `OCPF - API ACCESS`:** lets a caller run all 258 API pages. Assign this one from now on.
- **`OCPF - READ` and `OCPF - READ/WRITE` are deprecated.** They now just include `OCPF - API ACCESS`, so users and groups already assigned to them keep their access after the upgrade. Their captions read *Deprecated: use API ACCESS*. They'll be removed in a future major version.
- No endpoint or field changed. App version 3.1.7.0 → 3.1.8.0.

### v3.1.7 (December 2026)

**12 new entities**, v3.1-only, object IDs 91063–91074. Additive and non-breaking: no existing endpoint or field changed.

- **Bins and zones** (Warehouse & Inventory): `ocpfZones`, `ocpfBins` and `ocpfBinContents`. Bin contents are fully editable. Zones and bins can be updated and deleted, but they're created from the location in Business Central, the same as in the client.
- **Inventory documents** (Warehouse & Inventory):
  - Editable: `ocpfInvtReceipts` and `ocpfInvtShipments`, with their lines, for adding or removing stock without a purchase or sale. Their `status` (released by a BC action) and `postingNo` (would override the posted number series) are locked, as are the line fields that posting takes from the header (location, dates, posting groups).
  - Read-only: the posted receipts and shipments with their lines.
- **User Setup** (System & Setup, read-only): `ocpfUserSetup`, per-user posting date ranges, posting policies and approval limits. It's read-only because these settings control what users may post and approve, and API permission sets can't separate read from write.
- **Key fields first:** on the inventory document lines and five 3.1.6 journal pages, the key fields now come before the other fields, so a POST validates them in the right order. Nothing else about those pages changed.
- Catalog: **258 entities (173 editable / 85 read-only)**. `OCPF - READ` covers all 258; `OCPF - READ/WRITE` covers 173. App version 3.1.6.0 → 3.1.7.0.

### v3.1.6 (December 2026)

**New Warehouse & Inventory category** (`ocpf_warehouseAndInventory`): **39 entities**, v3.1-only, object IDs 91024–91062. Additive and non-breaking: no existing endpoint or field changed.

- **Transfer orders:** `ocpfTransferOrders` and `ocpfTransferOrderLines` (editable), plus posted transfer shipments, receipts and direct transfers with their lines (read-only).
- **Item journals** (editable): templates, batches and `ocpfItemJournalLines` for every item journal type. `ocpfItemReclassJournalLines` is a view of the reclassification lines (Entry Type Transfer).
- **Warehouse journals** (editable): templates, batches and `ocpfWhseJournalLines`. `ocpfWhseReclassJournalLines` is a view of the reclassification lines (Entry Type Movement).
- **Warehouse documents:**
  - Editable: warehouse receipts and shipments, warehouse activities (put-aways, picks and movements, for both warehouse and inventory), and internal put-aways and picks.
  - Read-only: posted receipts and shipments, registered warehouse activities, posted inventory put-aways and picks, registered inventory movements, and warehouse requests.
- **Each API page allows what Business Central's own pages allow.** BC creates warehouse activities and receipt, shipment and activity lines with its own actions, so the API can update them but not create them. Shipment lines can't be deleted through the API either. Fields that tie a line to its source document stay locked, and so do fields BC protects in its own pages, such as the posting numbers on receipts and shipments and the cost-adjustment fields on item journal lines. A scanner or WMS can set quantities to handle, bins and lot/serial numbers, but can't re-point a line or redirect posting. Releasing, posting and registering stay in BC.
- Catalog: **246 entities (166 editable / 80 read-only)**. `OCPF - READ` covers all 246; `OCPF - READ/WRITE` covers 166. App version 3.1.5.0 → 3.1.6.0.

### v3.1.5 (December 2026)

**20 new entities**, v3.1-only, object IDs 91004–91023. Additive and non-breaking: no existing endpoint or field changed.

- **Time sheets** (Projects & Assets, 9 entities):
  - Read-only: `ocpfTimeSheetHeaders`, `ocpfTimeSheetLines`, `ocpfTimeSheetDetails` (hours per day), `ocpfTimeSheetPostingEntries`, and the archives `ocpfTimeSheetHeaderArchives`, `ocpfTimeSheetLineArchives`, `ocpfTimeSheetDetailArchives`, `ocpfTimeSheetCmtLineArchives`.
  - Editable: `ocpfTimeSheetCommentLines`.
  - Creating time sheets, entering hours, and submitting, approving and posting stay in Business Central. BC protects time sheets in its pages and actions, not in the tables. A plain API page can't add those checks, so direct writes could move approved hours to another project or post them twice.
- **Module setup tables** (9 editable, single-record entities): `ocpfSalesReceivablesSetup`, `ocpfPurchasesPayablesSetup`, `ocpfInventorySetup`, `ocpfResourcesSetup`, `ocpfHumanResourcesSetup`, `ocpfMarketingSetup`, `ocpfProjectsSetup` (BC's Jobs Setup), `ocpfFaSetup`, `ocpfWarehouseSetup`. Together with the General Ledger, Manufacturing, Assembly and Service Mgt. setup pages, every module in the catalog now has its setup table exposed.
- **Dispute Statuses** (Core Financial, editable): `ocpfDisputeStatuses`, the codes behind the `disputeStatus` field on customer ledger entries and posted sales invoices.
- **Reminder/Finance Charge Entries** (System & Setup, read-only): `ocpfReminderFinChargeEntries`, the log of issued reminders and finance charge memos per customer ledger entry.
- Six of the new read-only pages (posting entries, archives, reminder entries) use `DataAccessIntent = ReadOnly`. Catalog: **207 entities (146 editable / 61 read-only)**. `OCPF - READ` covers all 207; `OCPF - READ/WRITE` covers 146. App version 3.1.4.0 → 3.1.5.0.

### v3.1.4 (October 2026)

- **Production fields restored on `ocpfItems`** — in BC 27 the manufacturing fields moved from the `Item` table to the `Mfg. Item` table extension, so the Items endpoint had stopped exposing them. 13 fields are added back:
  - Editable: `productionBomNo`, `routingNo`, `productionBlocked`.
  - Computed on read: `costOfOpenProductionOrders`, `scheduledReceiptQty`, `plannedOrderReceiptQty`, `fpOrderReceiptQty`, `relOrderReceiptQty`, `plannedOrderReleaseQty`, `qtyOnProdOrder`, `qtyOnComponentLines`, `reservedQtyOnProdOrder`, `resQtyOnProdOrderComp`.
- Integrations and agents can now read an item's production BOM, routing, and production-blocked status, along with its open production order and component quantities.
- **Additive only** — no field removed or renamed; served at both `/v3.0/` and `/v3.1/`. `ocpfItems` field count 204 → 217; catalog unchanged at 187 entities. App version 3.1.3.0 → 3.1.4.0.

### v3.1.3 (September 2026)

- **New Access Control category** (`ocpf_accessControl`, 4 pages, v3.1-only, object IDs 91000–91003; app ID range extended to 90800–91099) — for automations, external apps, and agents that configure BC security:
  - `ocpfPermissionSets` (read) — every permission set in the environment: base, extension (AppSource/PTE), and tenant-defined, each with its `scope` and `appId`.
  - `ocpfPermissionSetPermissions` (read) — the fully expanded object-level permissions of any set.
  - `ocpfUsers` (read) — users and security groups (groups are the `AAD Group` / `Windows Group` rows; their `userSecurityId` is the group's assignee ID).
  - `ocpfPermissionSetAssignments` (read/write) — assign an existing permission set to a **user** (POST) or revoke it (DELETE). Requires SUPER or the SECURITY permission set.
- **What these endpoints can and cannot do** — you can list permission sets and their permissions and assign existing sets to individual users. You **cannot** create or edit custom (tenant) permission sets, add or change individual permissions, or assign a permission set to a **security group**; do those in the Business Central UI. See **Key characteristics → Access control endpoints** in [Documentation.md](https://github.com/ajansari/ocpfBCAPIsV3/blob/main/Documentation/Documentation.md) for the full boundary.
- Catalog: 187 entities (135 editable / 52 read-only). `OCPF - READ` covers all 187; `OCPF - READ/WRITE` covers 135. App version 3.1.2.0 → 3.1.3.0.

### v3.1.2 (September 2026)

- **18 pages corrected from read-only to editable** — setup and working-document entities that had been mis-marked as read-only now support POST/PATCH/DELETE: Projects, Project Tasks / Planning Lines / Posting Groups, Fixed Assets, FA Posting Groups, FA Depreciation Books, General Journal Templates & Batches, Price List Headers & Lines, Company Information, Document Attachments, Reminders (header/line), Finance Charge Memos (header/line), and Calendar Absence Entries. Catalog is now **134 editable / 49 read-only**; `OCPF - READ/WRITE` covers 134 pages.
- **`DataAccessIntent = ReadOnly` on the 49 immutable pages** — ledgers, registers, and posted documents now serve their GET queries from the SQL read-only replica, offloading reporting/extract load from the primary. Non-breaking; the only effect is a few seconds of replication lag on freshly written data. Applies to both `/v3.0/` and `/v3.1/`.
- **App version** 3.1.1.0 → 3.1.2.0. No endpoint or contract changes.

### v3.0 → v3.1 (July 2026)

v3.1 is an **additive, non-breaking** release — all v3.0 endpoints keep working unchanged.

- **Dual-versioned endpoints** — every existing API page is served at both `/v3.0/` and `/v3.1/` base URLs. New entities are published at v3.1 only, so **new integrations should use `/v3.1/`**.
- **170 missing standard fields restored on 22 existing entities** — v3.0's generator had skipped every field with parentheses in its name (e.g. `Credit Limit (LCY)` on Customer, `Cost Amount (Actual)` on Value Entry, and the `(LCY)`/`(Qty.)` flow fields on Customer, Vendor, Item, and ledger entities). These appear on both versions, which is additive and safe for existing OData clients.
- **65 new entities (v3.1 only)** — Ship-to Addresses, a new **Manufacturing** category (34 entities: work/machine centers, routings, production BOMs, production orders, capacity, and assembly management), and a new **Service Management** category (30 entities: service items, service documents, contracts, loaners, ledgers, and posted service documents).
- **5 more entities (v3.1.1)** — Vendor Bank Accounts (Master Data); Sales Line Discounts and Customer Invoice Discounts (Sales); Purchase Line Discounts and Vendor Invoice Discounts (Purchasing). The Sales Line Discount and Purchase Line Discount API pages remain available even though the underlying BC tables are marked for deprecation, because the V16 pricing model is still an opt-in feature in BC. We will adjust this in the future once Microsoft enables the new pricing tables by default.
- **Fixes & housekeeping** — corrected tooltips that had shifted onto neighboring fields, expanded permission sets (READ: 183 pages, READ/WRITE: 116), app version 3.1.1.0, and git tags `v3.0.0.0` / `v3.1.0.0` (diff them for the full contract delta).

The complete field-by-field delta is in [ChangeLog.md](https://github.com/ajansari/ocpfBCAPIsV3/blob/main/Documentation/ChangeLog.md).

## Roadmap

- ~~Service Management~~ — ✅ shipped in v3.1
- ~~Manufacturing (Production)~~ — ✅ shipped in v3.1 (including Assembly)
- ~~`DataAccessIntent = ReadOnly` on read-only pages, for read-replica offload~~ — ✅ shipped in v3.1.2 (also corrected 18 pages that should have been editable)
- ~~APIs for permission / access-control tables~~ — ✅ shipped in v3.1.3 as the `ocpf_accessControl` category: read access to permission sets, their permissions, and users; read/write assignment of existing permission sets to **individual users**. Creating custom permission sets and assigning to security groups are not included — see the Documentation "Access control endpoints" section.
- ~~Time Sheets~~ — ✅ shipped in v3.1.5: headers, lines, per-day details, comments, posting entries, and the four archive tables. Read access only, apart from comments (see the v3.1.5 notes above).
- ~~Module setup tables~~ — ✅ shipped in v3.1.5: Sales & Receivables, Purchases & Payables, Inventory, Resources, Projects (Jobs), Fixed Asset, Human Resources, Marketing, and Warehouse Setup.
- ~~Dispute Statuses~~ — ✅ shipped in v3.1.5
- ~~Reminder Entries~~ — ✅ shipped in v3.1.5 as `ocpfReminderFinChargeEntries`
- ~~Transfer orders, item and warehouse journals (including reclassification), and warehouse transaction documents~~ — ✅ shipped in v3.1.6 as the `ocpf_warehouseAndInventory` category
- ~~Bins, zones, bin contents, inventory receipt/shipment documents, User Setup~~ — ✅ shipped in v3.1.7
- ~~Warehouse employees, bin types and the other lookup tables existing entities point to (item variants, number series, reason/source codes, shipping agents, Intrastat codes, registers, lot/serial/package information)~~ — ✅ shipped in v3.1.9
- ~~Every remaining journal type, warehouse/requisition/planning/standard cost worksheets, physical inventory orders and recordings, item charge assignment, cost accounting~~ — ✅ shipped in v3.1.10

