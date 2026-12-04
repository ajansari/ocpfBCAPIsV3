# User Test Script
## OCPFAPIs v3.0 — Functional Testing Guide

**Version:** 1.0  
**Date:** 2026-06-09  
**Audience:** Functional consultants, BC administrators, QA testers  
**Prerequisite reading:** PostDevTDD.md (for API group URLs and entity names)

---

## Before You Start

### Environment Setup

| Item | Value |
|---|---|
| BC Environment | BC v27.5+ SaaS tenant |
| Extension | OCPFAPIs v3.0 installed (check **Extension Management**) |
| Permission Set | Your user assigned `OCPF - API ACCESS` (or one of the deprecated `OCPF - READ` / `OCPF - READ/WRITE`, which include it), plus table permissions: read-only ones (e.g. `D365 READ`) for read tests, ones with insert/modify/delete (e.g. `D365 BUS FULL ACCESS`) for write tests |
| Tool | Any OData client: Postman, Insomnia, browser, Power BI, curl |
| Base URL | `https://<your-tenant>.api.businesscentral.dynamics.com/v2.0/<tenant-id>/<environment>/api/OnlyCopilotFans` |

### Authentication
BC Online uses OAuth 2.0. Obtain a bearer token via your Azure AD app registration with `Financials.ReadWrite.All` or `API.ReadWrite.All` scope, or use Basic Auth with a BC web service access key for quick testing.

### URL Pattern
```
GET {baseUrl}/ocpf_{group}/v3.0/{entitySetName}
GET {baseUrl}/ocpf_{group}/v3.0/{entitySetName}({systemId})
POST {baseUrl}/ocpf_{group}/v3.0/{entitySetName}
PATCH {baseUrl}/ocpf_{group}/v3.0/{entitySetName}({systemId})
DELETE {baseUrl}/ocpf_{group}/v3.0/{entitySetName}({systemId})
GET {baseUrl}/ocpf_{group}/v3.0/$metadata
```

---

## Part 1 — Green Team Tests (Happy Path)

### GT-01 — Extension Installed and Accessible

**Goal:** Confirm the extension is installed and all six $metadata endpoints respond.

| Step | Action | Expected Result |
|---|---|---|
| 1 | Open BC → Extension Management | OCPFAPIs v3.0 shows as **Installed** |
| 2 | GET `.../ocpf_coreFinancial/v3.0/$metadata` | HTTP 200, XML CSDL document returned |
| 3 | GET `.../ocpf_masterData/v3.0/$metadata` | HTTP 200 |
| 4 | GET `.../ocpf_sales/v3.0/$metadata` | HTTP 200 |
| 5 | GET `.../ocpf_purchasing/v3.0/$metadata` | HTTP 200 |
| 6 | GET `.../ocpf_projectsAndAssets/v3.0/$metadata` | HTTP 200 |
| 7 | GET `.../ocpf_systemAndSetup/v3.0/$metadata` | HTTP 200 |
| 8 | Inspect any $metadata response | `EntityType` entries include `Org.OData.Core.V1.Description` annotations from Captions and ToolTips |

✅ **Pass criteria:** All 6 endpoints return HTTP 200 with valid CSDL XML containing entity type and property descriptions.

---

### GT-02 — Core Financial: Read GL Accounts

**Goal:** Confirm Chart of Accounts is readable and well-structured.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpf_coreFinancial/v3.0/ocpfChartOfAccounts` | HTTP 200, JSON array of G/L accounts |
| 2 | Note the `systemId` of any account | 36-character GUID (e.g., `"12345678-..."`) |
| 3 | GET `.../ocpfChartOfAccounts({systemId})` | HTTP 200, single account record |
| 4 | Confirm `no` field matches the G/L account number in BC | Values match |
| 5 | GET `.../ocpfChartOfAccounts?$select=no,name,accountType&$top=10` | HTTP 200, only 3 fields returned, max 10 records |
| 6 | GET `.../ocpfChartOfAccounts?$filter=accountType eq 'Posting'` | HTTP 200, only posting-type accounts returned |
| 7 | GET `.../ocpfGeneralLedgerEntries?$top=5&$orderby=postingDate desc` | HTTP 200, 5 most recent GL entries |

✅ **Pass criteria:** Reads succeed, OData query parameters work, data matches BC UI values.

---

### GT-03 — Core Financial: Dimension Set Entries

**Goal:** Confirm dimension data is accessible.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpf_coreFinancial/v3.0/ocpfDimensionSetEntries?$top=5` | HTTP 200, dimension set entries returned |
| 2 | Note a `dimensionSetId` value | Integer |
| 3 | GET `.../ocpfDimensionSetEntries?$filter=dimensionSetId eq {value}` | HTTP 200, all entries for that dimension set |
| 4 | Cross-reference with a GL entry in BC UI | Dimension values match |

✅ **Pass criteria:** Dimension set entries readable and filterable by set ID.

---

### GT-04 — Master Data: Read and Update a Customer

**Goal:** Confirm Customers endpoint is readable and writable.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpf_masterData/v3.0/ocpfCustomers?$top=1` | HTTP 200, one customer record |
| 2 | Note the `systemId` and current `paymentTermsCode` | Record values noted |
| 3 | PATCH `.../ocpfCustomers({systemId})` with body `{"paymentTermsCode": "10 DAYS"}` | HTTP 200, record updated |
| 4 | GET `.../ocpfCustomers({systemId})` | Updated `paymentTermsCode` returned |
| 5 | Revert: PATCH back to original value | HTTP 200, reverted |
| 6 | Open Customer Card in BC UI | Value matches what was set via API |

✅ **Pass criteria:** Customer readable and patchable; changes visible in BC UI.

---

### GT-05 — Master Data: Read Items with Filtering

**Goal:** Confirm Items endpoint handles common BI query patterns.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpf_masterData/v3.0/ocpfItems?$select=no,description,unitPrice,inventory&$top=20` | HTTP 200, 20 items with 4 fields |
| 2 | GET `.../ocpfItems?$filter=blocked eq false&$orderby=no` | HTTP 200, unblocked items ordered by No. |
| 3 | GET `.../ocpfItems?$filter=inventory gt 0` | HTTP 200, items with stock |
| 4 | Spot-check one item's `inventory` against BC Item Card | Values match |

✅ **Pass criteria:** FlowField `inventory` returns correctly via OData; filtering and ordering work.

---

### GT-06 — Sales: Create, Read, and Delete a Sales Order

**Goal:** Confirm open document endpoints support full CRUD.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpf_sales/v3.0/ocpfSalesOrders?$top=3` | HTTP 200, open sales orders |
| 2 | POST `.../ocpfSalesOrders` with body: `{"sellToCustomerNo": "<valid customer no>"}` | HTTP 201, new order created, `systemId` returned |
| 3 | Note the new order's `systemId` | GUID returned in response |
| 4 | GET `.../ocpfSalesOrders({systemId})` | HTTP 200, new order returned |
| 5 | PATCH the order with `{"yourReference": "TEST-API-001"}` | HTTP 200 |
| 6 | Verify order appears in BC → Sales Orders list | Order visible with correct reference |
| 7 | DELETE `.../ocpfSalesOrders({systemId})` | HTTP 204, no content |
| 8 | GET `.../ocpfSalesOrders({systemId})` | HTTP 404, order not found |

✅ **Pass criteria:** Full CRUD on open Sales Orders; changes visible in BC UI.

---

### GT-07 — Sales: Document Type Filtering Works Correctly

**Goal:** Confirm each Sales document type endpoint returns only the correct document type.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpf_sales/v3.0/ocpfSalesQuotes?$top=5` | HTTP 200, all records have Document Type = Quote |
| 2 | GET `.../ocpf_sales/v3.0/ocpfSalesOrders?$top=5` | All records have Document Type = Order |
| 3 | GET `.../ocpf_sales/v3.0/ocpfSalesInvoices?$top=5` | All records have Document Type = Invoice |
| 4 | GET `.../ocpf_sales/v3.0/ocpfSalesCreditMemos?$top=5` | All records have Document Type = Credit Memo |
| 5 | GET `.../ocpf_sales/v3.0/ocpfSalesBlanketOrders?$top=5` | All records have Document Type = Blanket Order |

✅ **Pass criteria:** Each endpoint returns only its designated document type; no cross-contamination.

---

### GT-08 — Posted Documents: Read-Only Confirmation

**Goal:** Confirm posted document endpoints return data but reject writes.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpf_sales/v3.0/ocpfPostedSalesInvoices?$top=3` | HTTP 200, posted invoices returned |
| 2 | Note a `systemId` | GUID noted |
| 3 | PATCH `.../ocpfPostedSalesInvoices({systemId})` with any body | HTTP 405 Method Not Allowed (or 400) |
| 4 | POST `.../ocpfPostedSalesInvoices` with any body | HTTP 405 Method Not Allowed |
| 5 | DELETE `.../ocpfPostedSalesInvoices({systemId})` | HTTP 405 Method Not Allowed |

✅ **Pass criteria:** Reads succeed; all writes rejected with appropriate HTTP error.

---

### GT-09 — Purchasing: Full Batch Read

**Goal:** Confirm all purchasing endpoints are accessible.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpf_purchasing/v3.0/ocpfPurchaseOrders?$top=3` | HTTP 200 |
| 2 | GET `.../ocpfPurchaseQuotes?$top=3` | HTTP 200 |
| 3 | GET `.../ocpfPurchaseBlanketOrders?$top=3` | HTTP 200 |
| 4 | GET `.../ocpfPostedPurchaseInvoices?$top=3` | HTTP 200 |
| 5 | GET `.../ocpfPostedPurchaseReceipts?$top=3` | HTTP 200 |

✅ **Pass criteria:** All purchasing endpoints respond with HTTP 200.

---

### GT-10 — Projects and Assets: Read

**Goal:** Confirm project and fixed asset data is accessible.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpf_projectsAndAssets/v3.0/ocpfProjects?$top=3` | HTTP 200, project (Job) records |
| 2 | GET `.../ocpfProjectTasks?$top=5` | HTTP 200, project task records |
| 3 | GET `.../ocpfFixedAssets?$top=5` | HTTP 200, fixed asset records |
| 4 | GET `.../ocpfGeneralJournalLines?$top=5` | HTTP 200 |
| 5 | GET `.../ocpfPriceListHeaders?$top=5` | HTTP 200 |

✅ **Pass criteria:** All endpoints respond; `ocpfProjects` returns Job table data.

---

### GT-11 — General Journal Lines: Write Test

**Goal:** Confirm General Journal Lines supports insert.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpf_projectsAndAssets/v3.0/ocpfGeneralJournalLines?$top=1` | Note an existing `journalTemplateName` and `journalBatchName` |
| 2 | POST `.../ocpfGeneralJournalLines` with template, batch, account, amount | HTTP 201, line created |
| 3 | Verify line appears in BC → General Journals | Line visible |
| 4 | DELETE the line via API | HTTP 204 |

✅ **Pass criteria:** Journal lines insertable and deletable via API.

---

### GT-12 — System & Setup: Company Information

**Goal:** Confirm singleton table returns exactly one record.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpf_systemAndSetup/v3.0/ocpfCompanyInformation` | HTTP 200, array with exactly **1 record** |
| 2 | Confirm `name` matches the company name in BC | Values match |
| 3 | GET with `$top=2` | Still returns 1 record (only one exists) |

✅ **Pass criteria:** Exactly one record returned; values match BC company setup.

---

### GT-13 — Permission Sets: Writes Depend on Table Permissions

**Goal:** Confirm that writes are governed by the caller's table permissions and by the endpoint, not by which OCPF permission set is assigned. The OCPF permission sets only grant permission to run the API pages.

| Step | Action | Expected Result |
|---|---|---|
| 1 | Sign in as a user with `OCPF - API ACCESS` and `D365 READ` only | Session established |
| 2 | GET `.../ocpf_masterData/v3.1/ocpfCustomers?$top=1` | HTTP 200 — read succeeds |
| 3 | PATCH a customer field; POST a new customer | Rejected (no modify/insert permission on the Customer table) |
| 4 | Replace `D365 READ` with `D365 BUS FULL ACCESS`, keeping `OCPF - API ACCESS` | Session established |
| 5 | PATCH the same customer field | HTTP 200 — the write succeeds; the OCPF set does not decide it |
| 6 | PATCH a record through a read-only endpoint, e.g. `ocpfGeneralLedgerEntries` | HTTP 405 for every caller |

✅ **Pass criteria:** Writes follow the table permissions (steps 3 and 5) and the endpoint's own rules (step 6), whichever OCPF set is assigned.

---

### GT-14 — $metadata Schema Quality Check

**Goal:** Confirm AI-readability of the $metadata document.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpf_coreFinancial/v3.0/$metadata` | HTTP 200, CSDL XML |
| 2 | Search XML for `Org.OData.Core.V1.Description` | Found on EntityType elements (from page Caption) |
| 3 | Check a property element | `Org.OData.Core.V1.Description` annotation present (from field ToolTip) |
| 4 | Feed $metadata to an AI tool (e.g., Claude, GPT-4) | AI can describe what each entity and field represents without prior knowledge |

✅ **Pass criteria:** Every entity type and property has a human-readable description annotation.

---

## Part 2 — Red Team Tests (Adversarial / Boundary)

### RT-01 — Invalid SystemId Key

**Goal:** Confirm graceful handling of a malformed or nonexistent key.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpfCustomers(00000000-0000-0000-0000-000000000000)` | HTTP 404 Not Found, clean error body |
| 2 | GET `.../ocpfCustomers(not-a-guid)` | HTTP 400 Bad Request |
| 3 | GET `.../ocpfCustomers(99999999-9999-9999-9999-999999999999)` | HTTP 404 Not Found |

✅ **Pass criteria:** No 500 errors; responses are clean HTTP 4xx with a message.

---

### RT-02 — Write to a Read-Only Endpoint

**Goal:** Confirm posted documents and ledger entries firmly reject all write operations.

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `.../ocpfPostedSalesInvoices` | HTTP 405 |
| 2 | PATCH `.../ocpfGeneralLedgerEntries({any valid id})` | HTTP 405 |
| 3 | DELETE `.../ocpfCustLedgerEntries({any valid id})` | HTTP 405 |
| 4 | POST `.../ocpfDimensionSetEntries` | HTTP 405 |
| 5 | POST `.../ocpfWarehouseEntries` | HTTP 405 |

✅ **Pass criteria:** All return 405; no modifications made in BC.

---

### RT-03 — Field That Doesn't Exist

**Goal:** Confirm OData rejects requests referencing non-existent fields.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpfCustomers?$select=no,nonExistentField` | HTTP 400 Bad Request |
| 2 | GET `.../ocpfCustomers?$filter=nonExistentField eq 'x'` | HTTP 400 Bad Request |
| 3 | PATCH `.../ocpfCustomers({id})` with `{"nonExistentField": "value"}` | HTTP 400 Bad Request |

✅ **Pass criteria:** BC OData rejects unknown field references cleanly.

---

### RT-04 — Cross-Document-Type Contamination

**Goal:** Confirm `SourceTableView` filters are enforced and cannot be bypassed via OData.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpfSalesOrders?$filter=documentType eq 'Quote'` | HTTP 200, **empty array** (no results — the filter is AND'd with the page filter) |
| 2 | GET `.../ocpfSalesQuotes?$filter=documentType eq 'Order'` | HTTP 200, empty array |
| 3 | POST `.../ocpfSalesOrders` with `{"documentType": "Quote", ...}` | Either HTTP 400, or record created as Order (BC overrides the filter) — document this behavior |

✅ **Pass criteria:** Server-side `SourceTableView` filter cannot be bypassed by OData `$filter`.

---

### RT-05 — Malformed Request Bodies

**Goal:** Confirm the API handles bad JSON gracefully.

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `.../ocpfSalesOrders` with body `{invalid json` | HTTP 400 Bad Request |
| 2 | POST `.../ocpfSalesOrders` with empty body `{}` | HTTP 400 or 201 with defaults applied — document actual behavior |
| 3 | PATCH `.../ocpfCustomers({id})` with `{"no": "INVALID_NO_THAT_DOES_NOT_EXIST"}` | BC validation error, HTTP 400 |
| 4 | POST `.../ocpfSalesOrders` with `{"sellToCustomerNo": "CUSTOMER_THAT_DOES_NOT_EXIST"}` | HTTP 400, BC validation error referencing the customer |

✅ **Pass criteria:** No 500 server errors; validation errors return 400 with meaningful messages.

---

### RT-06 — No Permissions

**Goal:** Confirm appropriate rejection when no permission set is assigned.

| Step | Action | Expected Result |
|---|---|---|
| 1 | Sign in as a user with **no OCPF permission sets** | Session established |
| 2 | GET `.../ocpfCustomers` | HTTP 403 Forbidden |
| 3 | Confirm error message references permissions | Error is actionable |

✅ **Pass criteria:** Clean 403 with no data leakage.

---

### RT-07 — OData Injection Attempt

**Goal:** Confirm $filter does not allow injection or schema disclosure.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpfCustomers?$filter=no eq '' or 1 eq 1` | HTTP 200 with filtered results, OR HTTP 400 — either is acceptable; should NOT return all records if the filter syntax is invalid |
| 2 | GET `.../ocpfCustomers?$filter=systemId ne null` | HTTP 200, standard filter behavior |
| 3 | GET `../$metadata?$filter=anything` | HTTP 400 (metadata does not support OData query params) |

✅ **Pass criteria:** No unexpected data disclosure; standard OData filter rules enforced.

---

### RT-08 — Large Result Set Handling

**Goal:** Confirm pagination works for high-volume tables.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpfGeneralLedgerEntries` (no $top) | HTTP 200, default page size returned (typically 100 records), `@odata.nextLink` present if more records exist |
| 2 | Follow `@odata.nextLink` | HTTP 200, next page of results |
| 3 | GET `.../ocpfGeneralLedgerEntries?$top=5000` | HTTP 200, BC may cap at its own max (typically 20,000) |
| 4 | GET `.../ocpfWarehouseEntries?$top=10` | HTTP 200, respects $top |

✅ **Pass criteria:** Pagination works; `@odata.nextLink` present when applicable; no timeouts on reasonable result sets.

---

### RT-09 — Concurrent Modification (Optimistic Concurrency)

**Goal:** Confirm PATCH uses ETag correctly to prevent overwriting concurrent changes.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpfCustomers({id})` | Note the `ETag` header value |
| 2 | PATCH with `If-Match: {etag}` header and a field change | HTTP 200, update succeeds |
| 3 | PATCH again using the **old** (stale) ETag | HTTP 412 Precondition Failed |
| 4 | PATCH without `If-Match` header | HTTP 200 (BC allows unconditional PATCH by default) |

✅ **Pass criteria:** ETag validation enforced when `If-Match` supplied; stale ETag rejected.

---

### RT-10 — Delete a Record With Dependencies

**Goal:** Confirm BC business rules block deletion of records with open entries.

| Step | Action | Expected Result |
|---|---|---|
| 1 | Find a Customer with open ledger entries | Note systemId |
| 2 | DELETE `.../ocpfCustomers({systemId})` | HTTP 400, BC error: customer has open entries |
| 3 | Find a Customer with no entries or transactions | Note systemId |
| 4 | DELETE `.../ocpfCustomers({systemId})` | HTTP 204, deleted successfully |
| 5 | GET `.../ocpfCustomers({systemId})` | HTTP 404, confirmed deleted |

✅ **Pass criteria:** Business rules enforced via HTTP 400 with meaningful error; clean deletions return 204.

---

## Part 3 — v3.1.5 Additions (time sheets, setup tables, dispute statuses, reminder entries)

These entities exist at `/v3.1/` only. Run them in a sandbox (the write tests change data).

### GT-15 — Module Setup Tables: One Record Each, Writable

**Goal:** Confirm every new setup page returns exactly one record and accepts a PATCH.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET each of `.../ocpf_sales/v3.1/ocpfSalesReceivablesSetup`, `.../ocpf_purchasing/v3.1/ocpfPurchasesPayablesSetup`, `.../ocpf_masterData/v3.1/ocpfInventorySetup`, `ocpfResourcesSetup`, `ocpfHumanResourcesSetup`, `ocpfMarketingSetup`, `.../ocpf_projectsAndAssets/v3.1/ocpfProjectsSetup`, `ocpfFaSetup`, `.../ocpf_systemAndSetup/v3.1/ocpfWarehouseSetup` | HTTP 200, exactly **1 record** each |
| 2 | PATCH `ocpfSalesReceivablesSetup({systemId})` with `{ "extDocNoMandatory": true }` (`If-Match: *`) | HTTP 200; the Sales & Receivables Setup page in BC shows the change |
| 3 | PATCH it back to the original value | HTTP 200 |
| 4 | GET `ocpfMarketingSetup` and look for `exchangeAccountPasswordKey` / `exchangeTenantIdKey` | Not present (deliberately excluded) |

✅ **Pass criteria:** One record per setup page; PATCH persists; the two secret-pointer fields are absent.

---

### GT-16 — Time Sheets: Read a Time Sheet End to End

**Goal:** Confirm a time sheet created and worked in BC is readable through every time sheet endpoint.

| Step | Action | Expected Result |
|---|---|---|
| 1 | In BC, pick a person resource with **Use Time Sheet**, a **Time Sheet Owner User ID** and a **Time Sheet Approver User ID** (both need a User Setup record). Run **Create Time Sheets** for one week | A time sheet `TS-…` exists |
| 2 | Open it, add a Resource line, enter 8 hours on one day, add a comment on the line | — |
| 3 | GET `.../ocpf_projectsAndAssets/v3.1/ocpfTimeSheetHeaders?$filter=no eq '<TS no.>'` | One record; `quantity` = 8, `openExists` = true |
| 4 | GET `ocpfTimeSheetLines?$filter=timeSheetNo eq '<TS no.>'` and `ocpfTimeSheetDetails?$filter=timeSheetNo eq '<TS no.>'` | One line (`status` = Open); one detail with `quantity` = 8 |
| 5 | POST `ocpfTimeSheetCommentLines` `{ "no": "<TS no.>", "timeSheetLineNo": 0, "lineNo": 20000, "comment": "API comment" }` | HTTP 201; the comment shows on the time sheet header in BC |
| 6 | Submit, approve and post the time sheet in BC; GET `ocpfTimeSheetPostingEntries?$filter=timeSheetNo eq '<TS no.>'` | Posting entries for 8 hours; the line now has `posted` = true |
| 7 | Run **Move Time Sheets to Archive** in BC; GET `ocpfTimeSheetHeaderArchives?$filter=no eq '<TS no.>'` and the line/detail/comment archives | The archived copies are returned |

✅ **Pass criteria:** Every stage of the time sheet is readable; the comment POST succeeds.

---

### GT-17 — Dispute Statuses and Reminder/Fin. Charge Entries

**Goal:** Confirm the collections entities read correctly and dispute statuses are writable.

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `.../ocpf_coreFinancial/v3.1/ocpfDisputeStatuses` `{ "code": "API-TEST", "description": "API test" }` | HTTP 201 |
| 2 | Set Dispute Status `API-TEST` on an open customer ledger entry in BC, then GET `ocpfCustLedgerEntries?$filter=disputeStatus eq 'API-TEST'` | That entry is returned |
| 3 | GET `.../ocpf_systemAndSetup/v3.1/ocpfReminderFinChargeEntries?$filter=customerEntryNo eq <entry no.>` for an entry that has been reminded | One row per issued reminder level, `type` = Reminder |
| 4 | Clear the dispute status in BC and DELETE `ocpfDisputeStatuses({systemId})` | HTTP 204 |

✅ **Pass criteria:** Dispute status round-trips; reminder entries match the customer entry's reminder history.

---

### RT-11 — v3.1.5 Read-Only Endpoints

**Goal:** Confirm the new read-only pages reject writes.

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `ocpfTimeSheetHeaders`, `ocpfTimeSheetLines`, `ocpfTimeSheetDetails` | HTTP 405 for each |
| 2 | PATCH `ocpfTimeSheetLines({systemId})` with `{ "jobNo": "<another project>" }` | HTTP 405; the line is unchanged in BC |
| 3 | PATCH `ocpfTimeSheetDetails({systemId})` with `{ "posted": false }` | HTTP 405 |
| 4 | POST `ocpfTimeSheetPostingEntries`, `ocpfTimeSheetHeaderArchives`, `ocpfTimeSheetLineArchives`, `ocpfTimeSheetDetailArchives`, `ocpfTimeSheetCmtLineArchives`, `ocpfReminderFinChargeEntries` | HTTP 405 for each |

✅ **Pass criteria:** Every write in this test is rejected and nothing changes in BC.

---

## Part 4 — v3.1.6 Additions (Warehouse & Inventory)

Base URL segment: `.../ocpf_warehouseAndInventory/v3.1/`. Run in a sandbox; the write tests change data.

### GT-18 — Transfer Orders: Create, Read, Update

**Goal:** Confirm a transfer order can be created and maintained through the API.

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `ocpfTransferOrders` `{ "transferFromCode": "<location A>", "transferToCode": "<location B>", "inTransitCode": "<in-transit location>" }` | HTTP 201; `no` assigned from Inventory Setup's Transfer Order Nos. |
| 2 | POST `ocpfTransferOrderLines` `{ "documentNo": "<no>", "lineNo": 10000, "itemNo": "<item>", "quantity": 5 }` | HTTP 201; `transferFromCode` copied from the header, `outstandingQuantity` = 5 |
| 3 | PATCH the line `{ "quantity": 7 }` | HTTP 200; `outstandingQuantity` = 7 |
| 4 | Release the order in BC, then PATCH the line `{ "quantity": 8 }` | Rejected by BC (status must be Open) |
| 5 | Reopen in BC, delete the order | — |

✅ **Pass criteria:** Order and line round-trip; a released order rejects changes.

---

### GT-19 — Item Journals and the Reclassification View

**Goal:** Confirm item journal lines can be written and the reclass view filters on Entry Type Transfer.

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `ocpfItemJournalTemplates?$filter=type eq 'Transfer'` | The reclassification template(s), e.g. `RECLASS` |
| 2 | GET `ocpfItemJournalBatches?$filter=journalTemplateName eq 'RECLASS'` | Its batches |
| 3 | POST `ocpfItemReclassJournalLines` `{ "journalTemplateName": "RECLASS", "journalBatchName": "<batch>", "lineNo": 10000, "postingDate": "<date>", "documentNo": "T-1", "itemNo": "<item>", "locationCode": "<A>", "newLocationCode": "<B>", "quantity": 1 }` | HTTP 201; `entryType` = Transfer |
| 4 | GET `ocpfItemJournalLines?$filter=journalTemplateName eq 'RECLASS'` | The same line appears |
| 5 | Open the Item Reclass. Journal in BC and post the line | Item ledger entries for the transfer |
| 6 | POST `ocpfItemJournalLines` with `entryType` = `Positive Adjmt.` into an item journal batch; GET `ocpfItemReclassJournalLines` | The positive adjustment does **not** appear in the reclass view |

✅ **Pass criteria:** Lines are created; the reclass view shows Transfer lines only; posting in BC works on API-created lines.

---

### GT-20 — Warehouse Documents: Update What a Worker Handles

**Goal:** Confirm warehouse lines accept the quantities a warehouse worker sets and lock everything else.

Use a location that requires receive **and** put-away (or a directed put-away and pick location such as `WHITE` in the demo company).

| Step | Action | Expected Result |
|---|---|---|
| 1 | In BC, release a purchase order for that location. GET `ocpfWarehouseRequests?$filter=sourceNo eq '<purchase order>'` | The released order is listed as an inbound request |
| 2 | In BC, create the warehouse receipt for the order. GET `ocpfWarehouseReceipts` and `ocpfWarehouseReceiptLines?$filter=no eq '<receipt no.>'` | Header and lines returned; `sourceNo` = the purchase order |
| 3 | PATCH a line `{ "qtyToReceive": 1 }` | HTTP 200; BC shows Qty. to Receive = 1 |
| 4 | Post the receipt in BC (this creates the put-away). GET `ocpfWarehouseActivityLines?$filter=no eq '<put-away no.>'` | Take and place lines returned |
| 5 | PATCH a place line `{ "qtyToHandle": 1 }` | HTTP 200 |
| 6 | Register the put-away in BC; GET `ocpfPostedWhseReceipts`, `ocpfPostedWhseReceiptLines`, `ocpfRegWhseActivityHeaders`, `ocpfRegWhseActivityLines` | The posted and registered documents are returned |

✅ **Pass criteria:** Quantities to handle are writable through the API and BC posts/registers with them.

---

### RT-12 — Warehouse & Inventory: Writes That Must Be Rejected

**Goal:** Confirm the guarded pages reject inserts, deletes, locked fields and writes to posted documents.

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `ocpfWarehouseActivityHeaders`, `ocpfWarehouseReceiptLines`, `ocpfWarehouseShipmentLines`, `ocpfWarehouseActivityLines` | Rejected (insert not allowed) |
| 2 | DELETE a line through `ocpfWarehouseShipmentLines` | Rejected (delete not allowed) |
| 3 | PATCH a warehouse receipt line `{ "sourceNo": "<another order>" }` and a warehouse activity line `{ "itemNo": "<another item>" }` | Rejected (field not editable); lines unchanged |
| 4 | PATCH a warehouse receipt `{ "receivingNo": "<an existing posted receipt no.>" }` and a warehouse shipment `{ "createPostedHeader": false }` | Rejected (field not editable) |
| 5 | PATCH an item journal line `{ "correction": true }` and an activity line `{ "quantity": 99 }` | Rejected (field not editable) |
| 6 | POST or PATCH any of `ocpfPostedTransferShipments`, `ocpfPostedTransferReceipts`, `ocpfPostedDirectTransfers`, `ocpfPostedWhseReceipts`, `ocpfPostedWhseShipments`, `ocpfRegWhseActivityHeaders`, `ocpfPostedInvtPutAways`, `ocpfPostedInvtPicks`, `ocpfRegInvtMovements`, `ocpfWarehouseRequests` (and their line pages) | HTTP 405 |

✅ **Pass criteria:** Every write in this test is rejected and nothing changes in BC.

---

## Part 5 — v3.1.7 Additions (bins, inventory documents, user setup)

### GT-21 — Bins and Bin Contents

| Step | Action | Expected Result |
|---|---|---|
| 1 | In BC, on a location with **Bin Mandatory**, create bin `API-01` | — |
| 2 | GET `.../ocpf_warehouseAndInventory/v3.1/ocpfBins?$filter=locationCode eq '<loc>'` | `API-01` returned |
| 3 | PATCH the bin `{ "description": "API test bin", "maximumCubage": 10 }` | HTTP 200 |
| 4 | POST `ocpfBinContents` `{ "locationCode": "<loc>", "binCode": "API-01", "itemNo": "<item>", "unitOfMeasureCode": "<base UoM>", "fixed": true, "maxQty": 50 }` | HTTP 201; the bin content shows on the item's Bin Contents in BC |
| 5 | GET `ocpfZones` at a directed put-away and pick location (e.g. `WHITE`) | Its zones returned |

✅ **Pass criteria:** Bins are readable and updatable; bin contents can be created.

---

### GT-22 — Inventory Receipt and Shipment Documents

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `.../ocpf_warehouseAndInventory/v3.1/ocpfInvtReceipts` `{ "locationCode": "<loc>" }` | HTTP 201; `documentType` = Receipt, `no` from Inventory Setup's Invt. Receipt Nos., `postingDate` = work date (PATCH it afterwards to back-date) |
| 2 | POST `ocpfInvtReceiptLines` `{ "documentNo": "<no>", "lineNo": 10000, "itemNo": "<item>", "quantity": 4, "unitCost": 10 }` | HTTP 201; `locationCode` copied from the header |
| 3 | GET `ocpfInvtShipments?$filter=no eq '<no>'` | No record (the receipt is not a shipment) |
| 4 | Post the receipt in BC; GET `ocpfPostedInvtReceipts?$filter=receiptNo eq '<no>'` and `ocpfPostedInvtReceiptLines` | The posted receipt and its line |

✅ **Pass criteria:** Receipt and line created through the API post in BC; views keep receipts and shipments apart.

---

### GT-23 — User Setup (read-only)

| Step | Action | Expected Result |
|---|---|---|
| 1 | GET `.../ocpf_systemAndSetup/v3.1/ocpfUserSetup` | One row per configured user, with posting ranges and approval limits |
| 2 | PATCH any row `{ "allowPostingTo": "<date>" }`, even as a caller with SUPER | HTTP 405; nothing changes |

✅ **Pass criteria:** User Setup is readable and cannot be changed through the API.

---

### RT-13 — v3.1.7 Writes That Must Be Rejected

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `ocpfZones`, `ocpfBins` | Rejected (insert not allowed) |
| 2 | PATCH an inventory receipt `{ "status": "Released" }` and `{ "postingNo": "X-1" }`, and a receipt line `{ "locationCode": "<other>" }` | Rejected (field not editable) |
| 2b | POST or PATCH `ocpfUserSetup` | HTTP 405 |
| 3 | POST or PATCH `ocpfPostedInvtReceipts`, `ocpfPostedInvtReceiptLines`, `ocpfPostedInvtShipments`, `ocpfPostedInvtShipmentLines` | HTTP 405 |

✅ **Pass criteria:** Every write in this test is rejected and nothing changes in BC.

---

## Part 6 — v3.1.8 (permission sets)

### GT-24 — OCPF - API ACCESS and the Deprecated Sets

| Step | Action | Expected Result |
|---|---|---|
| 1 | Before upgrading, note a user assigned `OCPF - READ` (or `OCPF - READ/WRITE`) who can GET `ocpfCustomers` | HTTP 200 |
| 2 | Upgrade the extension to 3.1.8.0 | — |
| 3 | Repeat the GET as that user, without changing assignments | HTTP 200 — the deprecated set still works |
| 4 | In BC, open **Permission Sets**: find `OCPF - API ACCESS`, `OCPF - READ`, `OCPF - READ/WRITE` | API ACCESS captioned *OCPF APIs - API page access*; the other two *Deprecated: use API ACCESS* |
| 5 | Assign a new user only `OCPF - API ACCESS` plus `D365 READ`; GET `ocpfItems` | HTTP 200 |
| 6 | Remove `OCPF - API ACCESS` from that user (no OCPF set left); GET `ocpfItems` | Compare with RT-06 |

✅ **Pass criteria:** Existing assignments survive the upgrade; the new set grants endpoint access on its own.

---

## Part 7 — v3.1.9 Additions (warehouse setup, item variants and tracking, lookup tables)

### GT-25 — Warehouse Setup Lists

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `.../ocpf_warehouseAndInventory/v3.1/ocpfBinTypes` `{ "code": "API-BT", "description": "API bin type", "pick": true }` | HTTP 201; the bin type shows on BC's Bin Types page |
| 2 | POST `ocpfWarehouseEmployees` `{ "userId": "<a BC user>", "locationCode": "<loc>" }` | HTTP 201; that user can open warehouse documents at the location |
| 3 | POST `ocpfPutAwayTemplates` `{ "code": "API-PAT" }`, then `ocpfPutAwayTemplateLines` `{ "putAwayTemplateCode": "API-PAT", "lineNo": 10000, "findFixedBin": true }` | HTTP 201 twice; the line shows on the template in BC |
| 4 | POST `ocpfTransferRoutes` `{ "transferFromCode": "<loc A>", "transferToCode": "<loc B>", "inTransitCode": "<in-transit loc>" }`; create a transfer order from A to B in BC | The order gets the in-transit code from the route |
| 5 | GET `ocpfWarehouseRegisters?$top=5&$orderby=no desc` | The latest registering runs, with their warehouse entry ranges |

✅ **Pass criteria:** Setup lists can be created through the API and BC uses them.

---

### GT-26 — Item Variants, References and Lot/Serial/Package Information

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `.../ocpf_masterData/v3.1/ocpfItemVariants` `{ "itemNo": "<item>", "code": "RED", "description": "Red" }` | HTTP 201; the variant shows on the item in BC |
| 2 | POST `ocpfItemReferences` `{ "itemNo": "<item>", "variantCode": "RED", "referenceType": "Bar Code", "referenceNo": "0123456789" }` | HTTP 201; scanning or entering the reference on a sales line finds the item and variant |
| 3 | POST `.../ocpf_warehouseAndInventory/v3.1/ocpfLotNumbers` `{ "itemNo": "<lot-tracked item>", "lotNo": "LOT-API-1", "description": "API lot" }`; PATCH `{ "blocked": true }` | HTTP 201, HTTP 200; BC refuses to post the blocked lot |
| 4 | GET `ocpfLotNumbers?$filter=itemNo eq '<item>'` for a lot with stock | `inventory` shows the lot's quantity (computed) |
| 5 | GET `.../ocpf_masterData/v3.1/ocpfItemRegisters?$top=1&$orderby=no desc` after posting an item journal | The register with the item ledger entry range of that posting |

✅ **Pass criteria:** Variants, references and lot information created through the API work in BC; computed fields are filled.

---

### GT-27 — Number Series and Lookup Tables

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `.../ocpf_systemAndSetup/v3.1/ocpfNoSeries` `{ "code": "API-NOS", "description": "API series", "defaultNos": true }`, then `ocpfNoSeriesLines` `{ "seriesCode": "API-NOS", "lineNo": 10000, "startingNo": "API0001" }` | HTTP 201 twice |
| 2 | In BC, set `API-NOS` as a customer number series and create a customer | The customer gets `API0001`; GET the line shows `lastNoUsed` = `API0001` |
| 3 | POST `ocpfReasonCodes`, `ocpfSourceCodes`, `ocpfReturnReasons` with a new code each | HTTP 201; each shows on its BC list page |
| 4 | POST `.../ocpf_masterData/v3.1/ocpfShippingAgents` `{ "code": "API-SA", "name": "API Carrier" }`, then `ocpfShippingAgentServices` `{ "shippingAgentCode": "API-SA", "code": "NEXTDAY", "shippingTime": "1D" }` | HTTP 201 twice |
| 5 | GET `ocpfCustomerPriceGroups`, `ocpfItemDiscountGroups`, `ocpfTransactionTypes`, `ocpfAreas` | The codes set up in BC are returned |

✅ **Pass criteria:** Lookup tables round-trip through the API, and a series created through the API numbers BC records.

---

### RT-14 — v3.1.9 Writes That Must Be Rejected

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST or PATCH `ocpfWarehouseRegisters`, `ocpfItemRegisters`, `ocpfResourceRegisters`, `ocpfProjectRegisters` | HTTP 405 |
| 2 | PATCH a lot `{ "inventory": 5 }` (computed) | Rejected; nothing changes |
| 3 | PATCH a number series line `{ "sequenceName": "X" }` | Rejected (not editable in BC) |

✅ **Pass criteria:** Every write in this test is rejected and nothing changes in BC.

---

## Part 8 — v3.1.10 Additions (journals, worksheets, physical inventory orders, cost accounting)

### GT-28 — Journal Templates, Batches and Lines

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `.../ocpf_masterData/v3.1/ocpfResourceJournalTemplates` `{ "name": "API-RJ", "description": "API resource journal" }`, then `ocpfResourceJournalBatches` `{ "journalTemplateName": "API-RJ", "name": "DEFAULT" }` | HTTP 201 twice; the template and batch show in BC |
| 2 | POST `ocpfResourceJournalLines` `{ "journalTemplateName": "API-RJ", "journalBatchName": "DEFAULT", "lineNo": 10000, "postingDate": "<date>", "documentNo": "API-RJ-1", "resourceNo": "<resource>", "quantity": 2 }` | HTTP 201; the line shows in the Resource Journal with the resource's unit cost and price filled in; post it in BC |
| 3 | Repeat steps 1–2 for `.../ocpf_projectsAndAssets/v3.1/ocpfProjectJournalTemplates` / `…Batches` / `…Lines` (with `jobNo` and `jobTaskNo`) and `ocpfFaJournalTemplates` / `…Batches` / `…Lines` (with `faNo`, `depreciationBookCode`, `faPostingType`, `amount`) | HTTP 201; the lines post in BC |
| 4 | POST `.../ocpf_coreFinancial/v3.1/ocpfCostTypes` `{ "no": "API-CT", "name": "API cost type" }`, `ocpfCostCenters` `{ "code": "API-CC", "name": "API center" }`, then a cost journal template, batch and line with `costTypeNo`, `costCenterCode` and `amount` | HTTP 201 each; the cost journal line posts in BC |
| 5 | GET `.../ocpf_projectsAndAssets/v3.1/ocpfPostedGenJournalLines?$top=5` after posting a general journal whose template has *Copy to Posted Jnl. Lines* | The posted copies are returned |

✅ **Pass criteria:** Every journal type can be set up and filled through the API, and BC posts the lines.

---

### GT-29 — Worksheets

| Step | Action | Expected Result |
|---|---|---|
| 1 | In BC, open a pick worksheet at a directed pick location and run *Get Warehouse Documents*. GET `.../ocpf_warehouseAndInventory/v3.1/ocpfWhseWorksheetLines?$filter=worksheetTemplateName eq '<pick template>'` | The pick worksheet lines are returned; movement worksheet lines are not |
| 2 | PATCH one of them `{ "qtyToHandle": 1 }` | HTTP 200; *Create Pick* in BC uses the new quantity |
| 3 | POST `ocpfMovementWorksheetLines` `{ "worksheetTemplateName": "<movement template>", "name": "<name>", "locationCode": "<loc>", "lineNo": 10000, "itemNo": "<item>", "fromBinCode": "<bin A>", "toBinCode": "<bin B>", "quantity": 1 }` | HTTP 201; the line shows in BC's movement worksheet |
| 4 | POST `.../ocpf_purchasing/v3.1/ocpfRequisitionLines` `{ "worksheetTemplateName": "<req template>", "journalBatchName": "<name>", "lineNo": 10000, "type": "Item", "no": "<item>", "quantity": 5, "vendorNo": "<vendor>" }` | HTTP 201; *Carry Out Action Message* in BC creates the purchase order |
| 5 | GET `.../ocpf_manufacturing/v3.1/ocpfStandardCostWorksheetLines` after *Suggest Item Standard Cost* in BC; PATCH `{ "newStandardCost": <value> }` | HTTP 200; *Implement Standard Cost Changes* in BC uses the new value |

✅ **Pass criteria:** Worksheet lines BC creates can be read and adjusted; lines BC lets users type in can be created.

---

### GT-30 — Physical Inventory Orders and Recordings

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `.../ocpf_warehouseAndInventory/v3.1/ocpfPhysInvtOrders` `{ "description": "API count", "locationCode": "<loc>" }` | HTTP 201 with a number from the Phys. Invt. Order Nos. series |
| 2 | In BC, run *Calculate Lines* and *Make New Recording* on the order. GET `ocpfPhysInvtOrderLines?$filter=documentNo eq '<order>'` and `ocpfPhysInvtRecordingLines?$filter=orderNo eq '<order>'` | The order lines (with `qtyExpectedBase`) and the recording lines are returned |
| 3 | PATCH each recording line `{ "quantity": <counted>, "recorded": true }` (lot-tracked items: one line per `lotNo`) | HTTP 200; the recording shows the counts in BC |
| 4 | In BC, finish the recording and the order, and post the order. GET `ocpfPostedPhysInvtOrders`, `ocpfPostedPhysInvtOrderLines` and `ocpfPhysInventoryLedgerEntries` | The posted order and the physical inventory ledger entries are returned |

✅ **Pass criteria:** Counts entered through the API post correctly from BC.

---

### RT-15 — v3.1.10 Writes That Must Be Rejected

| Step | Action | Expected Result |
|---|---|---|
| 1 | POST `ocpfWhseWorksheetLines`, `ocpfItemChargeAssignmentsPurch`, `ocpfItemChargeAssignmentsSales` | Rejected (no POST: BC creates these lines) |
| 2 | PATCH a pick worksheet line `{ "itemNo": "<other item>" }` or `{ "quantity": 99 }`; PATCH an item charge assignment `{ "appliesToDocNo": "X" }` | Rejected (locked, as on BC's pages) |
| 3 | POST or PATCH `ocpfWhsePickRequests`, `ocpfPostedPhysInvtOrders`, `ocpfPhysInventoryLedgerEntries`, `ocpfPostedGenJournalLines` | HTTP 405 |

✅ **Pass criteria:** Every write in this test is rejected and nothing changes in BC.

---

## Test Results Log

| Test | Result | Notes | Tester | Date |
|---|---|---|---|---|
| GT-01 | | | | |
| GT-02 | | | | |
| GT-03 | | | | |
| GT-04 | | | | |
| GT-05 | | | | |
| GT-06 | | | | |
| GT-07 | | | | |
| GT-08 | | | | |
| GT-09 | | | | |
| GT-10 | | | | |
| GT-11 | | | | |
| GT-12 | | | | |
| GT-13 | | | | |
| GT-14 | | | | |
| RT-01 | | | | |
| RT-02 | | | | |
| RT-03 | | | | |
| RT-04 | | | | |
| RT-05 | | | | |
| RT-06 | | | | |
| RT-07 | | | | |
| RT-08 | | | | |
| RT-09 | | | | |
| RT-10 | | | | |
| GT-15 | | | | |
| GT-16 | | | | |
| GT-17 | | | | |
| RT-11 | | | | |
| GT-18 | | | | |
| GT-19 | | | | |
| GT-20 | | | | |
| RT-12 | | | | |
| GT-21 | | | | |
| GT-22 | | | | |
| GT-23 | | | | |
| RT-13 | | | | |
| GT-24 | | | | |
| GT-25 | | | | |
| GT-26 | | | | |
| GT-27 | | | | |
| RT-14 | | | | |
| GT-28 | | | | |
| GT-29 | | | | |
| GT-30 | | | | |
| RT-15 | | | | |

---

## Known Behaviors to Document (Not Failures)

- **Company singleton (GT-12):** `ocpfCompanyInformation` always returns exactly one record. `$top=N` still returns 1.
- **FlowFields:** `balance`, `inventory`, `outstandingAmount` etc. are FlowFields — BC calculates them on read. They are slightly slower than stored fields on large result sets. Use `$select` to exclude them if not needed.
- **Document type filter + $filter AND:** OData `$filter` is applied *in addition to* the server-side `SourceTableView` filter. You cannot retrieve Orders from `ocpfSalesQuotes` regardless of what you put in `$filter`.
- **$expand not supported (v3.0):** Navigation properties between headers and lines are not configured. Use separate GET calls for header and line data.
- **ETag behavior:** BC returns ETags on GET responses. PATCH without `If-Match` succeeds (last-write-wins). Provide `If-Match` for optimistic concurrency control.
- **Time sheets are read-only (v3.1.5):** headers, lines and details are GET only. Create time sheets, enter hours, and submit/approve/post in BC; only comments can be written through the API.
- **Warehouse documents are created by BC (v3.1.6):** warehouse activities and receipt, shipment and activity lines are created by BC actions; the API updates them (and deletes all but shipment lines). Posting numbers and cost-adjustment fields are locked. Posting and registering stay in BC.
- **OCPF permission sets don't limit writes:** `OCPF - API ACCESS` (and the deprecated `OCPF - READ` / `OCPF - READ/WRITE`) only grant permission to run the API pages. A caller with any of them and write permissions on the tables can POST/PATCH/DELETE through every editable endpoint (GT-13).
- **Worksheets and journals don't run BC's page defaults (v3.1.10):** BC's journal and worksheet pages fill in the posting date, document number, source code and similar fields when a user adds a line. An API POST does not, so send them yourself. Calculating, carrying out, implementing, finishing and posting stay in BC.
- **Deleted records:** Once a record is deleted, its `systemId` is gone permanently. There is no recycle bin in the API.
