ALPHA VI.5 — CALL ACCOUNTING RELIABILITY PILOT
Based on VI.4 and the November 30 first-shift diagnostic report. Focused source update; no new dependencies. Native Windows acceptance required.
- Scribe: fix local scope_record shadowing Black Box record(), which interrupted attachment and polling callbacks (including diagnostics and refresh). UTC-day and consent rules remain unchanged.
- Bridge: persist allowlisted wrap disposition at observed closure in an additive wrap_dispositions table in the existing bridge-evidence.sqlite3. Partial call starts still never create invented timing. A complete, unique Scribe interval can use a corroborating continuous partial Bridge checkpoint (start and wrap within 2.5 seconds, no competing checkpoints/observations, verified label/closure). Explicit serviced / not serviced results retain existing validation; unreadable long calls use the existing presumed-serviced policy only after that corroboration. Short uncertain calls remain pending. This adds no independent call rows, no CallIDs, and no changes to reviewed imports or the manual ledger. Optional corroboration read failures preserve other accounting evidence.
- Already recorded VI.4 partial checkpoints lack the new closure disposition evidence; do not retroactively guess their result. Review those records manually, and allow later authorized console synchronization to recover timing. A gap during WrapUp still requires review if closure cannot be established. Hold history for unmatched partial calls remains unknown.
- The Black Box retains validated VI.4 and VI.5 diagnostic events with their original versions. Export a fresh file after installation. Existing pre-update Vault backup covers the existing databases, including the additive evidence table. No restoration/pruning changes.
- No Intake Mode, automatic WrapUp layout, default English, UTC-scope relaxation, or dropdown changes in this focused reliability build. The suspected manual Compact trigger is not established; use Compact/Hide as required to access the agent form. No live XP or attendance activation.
- Install only after completing calls and closing WrapUp, during a safe break or off-shift. Export current diagnostic report if permitted; keep independent data/ backup and VI.4 ZIP. Exit WorkQuest explicitly (including tray), extract over the installed application folder; preserve data/, .venv/ and existing Echo assets. Run Run-Tests.bat. Reopen, confirm current UTC-day scope if required, verify Scribe diagnostics and Call History, and observe new calls. Never run two versions concurrently or restore an old database over new call records. If reverting, preserve current data before restoring VI.4 source; older software ignores the additive table.
- Portable test suite: 627 tests, 626 passed, 1 Qt integration skipped. New fixtures are synthetic. Windows/native reader, live workflow and UI acceptance are not verified here. No real user data included.

ALPHA VI.4 — THE BLACK BOX (DIAGNOSTIC PILOT)
Based on Windows-accepted VI.3. No new dependencies or database schema changes.
- System Monitor / The Black Box: Today or Yesterday (Mexico City local day), Refresh report, Export Engineering Report to a new JSON file. Preview is the same validated, privacy-limited report. Share only with appropriate authorization; never upload raw console, database, Notes or caption content. Nothing transmitted automatically.
- Technical events: startup/preflight/shutdown, exception count, Bridge sample changes, reader starts/stops/retries and interrupted candidate counts, waiting recovery, Scribe poll stages and aggregate saved/compared counts, Echo state/language selection/reset, Soundkeeper readiness, Vault operations, periodic aggregate accounting counters.
- Once per minute, sample Python RSS, summed accessible child RSS, child count, system CPU/RAM. These are sampled observations, not measured uptime, peak between samples, or verified attendance. Child RSS can include shared pages; system CPU is not process CPU. A language selection event does not prove subsequent captions were received. Some errors may be missed.
- Separate data/logs/blackbox.jsonl and three rotated siblings, 256 KiB per file (~1 MiB total). Fixed event/field allowlists, bounded numeric counters, no CallIDs, raw worker responses, captions, notes, browser contents, user paths, or exception messages. Export validates each record again. No diagnostic files in Vault recovery packages. Existing startup error logs unchanged. On journal I/O failure the journal skips writes for 60 seconds and reports a session error; operations continue. Diagnostic file writes and periodic lightweight sampling run on the GUI thread; native Windows overhead remains to be measured. Rotation may omit older events; no promise of complete coverage.
- No change to Bridge/Scribe reconstruction, date scope, permissions, financial calculations, attendance, Vault restoration/pruning, or layout behavior. Version bump triggers existing pre-update backup. No new automatic restoration. Keep VI.3 ZIP and independent data backup, exit completely before updating. If needed, preserve current data before reverting to VI.3; do not overwrite today's records with a stale backup.
- 611 tests: 610 passed, 1 Qt skipped in build environment; Windows acceptance is required. Run Run-Tests.bat, start WorkQuest, inspect System Monitor / The Black Box, export a report, verify history and Vault, and exit normally. If any test fails, use VI.3 for the shift.

ALPHA VI.3 — OPERATIONAL CONTINUITY PILOT
Based on Windows-accepted VI.2.2. No database schema changes or new dependencies.
- Dashboard title-bar close/minimize hides the dashboard; Companion and workers keep running. Show Dashboard and tray double-click restore it. Exit WorkQuest in the tray or Settings explicitly shuts down.
- Automatic Bridge sessions emit Unknown before changing bindings; an inaccessible bound window is released after ten seconds of Unknown status, followed by unique verified-page rediscovery. Explicitly selected windows never switch targets automatically. Process failure/stall retries use 5, 10, 15, 30, then 60 second delays while startup auto-connect and permission remain enabled. Stop, permission revocation, malformed responses and save failures stop observation; no automatic retry of invalid responses. Interrupted evidence is preserved as incomplete. Waiting recovery uses existing authorized Scribe evidence, otherwise starts a new timer; it does not assume a gap was Available. No new interrupted-call stitching.
- Vault still preview (no restoration/pruning); pre-update protection remains enabled. No changes to accounting, captions, or progression logic.
- Keep the accepted VI.2.2 ZIP and an independent data backup. Exit explicitly before updating; never run two versions together. If reverting after new calls, first preserve current data, then overwrite application source with VI.2.2 (no schema changes here); do not replace current data with a stale backup. Retain permitted status-only evidence and use the old work tools if the pilot interferes with interpreting. Do not share raw logs or confidential notes/captions.
- 602 tests: 601 passed, one Qt integration skipped in the build environment. Native Windows UIA/Qt and live reconnect require validation. Run Run-Tests.bat and verify both title-bar actions and explicit exit before the shift.

ALPHA VI.2.2 — VAULT ACCEPTANCE TEST CORRECTION (PREVIEW)
The Windows Qt integration test previously expected the Vault catalogue to remain unchanged after a console batch import. That import deliberately creates a safety package. The test now checks the exact pre-update, safety and manual package set, original package hashes, pre-import snapshot contents and isolated destination. Added a standalone regression for the same lifecycle. No functional Vault or Companion changes; only the release identifier, tests and notes changed. The Qt integration test still requires Windows validation. Keep independent data backups. Restoration and pruning remain disabled.

ALPHA VI.2.1 — COMPANION REFINEMENT / VAULT PREVIEW
Earnings and Progress now occupy separate full metric slots; Shift Streak remains on the Dashboard only. Earnings displays USD/MXN estimate and configured optimal goal, with red below 50%, yellow at 50–<80%, green at 80%+, neutral for unknown evidence. Progress uses the same thresholds against scheduled working minutes and stays neutral on rest days. MIN goals remain minutes. Qt startup regression fixture now explicitly runs preflight on an isolated seeded database and verifies manual backup. Restoration and pruning remain disabled.

WORKQUEST 0.4.0-alpha.6.2.1 — ALPHA VI.2 / WORKSPACE AND VAULT FOUNDATION (PREVIEW)
================================================================================
IMPORTANT: keep a verified independent copy of data/ before extracting the ZIP.
This is a cumulative source release over Alpha VI.1, not a final Vault release.
Exit WorkQuest completely, including the tray process, and close engineering labs
before updating. Preserve data/, .venv/, and installed Echo assets. No new dependencies.

WORKSPACE
- Normal launch: compact full-width bottom Companion, dashboard initially hidden.
  Show/Hide Dashboard coordinates the dashboard client rectangle above a visible
  bottom dock. Independent windows, worker lifetimes, hotkeys and device selection
  are preserved. Existing explicit adaptive layout choices are retained; Automatic
  is compact while Available, expands for OnCall/WrapUp. Unknown does not cause expansion.
- PROGRESS occupies the former Shift Streak slot. The
  numerator is the whole recorded connected minutes (completed effective calls;
  hold included, pending disposition included if timing is known, conflicts excluded).
  It is not rounded payable minutes, attendance or the ongoing call chronometer.
  Denominator: all regular and committed additional working minutes for the local
  day, excluding breaks/lunch. No schedule or unavailable evidence uses a dash.
  Values can exceed the denominator. Financial goals are unchanged.
- Fixed shutdown's obsolete reset_test() reference (VI.1 Windows test failure).

THE VAULT — FIRST STAGE
- Dedicated page, manual verified .wqvault packages, SQLite online backups and
  SHA-256 verification. Explicit six-file allowlist: workquest.sqlite3,
  calls-import.sqlite3, calls-observed.sqlite3, calls-archives.sqlite3,
  scribe-events.sqlite3, bridge-evidence.sqlite3. No logs, captions, raw console,
  temporary Notes, demo stores, source files or external Excel workbooks included.
- Packages are NOT encrypted. Store them only in approved secure local locations.
  The default primary directory is %LOCALAPPDATA%/WorkQuest/Vault/<installation-id>.
  Secondary folder selection is explicit; a marker identifies the selected folder,
  not a hardware serial number. No cloud integration. Synchronization validates
  the copies; existing conflicting destination files are never overwritten.
- Before startup schema writes: if upgrading from an unrecognized version, verify
  current databases and make a pre-update recovery package. An unclean exit triggers
  integrity checks; failure blocks initialization rather than replacing data.
  Startup logs may be written separately by the existing launcher.
- Daily checks at five-minute intervals and normal exit; eligible only after final
  scheduled/committed period and verified Unavailable status, no pending wrap-up.
  Unknown/Available/Attempted/OnCall/WrapUp postpone automatic maintenance. Manual
  backups require user confirmation that no calls are being handled or accepted.
  Snapshot and compression run synchronously during eligible maintenance, not during
  ordinary calls. Windows runtime performance has not been measured.
- Safety packages precede manual console and historical workbook batch imports.
  This is not yet protection before every potentially destructive operation.
- Full restore, crash-safe restoration rollback, automatic retention/pruning,
  protected points, secondary hardware identification, and user-configurable
  backup policy controls are NOT implemented yet. Packages accumulate for now.
  Do not rely on this preview as your only recovery mechanism. Keep manual copies.
  No automatic restoration, destructive recovery, or database deletion is provided.

VALIDATION
589 tests collected in the build environment; 588 passed and one Qt test skipped
because PySide6 is unavailable. The updated Qt integration test must run on the
actual Windows installation. No real database or live interpreting session used.

WORKQUEST 0.4.0-alpha.6.1 — ALPHA VI.1 / OPERATIONAL CONSOLIDATION
=====================================================================
SIMULATION RETIREMENT
This cumulative release is based on Alpha V.9. Before extracting it, exit WorkQuest
completely (including its tray icon) and close any separate engineering labs. Make
an independent copy of the entire existing data/ directory; verify that the copy
is readable and contains the original files. Retain the previous source ZIP for
rollback. Extract over the existing installation, preserving data/, .venv/, and
local Echo assets. Launch normally. No new dependencies or schema changes.

The normal workspace no longer exposes a Simulation checkbox, simulated clock,
fictional earnings/attendance/call registry, synthetic Bridge test, simulated
Companion controls, XP sandbox, simulated achievement/theme controls or fictional
Native Echo start action. The main Window no longer opens or initializes the
three legacy demo databases. It uses the existing real data paths and local time.
A read-only false-mode compatibility adapter remains for permission guards in
older components; it is not a switch, widget, or test environment.

Legacy data is intentionally NOT moved, renamed, merged, opened, or deleted by
this update. calls-demo.sqlite3, attendance-demo.sqlite3 and chronicles-demo.sqlite3
may remain in data/ harmlessly. If you want to archive them separately, close all
WorkQuest processes, verify your backup first, then move only those three named
legacy databases (and their matching -wal/-shm/-journal sidecars, if present) to
an archive folder outside data/. Do not move workquest.sqlite3 or any operational
registry. There is no migration of fictional data into real records.

The Guardian, Chronicles and Armory retain their intended places. Real attendance,
XP, streak accrual and behavioral enforcement are still not implemented; their
interfaces are honest placeholders/catalogs rather than fake progress. Holiday
Truce, regular and additional schedules, all live permissions, appearance, manual
ledger, Call History, Scribe/Bridge, Archives, Observatory, Soundkeeper, Holdkeeper
and authorized temporary Notes/Echo remain operational features from V.9. No changes
are intended to live accounting/reconciliation, scheduling rules, or database schema.

Engineering retains isolated pure model/regression tests and standalone Echo labs.
Legacy simulation source modules remain available for tests and future attendance
integration, but are not launched by the production workspace. The original V.9
GUI simulation scripts are archived in engineering_lab/legacy_alpha_v9 as historical
fixtures; current smoke launchers invoke the new isolated production Qt test. That
new test injects a fixed clock, mock audio and temporary data directory, and checks
that legacy files remain byte-for-byte unchanged. It never touches real work data.

VALIDATION: 575 executable tests passed, 1 Qt integration test skipped (PySide6
not installed in build environment); Python compilation passed. The actual Windows
GUI, UIA, device controls and live operation must be validated on the workstation.
After launch, verify Overview, Call History, Analytics, Schedule, saved appearance,
Companion layout and permissions; compare known totals against V.9. Run Run-Tests.bat
with the existing virtual environment and report any failing test. No active call
should be in progress during installation. The Vault is planned for Alpha VI.2,
not included here. Keep your independent backup until it is implemented and tested.

---- HISTORICAL RELEASE NOTES (older instructions may describe retired features) ----

WORKQUEST 0.4.0-alpha.5.9 — ALPHA V.9 / DYNAMIC SCHEDULING

Update over the existing installation; preserve data/, .venv/ and local Echo assets.
Back up data/ before updating. Schedule > Edit future regular schedule: pick an effective date,
Load effective week if you change that date, select permanent / temporary / one-day scope,
edit Work / Break / Lunch rows and Save. Empty days are rest days. Today and earlier are
protected; no overnight periods. A later save takes precedence over earlier rules on the
selected dates, including planned future overrides; temporary changes expire. Existing
confirmed additional commitments must be resolved in Weekly Planning before a conflicting
regular schedule can be saved. Additional commitments remain Mon–Sat only and must follow
regular periods. Live and Simulation plans are separate. No employer actions or live XP.
Observatory monthly headers sort numerically in both directions; unknown payable totals
remain last. Schedule comparison can load the effective regular week into A (hypothetical).
The historical Chronicles demo ledger remains its original fixed-template sandbox.

WORKQUEST 0.4.0-alpha.5.8.1 — ALPHA V.8.1 / OBSERVATORY STARTUP HOTFIX
======================================================
Cumulative update from Alpha V.8 (also compatible with V.7.1). Close WorkQuest, back up data/, extract
into the existing installation, preserving data/, .venv/ and local Echo assets.
No workbook reimport, new dependencies, schema changes or changes to live
Bridge/Scribe observation, waiting recovery, manual ledger or attendance/XP.

STARTUP HOTFIX
- Rename Observatory's metric selector so it does not shadow QWidget.metric,
  which Qt uses during application-wide style updates.
- Initialize the optional page on first navigation, not during dashboard startup.
  If its constructor raises a Python exception, show a local failure message
  and log only exception type/source frames; the dashboard remains accessible.
- No live observation, timing, call history or database changes.

THE OBSERVATORY (Historical Analytics in Obsidian themes)
- Open the new sidebar page in Live mode with Call History review authorized.
  Revoking review permission or entering Simulation clears the analytical view.
  Data is a snapshot; open the page again or click Refresh for new calls.
- All records, this month, last month or custom inclusive local start dates;
  optional weekday filter. Mexico City timezone, same effective registry as
  Call History, with Scribe evidence included only while authorized.
- Overview: calls, connected minutes, payable minutes, estimated USD, average
  connected duration and number of dates with calls. Distinguishes serviced,
  presumed serviced, not serviced, pending and excluded conflicts.
- Monthly table with relative USD bars, weekday/hour heatmap with five metrics,
  and connected duration distribution. Pending payable values are not assumed
  zero. Conflicting rows are excluded. A blank heatmap cell does not establish
  that no call demand existed. No payroll, attendance or utilization inference.
- Schedule comparison: two editable weekly schedules. Enter comma-separated
  local HH:MM-HH:MM working windows, excluding breaks; blank means rest day.
  Use 24:00 only as the end of a day, and split overnight periods at midnight.
  The default A is the existing regular template; B is an illustrative split
  with weekday evening work and the same Saturday. Neither changes Campaigns.
  Click Compare schedules after editing. Each recorded call is attributed in
  full to the window containing its start, including calls spanning a break.
  A/B results are observed historical coverage, not hypothetical earnings or
  an estimate of profitability; missing attendance means no defensible demand
  rates or earnings per worked hour. Weekly planned hours describe the entire
  hypothetical week regardless of filters. Schedule edits are session-only.
- Earnings use the existing $0.14 USD per payable minute estimate; no historical
  currency conversion or rate forecasting added. No user data packaged.

Validation: 552 tests run (551 passed, one skipped). January and November sample
workbooks produced 535 calls, 6,767 payable minutes and 6 pending; heatmap and
monthly/duration totals agree with the effective registry. Python compilation
verified. PySide6/Windows GUI acceptance must be performed on the laptop.
Interrupted Call Reconstruction remains approved but deferred for live testing.

WORKQUEST 0.4.0-alpha.5.7.1 — ALPHA V.7.1 / STARTUP CONTINUITY
=================================================================
Cumulative hotfix from Alpha V.7. Close WorkQuest between calls, back up
 data/, and extract over the existing installation. Keep data/, .venv/,
and local Echo assets. No historical calls need to be reimported.

THE SCRIBE — startup continuity
- Authorization and a separate automatic-reconnect preference persist locally.
- Enable the new startup checkbox once. Confirm a fresh UTC-day console; when
  enabled, automatic selection begins upon confirmation. A successful verified
  attachment saves the UTC date and local window/process identity. Reopening
  WorkQuest on the same UTC day with that same console can reconnect without
  asking again. Startup attempts retry up to three times if a console is missing.
- No timestamps are accepted until the verified console matches saved scope
  or the user has explicitly confirmed the current scope. A different console,
  changed UTC day, or revoked authorization invalidates confirmation. The
  clock-only log has no dates; a new day still requires explicit confirmation.
  Keep the dedicated console open; do not reintroduce old logs into it.
- Stop cancels pending retries. Simulation stops observation. Permission
  revocation clears saved scope and startup preference, not historical events.

WAITING TIMER — continuity
- Existing saved Available checkpoints remain the default. After a restart or
  observation interruption, a newly verified Available sample may recover a
  recent, unambiguous authorized Scribe Available timestamp if no checkpoint
  is usable, or replace an older checkpoint with a newer console transition.
- A known non-Available status resets the timer. Old, conflicting or missing
  Scribe timestamps are not used to reconstruct a waiting anchor. Recovered
  waiting times are estimates (WAITING TIME ~), not attendance or payroll.
- A timer already reset by a prior version is not guaranteed recoverable.

Validation: 545 tests run (544 passed, one skipped); Python sources compile.
Windows UIA and PySide6 graphical startup/reconnection require laptop testing.
No user database, spreadsheet, or captured events are included in this ZIP.

WORKQUEST 0.4.0-alpha.5.7 — ALPHA V.7 / THE ARCHIVES
====================================================
Cumulative update from Alpha V.6.8. Close WorkQuest between calls and back up
its data folder. Extract this ZIP over the existing WorkQuest directory,
replacing bundled source files. Keep data/, .venv/, and local Echo assets.
Launch.vbs as usual. No existing accounting or attendance database is rewritten.

THE SCRIBE — effective timing
- With Scribe authorization enabled, complete stored OnCall -> WrapUp intervals
  participate in Call History and the existing authorized live earnings estimate.
- An unambiguous one-to-one match within Bridge timing bounds uses the Scribe's
  platform timestamps. Reviewed disposition and hold metadata are preserved;
  minutes are recalculated in either direction using the 30-second rule.
- Reviewed/manual exact status imports retain precedence. Unmatched complete
  console intervals are recovered with disposition pending unless independently
  established. Ambiguous Bridge intervals remain excluded from payable totals.
- Original evidence stays separate. No reconciliation badges or extra columns.
- No new Scribe attachment behavior; detached DevTools and UTC-day confirmation
  still apply. If the Scribe permission is revoked, retained evidence is not
  used in estimates or history until authorization is restored.

THE ARCHIVES — historical call records
1. Open Call History in Live mode and enable authorized local history review.
2. Click Import historical calls and select one or more numbered .xlsx monthly
   workbooks (e.g. 01 - January.xlsx). Import one calendar year at a time.
3. Confirm the year, local work-day tab dates and UTC timestamp convention.
4. Confirm whether numeric workbook durations represent serviced/payable calls.
   Choose No if unsure: timings are still imported, but disposition is pending.
5. Review complete intervals, pending counts, cached M% daily totals (if present)
   and parse warnings. Click Import calls to commit. Reimport is idempotent;
   existing reviewed dispositions are never silently overwritten.
6. Use the existing date filters and Historical patterns to review activity by
   local weekday and call start hour. A full call's duration and payable minutes
   are attributed to its start hour, not split across hours. Recorded counts do
   not establish demand, availability, attendance or earnings per worked hour.

Both supplied layouts are supported: legacy full status lines in adjacent rows
with decimal-minute durations, and newer separate UTC clock/status columns.
Layout is detected per call block, not by month. Blank template sheets contribute
no calls. Incomplete, invalid, reversed or overlapping pairs are skipped; duration
mismatches are imported as pending where timing is complete. Millisecond versus
whole-second precision is retained internally. No second values are invented
for minute-only timestamps. Formula values use cached workbook results; save in
Excel first if necessary. Missing or inconsistent values remain pending.
Original Excel files are read-only. Only normalized operational intervals and
reviewed disposition are retained in data/calls-archives.sqlite3. Historical
CallIDs are intentionally not retained in this release. No raw cell content,
source spreadsheets, user databases, attendance, XP or achievements are imported.
The manual earnings ledger remains unchanged; historical estimates appear in
Call History, and today's matching records feed the enabled live estimate.
MXN history uses existing WorkQuest rate settings, not reconstructed historical
payment exchange rates.

Validation: both provided sample workbooks were parsed locally and reimported
in temporary databases (535 complete intervals, 6 pending if payable status
confirmed, 4 incomplete/invalid pairs skipped; no duplicate insertions). Three
November M% day totals differ from reconstructed corroborated rounded minutes;
review these in the import preview. No actual user workbooks or data are bundled.
Regression: 538 tests run (537 passed, 1 skipped); Python sources compile.
Windows UIA, PySide6 GUI smoke and on-laptop installation still require testing.

ALPHA V.6.8 — Scribe Oncall spelling compatibility

The live InterpreCloud console uses Oncall rather than OnCall. All reader regex paths accept both spellings; the Python event decoder normalizes Oncall to OnCall before validation, deduplication and persistence. Existing evidence remains intact. Reconnect to the preserved current UTC-day console to recover previously rejected call starts. No earnings changes. Windows UIA still requires validation.

ALPHA V.6.7 — Scribe decorated accessibility event hotfix

Cumulative from Alpha V.6.6. A single node beginning with a canonical bracketed timestamp and allowed status can be read even if DevTools appends opaque accessibility text. The fallback requires exactly one clock and one marker, a status boundary, and a maximum 4096 characters. No trailing text is emitted or stored. A decorated counter is a subset of direct matches. No database or earnings changes. Windows UIA validation remains necessary.

WORKQUEST 0.4.0-alpha.5.6.8 — THE SCRIBE / LIVE EVIDENCE PILOT
================================================================
Cumulative update from Alpha V.6.5. Correct a PowerShell case-insensitive name collision between the status-only regex and diagnostic counter. UIA errors now include a fixed processing-stage label (no raw error text). Close WorkQuest between calls, back up data,
extract over the existing WorkQuest folder; keep .venv, data and local Echo assets.
Launch.vbs as usual. Keep Excel and DevTools as independent fallback evidence.

1. Connectivity > The Scribe > Open The Scribe.
2. Only if employer permits automatic console-status extraction and retention,
   enable the separate Scribe permission (remembered until revoked).
3. Keep the dedicated InterpreCloud tab active in regular Brave. Open its detached
   DevTools Console. Filter for agentStatusChanged to and enable Keep log.
   Preserve permitted older events independently before clearing them. Confirm
   that all console events are from the current UTC day. Console time-only
   strings do not prove their calendar date; user confirmation is required.
4. Connect automatically (unique Brave DevTools window whose title contains the
   exact allowed agent URL) or Select DevTools in 8 s and focus the detached
   console. If the title does not expose the exact URL, the pilot fails closed.
   Do not bypass the target restriction. Live title and row format unverified.
5. Hide (continues) to leave observation running. Do not minimize DevTools if
   possible. Use Synchronize / compare, then focus DevTools and wait for the
   next poll. A successful poll does not prove completeness. Check count and
   compare with authorized status-only evidence before closing Brave. Stopping,
   closing the dialog, revoking permission or exiting WorkQuest stops capture.
   UTC midnight stops capture; confirm a fresh UTC-day console to reconnect.
   No automatic Scribe connection on app launch in this initial pilot.

Reader diagnostics: node counts, marker nodes, format matches, unmatched marker
nodes, distinct valid events and newly saved events. Marker nodes can include
filter text and repeated accessibility nodes, not just console rows. Accepted
formats are bare status messages or status messages decorated with the known
layout?v=...:line source prefix/suffix, including whitespace and limited separators.
A status-only node can be joined with its immediate row-like parent's direct
children only when the entire joined row exactly matches one allowed message.
Additional diagnostic counters distinguish clock-bearing and status-only marker
nodes; rejected shapes use only fixed labels (never raw text). No source strings
are emitted. Live row representation remains unverified; no earnings changes.

Storage: data/scribe-events.sqlite3 (UTC date/time, allowlisted status, capture
UTC). No raw console content, call IDs, conversation content or credentials.
Records deduplicate across restarts. Timing intervals are previews only. Matching
uses both exact timestamps inside observed uncertainty bounds, one-to-one.
Scribe-only/overlapping calls require review; no additions to manual imports,
Call History accounting or earnings. Short-call disposition is not inferred.
The Scribe uses bounded UIA traversal; older off-screen lines can be missed.
Revocation stops capture but does not remove previously retained evidence.

Bridge evidence: data/bridge-evidence.sqlite3 records observed status transitions,
new-call start bounds when known, periodic last-connected samples, WrapUp evidence,
and Start/Reset/End manual hold actions. In-progress records are persisted before
UI processing. An interruption or reopening an unfinished journal leaves an
interrupted checkpoint. The Scribe panel shows these records separately, with
hold-action counts, when Bridge permission is enabled. They do not constitute
verified attendance, payroll, or a completed call. A resumed partial call may
create a separate checkpoint; no automatic stitching, billing or hold recovery
into Call History yet. Existing observed-call accounting remains unchanged.
No retroactive checkpoint evidence for calls before this version.

Windows/Qt and real console target compatibility require acceptance testing.
Intake Mode, automatic Unknown recovery and automatic Scribe reconciliation into
Call History are deferred. No new dependencies. Alpha V.6.5 regression suite:
522 tests, 521 passed and one Qt test skipped. PowerShell/UIA execution remains
untested on Windows; format tests use Python-compatible versions of the regex.

WORKQUEST V0.4.0 ALPHA V.6.2 — ECHO RECOVERY HOTFIX
===============================================================================
Install between calls: fully exit WorkQuest including tray, back up data/,
preserve .venv and existing data, extract over the installation, launch Launch.vbs.
No changes to call accounting, Notes, Bridge, or database schema.

Echo: the EN/ES controls now wait for a connected reader after a switch and
ignore requests for the already selected language. Requests made while a
switch is underway are discarded, not queued. Worker failures preserve the
remembered authorization and prevent automatic restart loops within a call.
Use Echo menu > Reset Echo (keep authorization), or the Reset Echo button
shown after a fault. This clears temporary mirrored captions, restarts only
the mirror when an authorized OnCall is visible and expanded, and suppresses
the first native caption snapshot as before. It never starts capture in standby.
The next observed call can rearm automatically. If Windows has left its
language dialog open or the native caption window is stuck, close/reopen
Windows Live Captions yourself before resetting. WorkQuest does not close or
restart the underlying Windows caption application. Explicit Stop/revoke still
removes permission. Fault recovery does not save captions or change Notes.

Validation: 490 tests discovered, 489 passed, one Qt integration test skipped
because PySide6 is unavailable here. Includes simulated transport failures,
rapid switch gating, and Companion permission/recovery lifecycle tests.
Real Windows language switching and reset UI require acceptance testing.
===============================================================================

WORKQUEST V0.4.0 ALPHA V.6.1 — WORKSTATION HOTFIX
===============================================================================
Install only between calls: exit WorkQuest completely (including tray), back up
and preserve data/, extract this cumulative archive over the installation, and
launch Launch.vbs. No new dependencies or database schema changes.

* Call History now has its own Workspace page between Earnings and Connectivity.
  Single-day views hide Date; multi-day views show a separate Date column.
  Custom date controls are shown only for Custom dates. Summary cards, taller
  alternating rows, numeric sorting, compact durations and details remain.
  Hold 0 means no manual holds logged during a recorded tracking session;
  a dash means unavailable/unrecorded, not zero. Prior records are untouched.
* Waiting Time restores saved Available-transition estimates after initial
  discovery, even if the first startup sample is Unknown. The first upgrade
  without a checkpoint may estimate from the most recent non-conflicting call
  end, which is the start of WrapUp, not necessarily the exact Available time.
  The timer explicitly says Est. since last call end. Same-day, two-hour limit
  remains; a verified non-Available transition or later interruption resets it.
  Existing V.6 checkpoints cannot retroactively establish earlier Available time.
* If OnCall is verified but its original transition was missed, CALL LENGTH ~
  displays a partial timer from the first verified observation. This is not full
  call duration and never creates a billable record. Complete observed calls
  still use the original observed start and freeze at WrapUp. Unknown stays
  Unknown; use exact console import for interrupted or missed calls. The reader
  panel now identifies partial start timing and overlong samples.
* Notes and Echo: Settings > Notes & Echo Permissions, at the top of Settings.
  Enable each only if permitted by your employer. The Companion menu routes to
  this inline panel rather than opening a hidden modal; it may compact the
  Companion while idle. Revocation remains available in both places. Temporary
  content rules and separate persistent authorization are unchanged.

Validation: 484 tests discovered, 483 passed, one Qt integration test skipped
because PySide6 is unavailable here. Windows UI Automation, actual window
stacking and the reported live call timer problem still require local testing.
No change to payroll logic, XP, browser controls or prior call records.
===============================================================================

WORKQUEST ALPHA V.5 — The Interpreter's Desk

Cumulative update to Alpha V.4. Close WorkQuest during a safe break, back up
and preserve data/, and extract over the existing installation. Launch.vbs.

LIVE DESK: Notes and Echo each require their own session-only authorization.
Neither is automatically authorized by Bridge consent or remembered after
restart or switching Simulation. Only enable with employer permission and
applicable confidentiality compliance. Do not enter prohibited or identifying
information. To configure while idle, expand The Companion manually. In the
Notes menu (three dots), choose Enable authorized live notes (this session).
Notes become editable on an observed call, remain available through WrapUp
and pending extended WrapUp, and clear at return to Available, a new observed
call, revocation, Simulation switch or exit. They survive compact/hide. Unknown
or interrupted status holds the notes read-only; a fresh observed OnCall after
a gap clears them even if it is the same real call. WorkQuest has no save/export
path for this editor; this is not secure erasure of all OS memory or clipboard.

ECHO: open Windows Live Captions yourself, preferably a fresh window; turn
microphone inclusion off and avoid unrelated audio. Only enable the authorized
call mirror from the Echo menu if professional transcription and mirroring
are permitted. When armed, the mirror starts during observed OnCall while
expanded and visible, stops and clears on WrapUp, Unknown, compact or hide,
and re-arms for the next eligible view. Explicit Stop, failure, revocation or
mode switch disarms it. EN/ES buttons and optional previously configured global
Ctrl+Alt+Space / E / S shortcuts remain available. Select a language first if
unknown. First native snapshot is a baseline, not displayed; initial words may
therefore be omitted. Native captions may be incomplete, inaccurate, or include
other system audio; use fictional audio for validation and never rely on them
as the sole source for interpretation. WorkQuest does not close/clear the
independent Windows Live Captions window or control its underlying capture.
No intentional transcript logging, saving, or exporting. The separate native
fictional lab still requires logging out of the work platform and public or
fictional audio only. Do not send actual call content or identifiers for testing.

Settings > Layout mode: Automatic (default), Always Compact, Always Expanded.
The manual Compact/Expand button temporarily overrides the chosen mode until
an observed status transition or re-show. Preferences are session-only.

No changes to accounting, CallID capture, or live attendance/XP. This is a pilot;
Windows UI and actual caption transport still require local validation. Keep
Notepad as a fallback until authorized operation has been tested successfully.

Verification: 455 tests passed, one Qt integration test skipped on Linux.
WORKQUEST ALPHA V.3 — Automatic Observation Document Diagnostics

Connectivity -> Open automatic observation (normal mode only). Only use with
explicit employer authorization for read-only accessibility observation and
local storage of operational estimates. First test when idle. Tick the
consent box, press Start, switch to the InterpreCloud Brave tab within five
seconds and leave the address bar visible (exit F11 full-screen if necessary).
The selected window handle is bound at the end of the countdown; the reader
verifies Brave, the exact agent URL and a unique visible document with the
exact LSA InterpreCloud marker on the document or a visible descendant, then
looks for allowlisted status names. Multiple documents are allowed only when
exactly one qualifies. No browser
settings, DOM, debugging ports, clicks, keystrokes, clipboard or network
requests. This is a pilot: actual accessibility names/structure are unverified.
Unknown reports the failed check (window, address, document-none,
document-marker, document-ambiguous, status, error). No raw accessibility
text is exposed by these diagnostics.
Hide panel continues observation; Stop or closing the panel, entering
Simulation, revoking consent or exiting WorkQuest stops observation. Do not
switch tabs or minimize the selected browser during a test. A stalled worker
stops; gaps and Unknown invalidate incomplete candidate calls. The 350 ms
sleep between polls is not a guaranteed sample interval.

The observer records provisional UI transition bounds in data/calls-observed.sqlite3
only after an observed Available/Attempted -> OnCall -> WrapUp sequence without
large gaps. The displayed range is sampling uncertainty for the visible UI,
not a guarantee of server timing; short missed transitions and UI rendering
latency are possible. When that range crosses a rounding boundary, minutes
are marked uncertain. No incomplete candidate is invented at initial attach.
The panel shows whether Call ID label and result radio selection are visible;
actual identifier values are never read or saved. Observed choice is not proof
of submission and is not used for billing. Diagnostic status feed is bounded
and session-only. No raw page text, notes, client data or captions retained.
No automatic retention or encryption for the separate local database yet.

Refresh today / compare exact imports checks whether a unique exact imported
interval falls within each observed pair of UI transition windows. A mismatch
can reflect display latency or observation gaps, not necessarily payroll error.
Neither source is modified. No auto merge, live Companion updates, ledger,
attendance or XP changes. Manual import and existing Excel records remain the
reference during this pilot. Stop immediately if workstation performance or
professional responsibilities are affected. Install only during a safe break
or after the shift; fully exit previous release and preserve data/.

Verification: 427 tests passed, one Qt integration test skipped on Linux.
Windows UI Automation/PowerShell and actual browser behavior not tested here.

WORKQUEST ALPHA V.1 — Bridge status-only import pilot

This is an intermediate, user-initiated accounting workflow, NOT automatic browser capture. The existing isolated synthetic Bridge remains unchanged. In normal mode, Connectivity or Earnings -> Status-only call import / review. Use only if employer permits storing operational timestamps locally; consent is required each time. Use fictional examples first. Copy only filtered agentStatusChanged to lines (no client details, identifiers, raw network messages, or confidential content). Enter the UTC date of the first event, preview, check timestamps and durations, then save pending calls. Confirm dispositions individually; reviewed long calls can be confirmed in a batch. Reimporting identical intervals preserves dispositions and does not duplicate calls; conflicting or overlapping intervals reject the whole batch. Unknown or ambiguous events are not inferred as completed calls. Stored data is limited to UTC start/end, reviewed disposition and correction audit in data/calls-import.sqlite3; local display uses Mexico City time. All totals are independent of the existing manual ledger, simulation and XP. Hold details and actual CallID are not captured. No automatic retention/deletion or encryption is provided; protect this file and retain only as authorized. For now continue normal accounting as a cross-check. No active work browser attachment, clipboard polling or external requests by this pilot. Windows UI acceptance testing is still required. Install only after fully exiting the current WorkQuest session at a suitable break or after the shift.

WORKQUEST ALPHA V — Persistent History & Contextual Status (first increment)

Alpha V initial increment: fictional attendance observations persist in data/attendance-demo.sqlite3.
Activity History: enable Simulation, set a fictional date, open Companion, select statuses; use Review attendance to classify Unavailable episodes. The panel supports historical dates; no live capture or XP changes. Use advancing simulation clock; paused clocks, jumps, and shutdown gaps are not credited. Review status is retained, with correction audit. Original and subsequent planned schedule snapshots are saved; adaptive scheduling, leave, backups, retention and exports remain pending. A simulated WrapUp -> Unavailable at 58–65 seconds preserves the draft and result selector until Available; this is a test hypothesis, not a live detector. No real records, notes, captions, or identifiers are collected.


INSTALL: Fully exit WorkQuest, back up data/, extract over the existing folder
and replace bundled files only. Launch.vbs remains the normal launcher.
No new dependencies or changes to existing databases; a separate fictional attendance database is created.

Windows regression fixes:
- Echo custom menu test compares the WAV argument using Windows path semantics,
  accepting either slash direction while checking the actual argument value.
- Explicit UTF-8 decoding for test source and fixture text reads prevents
  Windows default code pages from corrupting Unicode diagnostic messages.
- Holdkeeper test closes its in-memory SQLite connection after the transaction.
  Allocation tracing identified this test as the source of the observed warning.

Verification: 385 tests passed, 1 Qt test skipped on Linux, no ResourceWarnings
in the full suite with allocation tracing and forced garbage collection.
The custom menu test also passed with Windows path semantics emulated.
Python compilation and archive integrity checked. Actual Windows rerun pending;
two POSIX-only tests are expected to skip on Windows.

WORKQUEST V0.4.0-alpha.4.3 — WORKSPACE POLISH

INSTALL: Fully exit WorkQuest, back up data/, extract over the existing folder
and replace bundled files only. Launch.vbs is still the console-free launcher.
No dependencies, schema changes, or modifications to live/fictional accounting.

Daily Agenda now uses structured time rows with duration and schedule state,
including distinct breaks and additional periods. Elapsed is not attendance.
Weekly tables size to their content. Earnings editors share one row on wide
windows (stack below 1100 logical pixels). Scroll wheel over closed selectors
and spin/date/time editors scrolls the containing page rather than changing
values. Open selectors, keyboard and arrow controls remain available.
Ranks and trophies use three-column grids: six ranks, thirteen trophies;
rank symbols and trophy icons are original Qt vector drawings. The Companion
button is taller and has a workstation icon. Weekly Planning fits all rows,
including Saturday, and Add period defaults to the first unused weekday.
The outer page scrolls; existing schedule validation and cancellation rules
are unchanged. Sunday remains protected. All old records are preserved.

Verification: 385 tests passed, 1 Qt integration test skipped; Python compile
and archive checks passed. Windows GUI and wheel behavior still require
acceptance testing. Existing unclosed SQLite resource warning remains.

WORKQUEST V0.4.0-alpha.4.2 — WORKSPACE REFINEMENT

INSTALL: Fully exit WorkQuest. Back up data/. Extract this cumulative archive
into the existing WorkQuest directory, replacing bundled files only. Preserve
data/, .venv/, installed Echo models and TestAudio. No new dependencies.

NORMAL LAUNCH: double-click Launch.vbs (Windows Script Host, pythonw.exe).
Launch.bat now forwards to the invisible launcher and exits; use Launch-Debug.bat
for a persistent console and full Python traceback on failure. Run-Tests.bat
still runs the test suite. If Windows Script Host is disabled by policy, use
the debug launcher. No changes to Windows security policy are necessary.
Newly created optional scheduled tasks use startup.py; existing tasks are not
changed automatically. Local data/logs/workquest.log and errors.log rotate at
256 KiB with up to 3 backups per log. Diagnostics record lifecycle, exception
classes and frame locations only, not exception messages or call content.
Fatal Python startup errors display a Windows dialog. Debug output can contain
additional details; review it before sharing. Native crashes/OS launch failures
may not be captured by Python diagnostics.

WORKSPACE: Schedule shows HH:mm - HH:mm, numbered periods and breaks in
Obsidian themes, and two weekly grids with regular schedule template and saved
additional periods in local time. Medieval and other RPG themes retain their
original names. First additional period is Fifth Period; later periods are
Additional Period 2, etc. Saturday retains the recurring template. This is not
an imported/verified LSA schedule. Schedule exceptions remain future work.
Earnings contains inline exchange rate and goal editors with separate Save
buttons; Overview Configuration navigates there. Day/mode changes reload saved
values. Achievements displays the existing rank/trophy catalog and simulated
theme controls directly. Weekly Planning embeds the same planner with larger
rows and explicit saves, authorization confirmation for reductions, and week
navigation via date picker. Additional hours can be registered late on the
same day; existing started commitments remain protected. Previously observed
simulated attendance is reconciled without duplicating time. Companion button
is larger; tray menu includes Hide to Tray. No checklist added.

Live attendance/XP enforcement remains disabled, and simulated observations are
session-only. All live/demo financial and scheduling records remain separate.
Windows Qt GUI, VBS launcher and actual network FX requests require acceptance
testing. No database schema change in this build.

OLDER RELEASE NOTES FOLLOW (historical launcher instructions superseded).

WORKQUEST V0.4.0-alpha.3.1 — COMPANION: DUAL-CURRENCY EARNINGS

Cumulative update: exit WorkQuest, extract over the existing installation,
replace bundled files, retain data/, .venv/ and echo_lab/. Run Launch.bat.
The existing Daily Earnings card now shows USD first, MXN second, followed
by both minimum and optimal daily goals in the same order. Targets remain
750 and 1,000 MXN; USD equivalents use the configured MXN/USD rate.
Both Simulation and live manual estimates use the same display; the card
heading identifies DEMO or EST. The compact card may need more height to
fit the additional rows, especially on narrower screens. No new database
schema, dependencies, or changes to call accounting or live integrations.

WORKQUEST V0.4.0-alpha.3 — THE BRIDGE: ADAPTIVE COMPANION & UNIFIED EARNINGS

Cumulative update: close WorkQuest, back up data/ if desired, extract over
existing organized installation, replace bundled files, retain data/, .venv/
and echo_lab/. Launch.bat. No new dependencies. The demo registry adds a nullable
hold_details column automatically; prior records and corrections are preserved.

- Simulation clock advances from the selected date/time (Settings > Simulation
  Clock). Uncheck Advance simulation clock to freeze the schedule clock for
  tests. Call and hold durations always use real monotonic elapsed time.
- Registry sorts ascending by start time by default; click any column header
  to reverse or change sorting. Equal start times use database insertion order
  as a tie-breaker. Old timestamps are not rewritten. Changing the simulation
  starting date can intentionally place subsequent records on another date.
- Fictional UUID references display an abbreviated prefix; hover or double-click
  to view the full reference. Full identifiers still drive searches and updates.
- Double-click a newly simulated call to see individual hold intervals, offsets
  and restart counts. Prior records and replay fixtures have aggregate totals
  only and are explicitly marked as lacking individual details.
- Companion > Settings > Adaptive Companion (simulation only) is enabled by
  default. While visible, entering Available compacts; entering OnCall or
  WrapUp expands. Manual controls remain independent; Hide is respected.
  Disabling the setting leaves the layout under manual control. This option
  is session-only and does not control real calls or Native Echo.
- Overview, Earnings page and Companion now use confirmed billable minutes
  from the current simulated date's registry, including replay fixtures on that
  date. Pending/non-serviced calls do not increase earnings. No extra hold pay.
  Registry filters do not change dashboard date totals.
- Existing manual live accounting, Soundkeeper, Echo, and progression unchanged.

342 automated tests passed in Linux (14 new), compilation and archive integrity
checked. Qt/PySide6 unavailable here; optional GUI smoke tests updated but not
executed. Windows layout, sorting interactions, adaptive transitions and actual
hold timing require acceptance testing. No real browser connection, live billing,
verified attendance, crash recovery, or adaptive schedule yet. Existing Alpha II
unfinished-session reset/exit limitations remain. Old hold discrepancies cannot
be reconstructed. Hold detail offsets are measured to fractional seconds, and
aggregate totals retain whole-second precision.

WORKQUEST V0.4.0-alpha.2 — THE BRIDGE: THE CALL LIFECYCLE

Cumulative update from Alpha I. Close WorkQuest, extract over existing organized
installation, replace bundled files, preserve data/, .venv/ and echo_lab/.
Launch.bat. No new dependencies or migration required.

Enable Simulation and open Companion. Select Available, Attempted, OnCall.
HOLD now temporarily splits the Call Length card into two equally weighted
panels. Restart resets the visible hold timer, preserving total hold time;
End restores the full Call Length card. Policy colors remain unchanged.
Select WrapUp to freeze durations and end an active hold. For calls under
120 seconds, select Serviced or Not serviced call in the fictional test bar;
leaving Pending review excludes earnings. Select Available to finalize.
Longer normally completed calls are treated as serviced in this simulation.
Generated fictional CallIDs are unique and coexist with replay fixtures.
The registry is modeless and refreshes when another connection commits a record.
Registry date uses the simulation clock at call start; durations use monotonic
elapsed seconds, excluding WrapUp. Interrupted calls observed through status
changes are saved as pending with observed elapsed time. Calls under one second
are not saved. Reset test, leaving Simulation, or quitting discards unfinished
sessions; completed records and existing corrections are preserved. Clear hold
total is disabled during a simulated call and WrapUp to avoid losing accounting.
The separate demo registry has calculated totals; the main dashboard's existing
fictional earnings fixture remains unchanged. Manual Holdkeeper outside Simulation
continues to work without a live call record. No browser connection, real call
metadata, actual earnings, XP, or attendance writes. No payroll validation.

328 automated tests passed in Linux, including 16 new lifecycle tests. Updated
optional Qt smoke checks not executed: PySide6 unavailable. Windows layout and
interactions require acceptance testing. No live Bridge or crash recovery yet.

WORKQUEST V0.4.0-alpha.1 — THE BRIDGE: CALL REGISTRY FOUNDATION

Cumulative update from V0.3.5.8. Close WorkQuest, extract over the organized
installation, replace bundled files, preserve data/, .venv/ and echo_lab/.
Launch.bat. No new dependencies or migration for already organized installs.

Overview > Daily Earnings > Call Registry — fictional preview (also available
under Connectivity). Select a date and Replay fictional day. Six synthetic
calls exercise serviced, not serviced, missing disposition, missing CallID,
a corrected selection, the two-minute boundary, hold restart and accumulated
hold. Replaying a date adds no duplicates and preserves manual corrections.
Search a fictional CallID or internal reference, filter by date or All dates,
select a record and apply a fictional disposition correction. Corrections are
persisted with previous/new values and UTC timestamps in calls-demo.sqlite3.

This is a synthetic lifecycle replay and registry foundation, not a live
Bridge. No browser is opened or attached by the registry. No real identifiers
are accepted by the demo schema validation. Never enter real call information.
The isolated demo database is independent of workquest.sqlite3 and Chronicles.
No actual earnings, XP, schedule, or attendance are updated. Existing Bridge
and manual ledger are unchanged. The example uses $0.14 USD/min and existing
half-up per-call rounding, not a verified payroll rule. Pending dispositions
are excluded from confirmed earnings, not classified as nonbillable. Holds
are included in call time, never added. Days are assigned by local call start.
No actual call ID extraction, live hold linkage, connection recovery, adaptive
schedule, or dynamic hold card implemented yet. Do not use this as payroll.

312 unit tests passed in Linux, including 16 new registry tests. GUI smoke
coverage was extended but PySide6 was not available in the build environment;
Windows rendering and interaction remain unverified.

WORKQUEST V0.3.5.8 — THE ECHO: HANDOFF HOTFIX

Update from V0.3.5.7: close WorkQuest, extract over the existing organized
installation, replace bundled files, preserve data/, .venv/ and echo_lab/.
Launch.bat as usual. No additional migration needed if already organized.

- READY notifications (and transient empty snapshots during language switches)
  no longer erase the previous native buffer reference.
- Retained native prefixes are aligned across punctuation and case revisions;
  substantial ambiguous shared prefixes are withheld until a usable boundary
  appears. Original recognized text is not rewritten. Exact repetitions after
  confirmed ordinary empty snapshots remain possible.
- Added eight regression tests, including nine consecutive language handoffs
  with a synthetic cumulative buffer reconstructed from the fictional test.
- No changes to shortcuts, Holdkeeper, layout, microphone, billing or consent.
- Limits: ambiguous buffer changes can still omit or repeat text. A genuine
  repeated phrase across a switch may be indistinguishable from stale text.
  The frozen old segment may retain its earlier punctuation. Windows actual
  recognition, UI automation and rendering require Windows acceptance testing.

WORKQUEST V0.3.5.7 — THE ECHO: POLISH

Cumulative update: close WorkQuest and all labs, extract this ZIP over the
existing installation, replace bundled files, preserve data/, .venv/ and
existing echo_lab/ assets. Run Organize.bat (confirm Y) to archive the known
legacy WorkQuest-Bridge-Probe.py in the root; then Launch.bat. If using the
optional scheduled task, follow the migration instructions below. The original
standalone fictional Bridge diagnostic is included under tools/.

NATIVE ECHO POLISH (fictional/public audio ONLY; log out of the work platform)
- Evolving snapshots replace drafts. Exact rolling suffix/prefix overlaps
  preserve scrolled text without appending the shared part twice.
- The reader drains already-delivered snapshots before switching. The last
  observed native block is used to suppress retained old text after switching,
  instead of blindly dropping the first reconnect snapshot.
- EN/ES labels describe the selected recognition mode, NOT detected speech
  language; ? means the selection is unknown. No semantic correction.
- History is bounded to 16,000 displayed characters in RAM, not saved to disk.
  Clear, Pause, Stop, a missing native window, Hide, Compact and Simulation
  retain the previous privacy behavior. Start still needs explicit consent.
- Windows exposes snapshots, not utterance IDs. Ambiguous changes may still
  replace or duplicate text; no guarantee of complete recognition or history.
  Initial attach/clear still suppresses pre-existing native history. If the
  baseline cannot be safely reconciled, reopen the native captions window.
- Enable Global Ctrl+Alt+Space / E / S (remember choice) once in Echo's menu.
  After each explicitly confirmed start, or resuming a paused mirror, WorkQuest
  attempts to restore that saved preference. It never starts Native Echo on its
  own. Disable the shortcut or choose Forget remembered global shortcuts to
  revoke. Registration conflicts are shown inline; direct keys remain available
  if only Space conflicts. Stop/Pause/Hide/Compact/Simulation release shortcuts.
- Soundkeeper, Holdkeeper, Companion layout, live Bridge permissions, billing
  and progression unchanged. No new dependencies or schema migration.

WINDOWS ACCEPTANCE TEST: Play the fictional extended-pause bilingual WAV.
Wait for the final caption, switch EN/ES during silence, then compare native
and mirrored text. Repeat a phrase deliberately to test that it isn't removed
merely for matching another phrase. Clear and check old text isn't resurrected;
pause/stop and check the global hotkeys are released. Confirm a fresh test or
resume and verify saved hotkeys return. Forget the preference and repeat.
Actual Windows UI Automation, recognition, Qt rendering and keyboard delivery
remain unverified in the build environment. The automated tests use synthetic
snapshots and mocked processes/hotkeys.

PREVIOUS RELEASE NOTES (older native-history instructions are superseded)

WORKQUEST V0.3.5.6 — THE HOLDKEEPER & SOURCE ORGANIZATION

ONE-TIME UPDATE FROM 0.3.5.5 OR EARLIER
1. Completely close WorkQuest and any Echo labs. If you registered the optional
   Windows scheduled task, use Disable-WorkQuestSchedule.ps1 first (only if used).
2. Extract the full cumulative ZIP directly into your existing WorkQuest folder.
   Replace bundled files when prompted; do NOT delete data/, .venv/, or echo_lab/.
3. Run Organize.bat, confirm Y. It checks all new source destinations exist and
   moves only known legacy source files from the root to a new dated folder in
   legacy_source_backup/. It does not delete them. Unrelated files stay put.
   If it fails, read its message and rerun after correcting the issue; any files
   already archived remain safe. You can keep the backup or move it elsewhere.
4. Run Launch.bat. If you previously used the optional scheduled task, recreate
   it with the updated Enable-WorkQuestSchedule.ps1 (now targets src/main.py).
   Other custom shortcuts that directly launch root main.py need updating too.

NEW STRUCTURE
src/ = application Python modules and native_echo.ps1 (helper stays beside reader)
tests/ = automated tests and optional Qt smoke tests
tools/ = three standalone Language Identification Labs (updated root launchers)
echo_lab/ = existing engine, models, samples and recordings (path unchanged)
data/ = existing workquest.sqlite3 and chronicles-demo.sqlite3 (path unchanged)
.venv/ = existing Python environment (unchanged)
Root contains Launch.bat, Echo launchers, Organize.bat, Run-Tests.bat, optional
schedule scripts, README.txt, and any user files. No root Python source in ZIP.
Use Run-Tests.bat after organization. Optional GUI smoke tests, from root in
PowerShell: $env:PYTHONPATH = "$PWD\src"; .\.venv\Scripts\python.exe tests\smoke_companion.py
(simulation/mock audio, temporary DB). Historical commands below refer to older
versions and are superseded by the new paths and Run-Tests.bat.

HOLDKEEPER
HOLD in Call Length card starts a manual monotonic elapsed timer. End stops it;
Restart resets current elapsed time without losing accumulated hold time. The
normal call length, earnings, microphone, captions and XP are not altered.
The timer runs past the reference limit and continues while hidden or compact.
Settings > Hold policy reference: 5, 10, 15 (default), 20 or 30 minutes; saved
locally. Green below 80%, amber from 80%, red at or above the limit. No alarms,
platform actions, automatic disconnect, or compensation changes. Restart does
not itself establish authorization for an extended hold. The caller's/company's
policy remains authoritative. Accumulated total is visible after End and in the
timer tooltip while active. Multiple holds accumulate until cleared. In the
live/manual workspace no verified call boundary exists, so End manually and
use Settings > Clear accumulated hold time between calls as needed. Totals are
memory-only; switching Simulation modes or exiting clears them. Simulation
allows HOLD only during fictional OnCall and ends it when leaving OnCall;
a new fictional OnCall resets totals. Persistent per-call analytics deferred.
No new dependencies or schema changes. Caption reconciliation and saved Echo
shortcut authorization remain unchanged. Native Echo is still fictional/public
lab only. No actual Windows GUI, hotkey delivery or PowerShell execution tested.
271 automated tests, Python compilation and archive integrity checked.

WORKQUEST V0.3.5.5 — THE COMPANION: LAYOUT REBALANCE
Cumulative update: fully exit WorkQuest, extract over the existing project,
replace source files, preserve data/, .venv/, Echo models and TestAudio. Launch.bat.
Expanded Companion now uses three columns at widths of at least 1000 logical
pixels: full-height Notes, five vertically stacked metrics (Call Length, Quest
Remaining, Daily Earnings, Shift Streak, Microphone), full-height Live Captions.
No metric row above the editors in this layout. The center has a bounded width,
secondary metric labels wrap, and both splitter handles adjust the three panes.
Compact retains the existing metric grid and narrow expanded floating windows
fall back to the original grid above two editors. Existing 2-pane saved floating
layouts migrate to 3 panes; the center starts near 20% before size constraints.
The 44/55/65% dock height presets remain unchanged, including saved preferences.
The actual minimum layout height may override the requested percentage on small
screens or at high DPI. Captions and Notes fonts remain unchanged. All existing
mic controls and hotkeys, Native Echo, recognition and history behavior remain
unchanged. Compact/Hide still stop Native Echo as before; explicit consent and
fictional/public-audio-only testing remain required. No new dependencies or
schema changes. Pure layout/compatibility tests are provided, and the optional
Qt smoke test now covers stack/grid transitions with mock microphone controls.
Actual Windows Qt rendering and native hotkeys require laptop verification.

WORKQUEST V0.3.5.4 — THE COMPANION: MORE ROOM
Cumulative update: exit WorkQuest completely, extract over the existing project,
replace source files, preserve data/, .venv/, Echo models and TestAudio. Launch.bat.
Expanded full-width bottom dock now defaults to 55% of available screen height
(previously 44%). Settings > Expanded dock height: Standard 44%, Tall 55%,
Extra tall 65%. The preference is saved locally; Compact keeps its content-only
height and expands back to the selected preset. The preset menu is disabled in
floating mode and Simulation. Existing floating geometry is preserved. The five
metric cards have reduced margins, spacing and value/note font sizes. Notes and
captions retain their font sizes and share the additional vertical area. The dock
still overlays windows; taller presets cover more of the work area.
No recognition, caption history, microphone, hotkey or permission changes.
Fictional/public audio only. No new dependencies or database migrations.
Rule tests cover dock geometry and preference persistence; Qt/Windows visual
rendering, actual visible caption count and scaling require laptop validation.

WORKQUEST V0.3.5.3 — THE ECHO: QUICK SWITCH
Cumulative update: exit WorkQuest fully, extract over your existing project folder,
replace source files, and preserve data/, .venv/, installed Echo models and
TestAudio. Launch.bat. No new dependencies or database changes.

Log out of InterpreCloud. Use only fictional/public audio. Open Windows Live
Captions with EN (United States) and ES (Mexico) installed, then start Native
Echo in expanded Companion, confirm Start test. Select EN or ES explicitly if
the status is LANGUAGE ? (the actual initial language may be unknown). Once
ready, open Echo's ... menu and enable Global Ctrl+Alt+Space / E / S.
  Ctrl+Alt+Space: toggle the last known EN/ES language.
  Ctrl+Alt+E / Ctrl+Alt+S: direct selection.
  Ctrl+|: existing independent Soundkeeper microphone shortcut, unchanged.
The EN/ES buttons and new EN-to-ES / ES-to-EN button work without global keys.
No automatic language detection, mic-triggered switches, or new audio engine.
The default shortcut is fixed in this build; MOD_NOREPEAT prevents OS key repeat.
Overlapping toggle requests are ignored until the reader reconnects. If the
Space registration conflicts, the direct shortcuts remain active and a visible
notice recommends the toggle button. If either direct shortcut cannot register,
the group is rolled back and the buttons remain available. Shortcut opt-in is
not persisted. Pause releases language shortcuts; re-enable them after Resume.
Stop, Hide, Compact, Simulation and exit release language shortcuts as before.

During language changes, the mirror retains previously displayed captions in
bounded memory (16,000 characters, editor limited to 30 text blocks) and adds
only newly mirrored snapshots. These are unverified captions, not a transcript
record. Old native history is still suppressed on attach; if the native prefix
changes, reopen Live Captions as before. Clear, Pause, Stop, missing native
window and failure erase retained display history. No transcript files are
written. The native engine may miss speech during switching. The displayed
language is the last selected or observed ready label, not independent language
verification. If changed directly in Windows, reselect EN/ES in WorkQuest to
resynchronize. No real calls without explicit authorization and further testing.

Test on Windows with fictional EN and ES recordings: switch repeatedly using
Space from another focused app, verify direct keys, hold Space (one request),
try rapid presses during switch, verify mic control is independent, try Pause,
Clear, Hide, Compact and stop/restart. Check the native language and actual
caption behavior. Rule tests use mocked transport and hotkey APIs; Windows
integration and Qt rendering have not been executed in this build environment.

WORKQUEST V0.3.5.2 — NATIVE ECHO TRANSPORT HOTFIX
Close WorkQuest completely and extract this cumulative ZIP over the existing folder, preserving data/, .venv/, installed Echo models and TestAudio. Launch.bat.
Start Native Echo now opens an inline confirmation inside the caption panel instead of a blocking QMessageBox that could be obscured by the always-on-top dock. Choose Start test or Cancel. No helper starts until explicit confirmation. Pending consent is cancelled by Hide, Compact, Simulation or shutdown; no consent is saved. Shortcut registration failure is displayed inline instead of a modal warning. All fictional/public-audio-only restrictions and opt-in behavior remain. No changes to the recognition engine, window positioning, microphone control, or live integration. Windows rendering and virtual-desktop behavior still require validation.

WORKQUEST V0.3.4 — THE ECHO: INTELLIGENCE (LAB PREVIEW)
Cumulative update: close WorkQuest, extract into the existing folder, replace source files, preserve data/, .venv/, installed echo_lab/engine and models, and your TestAudio files. No new dependencies or database changes. Launch.bat for dashboard; Echo-Lab.bat for lab.
New menu option 12: Progressive recognition replay. Select base, en or es, 4 threads, custom fictional/public WAV and matching reference TXT, 2-second first draft, adaptive segmentation, 3 repeats. The same resident model re-recognizes growing audio windows. Drafts replace prior drafts of the same window; FINAL replaces them and is appended once to the final transcript. Console logs each update on a separate line so revisions can be inspected. FINAL means committed, NOT verified accuracy. No live Companion caption integration.
Adaptive mode uses 20 ms RMS frames, -42 dBFS energy threshold and 400 ms quiet period after speech, minimum 3 s and maximum 8 s final window. First draft after 2 or 3 s; next draft 3 s later when applicable. Fixed mode disables pause-based boundaries (8 s maximum). No cross-window context or overlap yet; hard boundaries may split words. Energy is not a trained VAD, may miss quiet speech or confuse noise; all final audio windows are decoded even if silent. Drafts can be suppressed for quiet windows or superseded while queued. Oldest final windows have priority; if a final waits >12 s, replay aborts and reports unfinalized audio rather than silently discarding it. No guaranteed live latency or quality.
New option accepts PCM16 mono/stereo WAV, 8–48 kHz, at most 120 seconds; converts to mono 16 kHz in memory via windowed-sinc resampling. Existing 16 kHz mono recordings pass unchanged. No M4A/MP3, no capture, no saved transcription or converted audio. Original benchmark options are unchanged. Use already-converted WAV files for apples-to-apples comparisons.
Metrics: first nonempty caption latency measured from each window start (not each spoken word); final delay after window end; draft/final counts, superseded drafts, pause boundaries, empty finals, covered and unfinalized audio, workload RTF, sampled worker memory and total system CPU. Final WER and original limited number normalization retained, with an additional limited numeric unit expansion score (mg/ml/mcg in English/Spanish). Use a verbatim reference transcript, not just a script. No automatic semantic correction. Repeated samples are not independent speakers. No clinical accuracy guarantee.
Public/fictional recordings only. Loopback whisper-server is unauthenticated; do not expose ports or use actual calls. Prefer offline tests. No work browser access, live microphone/audio capture, real notes, attendance, XP, earnings or enforcement changes. Rule tests: .\.venv\Scripts\python.exe -m unittest discover -v. Automated replay tests use simulated inference; Windows whisper-server performance and UI rendering not tested here.

WORKQUEST V0.3.3.3 — COMPANION BOTTOM DOCK
Cumulative update: close WorkQuest completely, extract over the existing project folder, replace source files, preserve data/, .venv/, Echo models and TestAudio. Launch.bat. No new dependencies or database migrations.
Open Companion > Settings > Full-width bottom dock (checkable). The frameless always-on-top Companion fills the primary display's available work area width and meets its bottom edge. It respects the normal Windows taskbar; an auto-hidden taskbar may temporarily overlap the edge. This is an overlay, not a registered Windows AppBar: it does not reserve desktop space, rearrange other windows or modify Windows Snap. Expanded height targets 44% of the available height, subject to content minimums; Compact stays aligned at the bottom. Use Hide or the dashboard/tray to show again. Uncheck Full-width bottom dock to restore floating mode. Dock selection persists; previous floating geometry is retained separately. The option is disabled in Simulation to avoid writing preferences; existing layout remains in use. The microphone indicator and native shortcut receiver are independent of the Companion window. No changes to microphone control, work browser attachment, attendance, XP, earnings or Echo.
Rule tests: .\.venv\Scripts\python.exe -m unittest discover -v. Optional GUI smoke check: smoke_companion.py (temporary database, mock audio only). Native Windows geometry, taskbar behavior, DPI scaling and visual alignment need testing on Windows; Qt GUI tests could not run in the build environment.

WORKQUEST V0.3.3.2 — OBSIDIAN AMOLED
Cumulative update: close WorkQuest completely, extract over the existing project folder, replace source files, preserve data/, .venv/, Echo models and TestAudio. Launch.bat. No new dependencies or database migrations.
Settings > Appearance > Obsidian AMOLED: pure black background, neutral gray panels, borders, selection and progress accents; soft gray-white text. Both Obsidian variants share professional terminology and Companion styling. Existing appearance preference is retained; select AMOLED explicitly. Classic and Medieval are unchanged. Simulation uses independent reward previews.
Floating microphone indicator now has a pure black background in every theme. Existing green/red/unknown colors, placement, polling, visibility and microphone logic are unchanged. Verify the endpoint outside a call; this does not report browser mute or audio transmission. No changes to attendance, XP, Echo, earnings or browser integration.
Run rule tests: .\.venv\Scripts\python.exe -m unittest discover -v. GUI smoke checks require PySide6; Windows visual behavior still needs verification. Native title bars and system notification styling are controlled by Windows.

WORKQUEST V0.3.3.1 — OBSIDIAN PREVIEW / FLOATING MIC STATE
Cumulative update: close WorkQuest (not the work browser), extract over the existing project folder, replace source files, preserve data/, .venv/, echo_lab models and TestAudio. Launch.bat. No new dependencies or database schema changes.
Settings > Appearance: Obsidian (new neutral charcoal palette, professional main navigation and selected labels), Classic (original purple palette), Medieval (original fantasy palette). Live appearance is a local cosmetic preference, independent of simulation rewards. The original schedule/rank names and some dialogs remain unchanged; this is a first design pass, not a full layout overhaul or paid theme marketplace.
Settings > Floating microphone indicator: enabled by default, read-only, top-right of the primary display (65 logical px below top of available area), independent of Companion visibility, click-through/no focus requested through Qt. Green MIC ON means selected Windows endpoint unmuted, red MIC MUTED means endpoint muted, gray MIC UNKNOWN means no verified endpoint. Simulation hides the indicator. It does not indicate browser microphone selection, app-level mute, or audio transmission. Uses existing audio polling (1s) and shortcut updates; no second microphone connection or audio recording. A blocked UI can delay visual updates. Native always-on-top/click-through and virtual desktop behavior need Windows verification. Exit WorkQuest to close the indicator; it is not a separate process. Disable in Settings if needed.
If MIC UNKNOWN, open Companion > microphone dropdown, enable actual Windows microphone control and select the intended endpoint; enable global shortcut and save setup if desired. Verify with a non-call Windows/browser microphone test before relying on the indicator.
No changes to Echo engine, status monitoring, earnings, attendance, XP or enforcement. Run rule tests: .\.venv\Scripts\python.exe -m unittest discover -v. Optional GUI tests: smoke_citadel.py and smoke_companion.py (temporary data, mock audio; GUI tests not run in build environment).

WORKQUEST V0.2.1 — CITADEL REFINEMENT
Cumulative update; close WorkQuest, extract into the project directory, preserve data/ and .venv/.
Visible progress tracks across all themes, level medallion, larger quest timer, separate financial labels, trophy progress cards, and a Sentinel one-off scan of unsaved selected paths. The one-off scan is read-only, does not enable automatic observation or persist settings, and remains disabled in simulation. No changes to XP, database schemas, browser attachment, or enforcement. GUI requires Windows validation. Run rule tests with .\.venv\Scripts\python.exe -m unittest discover -v and optional GUI check with .\.venv\Scripts\python.exe smoke_citadel.py.

WORKQUEST V0.2.0 — THE CITADEL PREVIEW
Close WorkQuest before extracting the cumulative ZIP into your existing project directory.
Replace source files when prompted. Keep data/ and .venv/ intact. Launch with Launch.bat.

The Command Center now has ten dedicated navigation pages. The header always shows the clock and simulation switch. In Settings, choose a simulation date or reset it to now. The dashboard stacks its cards vertically in smaller windows. The Ledger page contains manual earnings and the filtered console parser; the Armory page contains the XP sandbox; the Guardian page contains its checkpoint preview. All existing dialogs remain functional modules, not yet redesigned individually. Holiday Truce remains on the Command Center when eligible. The Sentinel and floating timer are accessible through the sidebar. Chronicles Statistics now includes a selected-week attendance chart for fictional data only.

No data migration or new dependencies. Existing live settings, earnings, holiday releases and demo history remain in their original databases. No automatic live attendance, XP awards, work browser integration or enforcement is enabled. The Bridge remains synthetic only. The original Launch.bat retains the debugging console.

Rule tests: .\.venv\Scripts\python.exe -m unittest discover -v
Optional GUI smoke check: .\.venv\Scripts\python.exe smoke_citadel.py
The smoke check uses temporary databases, does not launch Brave, and does not change existing records. Run normally to visually verify the new interface on Windows.

--- Prior release notes ---

WORKQUEST V0.1.8 — THE HOLIDAY TRUCE
Close WorkQuest before extracting all files directly into your existing WorkQuest folder.
Replace main.py, Launch.bat and README.txt when prompted. Keep .venv and data/ intact.
Run Launch.bat or .\.venv\Scripts\python.exe main.py.
Enable simulation mode, select a local date, and open XP sandbox.
Apply a day or a perfect week, inspect the ledger, then return to the dashboard.
Changing simulation date permits multiple day outcomes. Reapplying the same date replaces it.
No simulated data is saved to disk; toggling off simulation returns to real data and exiting resets the sandbox.
Theme eligibility is a preview, not actual theme switching. No real XP or enforcement is enabled.
The original financial data and exchange rate remain unchanged. Existing database schema is unchanged.
Launch.bat retains the console for debugging; no additional dependencies are needed.
Run tests from PowerShell: .\.venv\Scripts\python.exe -m unittest -v test_progression

V0.1.2 — GUARDIAN PREVIEW
Close the app and extract this ZIP over your existing project. Preserve data/ and .venv/.
Enable simulation, select a working period (e.g. Nov 26 08:15) and open Guardian.
Choose a reason. Optional checkpoint timer runs in real elapsed time, with a test-only finish button.
Health, fatigue and technical issues offer no challenge or penalty. All exits are unrestricted.
No actual or sandbox XP changes from Guardian; proposed bonus and penalty are only displayed.
Guardian does not verify attendance, write data, track daily bonus use or send automatic notifications.
To run all rule tests: .\.venv\Scripts\python.exe -m unittest -v

V0.1.3 — TWILIGHT PREVIEW
Weekly Council: open from dashboard. Mon–Sat targets the current week; Sunday targets next week.
Default proposed 17:00–20:00 Monday–Friday during US Eastern Standard Time; nothing is committed until saved.
Adjust local times or uncheck days. Times must start at or after 15:30 and end before midnight.
Simulation plans are separate, in memory only; live plans are saved in existing settings table.
A saved raid appears in the agenda and becomes the active scheduled period at its starting time while app runs.
No automatic Windows launch, manual unscheduled raids, overtime XP or Guardian for raids yet.
The Sunday council is manually opened; no prompt or notification yet. Weekend remains protected from weekly raid commitments.
All dates use Mexico City local clock, seasonal eligibility uses America/New_York DST.
To test: enable simulation, select Nov 29 2026, open council and save next week, then select Nov 30 17:30.
Run all tests: .\.venv\Scripts\python.exe -m unittest -v

V0.1.4 — ARMORY PREVIEW
Open The Armory from the dashboard to browse Trophies, Ranks and Themes.
In simulation, apply a perfect week on Nov 25 2026, then another on Dec 2 2026.
The result should be 15,780 XP, Level 6 (Sentinel), 6 unlocked trophies, and Medieval unlocked. Theme eligibility and trophies follow historical peak/outcomes, while rank follows current level.
Select Medieval in the Themes tab and click Apply simulated theme. The application palette changes immediately. Switch back to live mode to restore Obsidian; simulation history stays in memory until reset or exit.
The Reset simulation date to now button restores the current computer date/time without changing the sandbox history.
Editing earlier simulated days can change derived trophies. Reset sandbox clears fictional rewards and reverts locked theme previews to Obsidian. Live catalog is read-only; no real rewards, penalties, or attendance are applied. Eternal Twilight is listed as planned only.
No database schema changes or additional dependencies. Run all 42 automated rule tests: .\.venv\Scripts\python.exe -m unittest -v

V0.1.5 — SENTINEL PREVIEW
The Sentinel dialog configures opt-in observation of exact executable paths and optional live schedule reminders. Both are off initially. Save settings in live mode, then Scan saved watched paths now; the result lists matching executable paths. Automatic observation polls every five seconds while live (including free time); no scan in simulation. Process information is not retained in the database, only chosen paths and settings. Some processes may deny access; zero detected is not proof of absence. Nothing is terminated, blocked or scored.
For Brave Nightly, find the actual executable from its shortcut properties or Task Manager > Details > Open file location. Do not select regular Brave by mistake. Same executable basename is not sufficient.
Floating timer: use the dashboard button or tray context menu. It reflects the dashboard including simulation and can be closed freely. Hide to tray is explicit; use tray menu or double-click to restore. Closing dashboard or choosing Exit WorkQuest exits, stops scans and closes the floating timer. Tray availability depends on Windows. Notifications are opt-in and may arrive during calls; call state is not yet connected. Notifications are suppressed in simulation.
Optional Windows Task Scheduler setup: review Enable-WorkQuestSchedule.ps1 and execute it in PowerShell from the WorkQuest folder if desired. It registers a limited, interactive-user task at 07:20 Mon-Fri and 06:50 Sat, Windows local time (configure Windows for Mexico City). No wake, no catch-up, no Sunday trigger, no automatic overtime launch. If already running, the scheduled instance exits quietly. Nothing is installed automatically. Remove schedule by executing Disable-WorkQuestSchedule.ps1, or delete the named task in Task Scheduler. If PowerShell policy blocks scripts, use Task Scheduler UI instead. Windows registration scripts are not tested in this environment. Launch.bat remains available for visible debugging.
All 48 rule tests pass in the development environment. Windows GUI/tray and Task Scheduler still require local testing. Existing database schema is unchanged.

V0.1.6 — The Ledger Preview
Read-only parser in both live and simulation modes. Filter DevTools for
agentStatusChanged to and paste only timestamps/status lines, selecting the UTC
calendar date of the first status event. Raw input is cleared on Parse. No new
SQLite tables, earnings, attendance, XP or penalties. Unknown states interrupt
candidate call pairing. One chronological excerpt at a time; midnight is inferred
from a backward jump of more than 12 hours, not verified from date-less logs.
Adjacent OnCall -> WrapUp candidate durations are provisional until a real call
sample confirms the sequence. No Twilio events are considered billable.

V0.1.7 — The Bridge Preview
Open The Bridge — isolated live test, then Start isolated test. The independent
probe runs under the same Python environment and launches a temporary regular
Brave profile on a loopback debugging port. Do not sign in or navigate away.
After Connected appears, click the fictional status buttons. Unrelated console
messages are ignored. Status, full timestamps, candidate call count, rounded
minutes and estimated fictional earnings appear in the nonmodal dialog.
Use Hide preview to keep listening; reopen from dashboard. Stop listener kills
only the probe subprocess, not Brave. Close the temporary browser manually.
On browser close, process failure or listener stop, status becomes Unknown and
current timer stops. Completed candidate totals remain visible in memory until
starting a new session or exiting. The exact reason for an unexpected transport
loss may be unknown. No database writes, real earnings, attendance or XP are
produced. No attachment to the existing signed-in browser is implemented.
The displayed temp folder can be deleted after closing the test browser.
No new dependencies beyond the installed PySide6. Source-mode only for now.
Run all 67 automated rule tests: .\.venv\Scripts\python.exe -m unittest -v
Windows GUI and integrated transport remain to be tested. Employer authorization
and a real filtered status sequence are required before work-site integration.

V0.1.8 — The Holiday Truce
On an eligible local calendar date the dashboard offers Silent Guardian —
Holiday Truce. Confirm only after following your employer's normal leave
procedure. This releases remaining regular quests and raids in WorkQuest only,
pauses scheduled reminders, and updates the floating timer. No employer system
is controlled. Resume today's schedule reverses the release. Live markers use
the existing settings table; simulation markers are separate and in memory.
Uses recurring nationwide US federal holidays, actual and standard observed
dates, with Sundays protected already. Black Friday is not eligible. No
regional or one-off executive closures are included. Both actual Saturday
and observed Friday may qualify independently.
XP sandbox has a holiday-only scenario: input fictional attended minutes and
punctuality. No abandonment penalty, full campaign bonus, or perfect week
bonus; a contiguous existing streak pauses without increasing. The schedule
release marker does not create a simulated or real attendance outcome.
No automatic low-volume verification or actual XP integration. Live earnings,
raid plans, prior data, and virtual environment are unchanged.
Run all 78 rule tests: .\.venv\Scripts\python.exe -m unittest -v
Windows GUI remains untested for this build.

V0.1.9 — The Chronicles Preview
Close WorkQuest before extracting the cumulative update. Keep .venv and data.
Open The Chronicles — persistent fictional history from the LIVE dashboard
(the ordinary temporary simulation remains unchanged). This explicitly labeled
fictional workspace creates data/chronicles-demo.sqlite3, separate from
workquest.sqlite3. Select a date, enter attended minutes and departure type,
and save a demo day, or confirm saving a fictional perfect week. The same date
replaces the previous outcome; derived XP journal is rebuilt transactionally.
Campaigns, XP journal, Statistics and Rewards tabs show persistent demo history,
selected-day/week/month statistics, trophy progress and theme eligibility.
XP floors at zero. A holiday release must be a partial non-abandoned shift on
an eligible holiday. No punctuality reward for zero attended minutes in Chronicles.
Reset demo history clears only this separate database. Fictional rewards are
recalculated after corrections; real permanent reward transactions are not active.
No importing from Bridge or Ledger, live attendance, actual earnings, XP or
restrictions added. No new dependencies. Run all 92 rule tests:
.\.venv\Scripts\python.exe -m unittest -v
Windows GUI still needs testing.

V0.2.2 — The Oath of Resolve
The Command Center has three streak meters: regular shift periods, Monday–
Saturday perfect shifts, and all scheduled shifts in the calendar month. Enable
Simulation, set a date in Settings, and click Record fictional work periods.
Select completed regular periods and punctuality; Save replaces the selected
fictional XP Sandbox day. Partial minutes may instead be entered in the XP
Sandbox; aggregate partial minutes do not imply a specific completed period.
This is outcome simulation, not real attendance or evidence. A fictional full
punctual shift earns the existing +300 completion bonus, six perfect shifts
in the same week earn the existing +750 bonus, and a perfect calendar month
adds +2,500 once, on its last scheduled day. No double awards on date edits.
Late arrival invalidates perfection even if all 420 minutes are entered;
attendance XP is unaffected. Sunday and overtime are not required. A Holiday
Truce preserves an established consecutive streak, but does not count as a
perfect shift or award perfect week/month bonuses. Missing records remain
unrecorded; a partial punctual current shift may be displayed as in progress.
The separate persistent Chronicles demo journal recalculates with the new
rules on open; fictional balances can change. Live records are untouched.
The streak card in LIVE mode remains informational until attendance is wired.
No additional dependencies; 105 automated tests: python -m unittest -v.
Windows GUI still requires testing.

V0.2.3 — The Companion (visual and fictional workflow preview)
The sidebar/tray floating timer is replaced by one resizable always-on-top
window, initially placed across the bottom of the screen. Dashboard schedule,
manual/fictional earnings and fictional shift streak are shown. The Companion
uses the same Simulation checkbox as the dashboard. Enable Simulation before
opening the Companion to test its fictional status selector, microphone and
captions. The call timer uses monotonic elapsed time and refreshes every 100 ms
while the simulation window is visible. Select OnCall, then WrapUp and Available.
The Scratchpad preserves notes during WrapUp and clears notes (including undo
history) and captions after an observed OnCall -> WrapUp -> Available sequence.
An Unknown/disconnect transition does not assume that a call was completed.
Scratchpad menu provides clear, auto-clear and font controls. Microphone card
has a separate mock mute button and dropdown for fictional devices and input
volume. No global shortcut is registered; keep MicMute. Echo menu offers pause,
clear, language, font and model-mode selectors; Add fictional caption generates
only built-in examples during OnCall. No audio capture, real microphone control,
recognition engine, actual call data, live browser integration or XP changes.
Drag the panel divider; Compact hides both panels; Hide restores via sidebar or
tray. Live mode clears fictional text and disables its audio/caption controls.
Settings menu can reset window placement; Save window layout is enabled only in
live mode and stores geometry and splitter widths, never notes or captions.
No new dependencies. Automated rules: python -m unittest -v.
Optional GUI smoke: .\.venv\Scripts\python.exe smoke_companion.py
Windows fullscreen/virtual desktop behavior and GUI still need testing.

V0.2.4 — The Companion hotfix
Renames the custom card builder to avoid overriding QWidget.metric(), which
caused repeated TypeError messages during Qt rendering. The related font-size
warning needs Windows verification. Adds a window-local simulation shortcut
Alt + | (including the shifted pipe variant); click the Companion first. It
never controls a real microphone and is disabled in live mode. No global hotkey
is registered. If MicMute intercepts the keys, close it temporarily for an
off-call simulation test, then reopen it for actual work.
No new dependencies or database changes. Windows Qt smoke test updated;
actual GUI and keyboard layout behavior need Windows validation.


V0.2.5 — The Companion keyboard hotfix
Changes the focused simulation mute shortcut to Ctrl + |, also accepting
Ctrl + Shift + | for keyboard layouts that require Shift. No global shortcut
or microphone control is active. Changes the Companion editor font sizing to
points rather than pixels to address a possible cause of the Qt font warning;
Windows verification remains necessary. GUI smoke now exercises actual Qt key
events, not just the shortcut signal, and checks that text is unchanged.
No new dependencies or database changes.

V0.2.6 — The Companion global shortcut preview
Opt in from the microphone dropdown: Enable system-wide shortcut (simulation
only). Windows RegisterHotKey registers Ctrl + | using the keyboard layout
active at registration time, including Shift if required by that layout.
The fictional mute state can be toggled with other apps focused or the
Companion hidden. No audio device is accessed. The window-local shortcut is
disabled during global registration to avoid double toggling. The key is
released when the setting is switched off, Simulation is disabled or
WorkQuest exits. If registration fails (e.g. conflicting shortcut or
unsupported keyboard layout), a message appears and focused mode remains
available. If the keyboard layout changes, disable and enable again.
Global registration is opt-in each simulation session, not stored in the DB.
Point-sized Qt fonts are now used across the desktop stylesheets to address
another possible source of the font warning; not a confirmed Windows fix.
No new dependencies; Windows global key delivery and rendering must be tested.

V0.2.7 — The Soundkeeper (native Windows audio preview)
------------------------------------------------------
Install over the existing folder, preserving .venv and data. No new packages.
Outside a real call, turn Simulation OFF, open The Companion, then open the
microphone arrow menu and choose Enable actual Windows microphone control.
Select the exact Windows input endpoint you want to control; the communications
default label is only a hint, not evidence of Brave's actual microphone choice.
Check its state and input volume against Windows Settings > System > Sound.
Click the microphone state button to toggle endpoint mute; the slider commits
on release. Optionally enable the system-wide microphone shortcut (Ctrl + |).
Changing devices, losing an endpoint, leaving live mode, disabling controls,
or exiting WorkQuest releases the shortcut. Re-enable it explicitly if needed.
No device changes are made by enabling, selecting, polling, changing modes,
or quitting. Mute/volume changes are manual and persist in Windows after exit;
restore your desired state before working. No administrator access intended.
Close MicMute while testing off-call to avoid competing controls. Keep it
installed until you confirm WorkQuest controls the same device Brave uses.
Windows endpoint mute is not the same as InterpreCloud's internal mute state.
Endpoint state is refreshed once per second and device list every five seconds
while enabled, including when the Companion is hidden. If an endpoint disappears,
the indicator becomes UNKNOWN and you must explicitly select an endpoint again.
The actual audio integration starts disabled each session and is never used in
Simulation. No audio stream, recording, speech recognition or live attendance
integration in this build. Scratchpad remains fictional-only. Native Windows
COM and actual device behavior require Windows validation; automated tests use
fake endpoints. Do not test during a real assignment.

V0.2.8 — Soundkeeper shortcut lifecycle hotfix
---------------------------------------------
The global shortcut is now registered on the GUI thread, not the Companion
window, and handled by an application-native event filter. The X button now
hides the Companion like Hide. The audio selection and explicitly enabled
shortcut remain active while hidden; reopening should not require rearming.
Disable the shortcut/control, change devices or modes, or exit WorkQuest to
release it. An already-unregistered key is treated as released; other release
failures are reported, and a fresh enable retries release before re-registering.
No changes to microphone gain behavior: 0% input volume is not guaranteed mute.
Use the endpoint mute control. Native Windows testing is still required.

V0.2.9 — Soundkeeper global event hotfix
---------------------------------------
V0.2.8's thread-based shortcut did not deliver events on the user's Windows
installation. Use a dedicated, never-shown native Qt window as the shortcut
receiver instead, returning to window-based WM_HOTKEY delivery while keeping
it independent of the Companion's show/hide lifecycle. X still hides Companion.
The microphone menu displays an Events counter when the global shortcut is
enabled; it counts accepted global events, not actual audio changes. No audio
backend changes. Exit the previous build completely before installing.
Windows-native event delivery remains to be validated off-call.

V0.3.0 — The Echo / Offline Lab Preview
----------------------------------------
Soundkeeper: configure in live mode, then select Remember current setup for
startup and after Simulation in the microphone menu. Only the exact endpoint ID
and global shortcut preference are stored in local settings. No volume or mute
state is saved or written on restoration. Explicitly disabling actual controls
forgets the saved setup. Selecting a different device clears it; save again if
desired. Forget saved microphone setup removes automatic restoration without
changing the current session. Global shortcut changes for the same saved device
are remembered. Simulation never saves or controls the actual microphone.
Missing device: UNKNOWN, no fallback, no global shortcut; manually reselect.
Failed startup shortcut registration: visible warning in microphone menu.

Echo: standalone file-based benchmark, NOT integrated live captions yet.
Run Echo-Setup.bat once (internet required, downloads ~100 MB from official
whisper.cpp GitHub release v1.9.1 and pinned Hugging Face model revision; SHA-256
checked). Run Echo-Lab.bat afterwards, even disconnected from the internet.
Choose Base English/Spanish (3 threads), or Tiny English/Spanish (2 threads).
Two included 16 kHz synthetic WAV samples and reference text were generated
with eSpeak; accuracy on synthetic voices is not representative of real calls.
Measures full-file time including model load, real-time factor, sampled worker
memory, system CPU and available RAM, word error rate (case/punctuation ignored,
number formatting not normalized). No live microphone or browser audio capture,
no transcript files, no work database access. Console text remains visible until
cleared/closed. Run only with public or fictional audio, outside real assignments.
Custom public/fictional 16 kHz mono 16-bit PCM WAV, max 120 sec, e.g.:
  Echo-Lab.bat --model base --language es --threads 3 --wav "C:\test.wav"
  Optional --reference "C:\reference.txt" for word error rate.
No additional Python dependencies; upstream native engine/model files are not
bundled. Actual inference and native Windows/Qt behavior need local testing.

V0.3.1 — Echo Lab Windows path compatibility hotfix
The native engine is unchanged. Use ASCII relative command-line paths from the engine directory to avoid an MSVC Unicode argv crash (0xC0000409; upstream whisper.cpp issue #4018). Non-ASCII custom sample or model paths and paths on a different drive are staged under temporary ASCII names and cleaned on normal exit/error. Use only public or fictional WAV files. No model downloads are needed after a successful V0.3.0 setup. Existing downloaded files, settings and all other WorkQuest functionality are unchanged. Actual Windows inference still needs validation.

V0.3.2 — The Echo: Voice Trials
Run Echo-Setup.bat again to verify cached engine/Tiny/Base and download the
additional multilingual Small Q5_1 model (181 MiB; 190 MB). SHA-256 pinned to
https://huggingface.co/ggerganov/whisper.cpp/blob/0b364b566045a405be7225ee1e415a073e04da77/ggml-small-q5_1.bin
No Python dependencies added. Echo-Lab.bat now offers six full-file presets,
custom public/fictional WAV and paced chunk replay. Options 5 and 6 are Small
English and Spanish (3 threads); option 8 allows 3/5/8/10-second chunks. A blank
custom path selects the bundled synthetic sample in the selected language.
Custom WAV must be 16 kHz mono PCM 16-bit, at most 120 seconds; optional UTF-8
reference TXT. You can record yourself reading invented sentences and export
in that format in an audio editor. No natural audio samples added to the ZIP.
CLI arguments remain supported, for example:
  Echo-Lab.bat --model small --language es --threads 3 --stream --chunk 5
The paced test waits until each chunk would become available, then runs a
separate CLI process (including model reload), reporting delay after chunk end,
queue delay, total elapsed time and sampled resource usage during inference.
No overlapping audio, shared context, persistent model or real input capture.
The earliest word in a chunk also waits for the chunk's duration. Chunk files
are temporary and cleaned on ordinary exit/error; hard termination can leave
them behind. Use only public/fictional files; no real calls or client data.
Conventional WER remains unchanged. A second limited number-normalized WER
handles simple English/Spanish number words and clock phrases; it is not a
clinical accuracy score and does not normalize arbitrary numeric expressions.
WorkQuest Companion, Soundkeeper, saved microphone preferences and all live
integrations are unchanged. Native Windows inference/latency requires retesting.

V0.3.3 — The Echo: Continuous Flow / Unleashed laboratory
Install over 0.3.2; keep .venv, data and echo_lab engine/models/downloads.
Echo-Lab.bat options 1–9 are unchanged. 10 starts a resident-engine paced WAV
replay; 11 repeats the selected replay at 2, 4, 6 and 8 CPU threads, sequentially.
Existing pinned v1.9.1 engine and all three models are reused; the resident trial
requires whisper-server.exe from the official engine archive. If unavailable,
check the extracted engine files; Echo-Setup.bat verifies/reextracts the archive.
Suggested first trial: option 10, base, en, 4, blank WAV, 5, 0, 1. Then option 11,
small, es, blank WAV, 5, 0, 1. Repeat winning configuration with 1 second overlap
and 10 repetitions for a longer trial. Compare no-overlap settings first.
Model loads once per trial. HTTP traffic stays on IPv4 loopback using a random
port and path, no proxies, no external requests, no ffmpeg conversion. This
upstream server is not authenticated: public/fictional audio ONLY, do not expose
ports, run as a normal user, preferably with browser closed and internet offline
for the lab. Do not run during calls. Stop with Ctrl+C, not by forcibly closing
CMD. If forcibly terminated, confirm whisper-server.exe is not left running.
WAV chunks are encoded in memory; no transcript file is written. This is paced
file replay, not live capture. Optional overlap repeats recent source audio and
removes exact multiword matches only; may duplicate or omit words. Queue guard
skips chunks waiting over 10 seconds, reports gaps and WER includes omissions.
RTF excludes startup and is artificially reduced by skipped audio. Compare
complete runs first. Worker below-normal priority, 512 MiB available-RAM guard
checked between requests, CPU/RAM sampled across full trial including idle time.
No actual temperature measurement, automatic profile switching or guaranteed
InterpreCloud priority. Unleashed is a thread sweep in the standalone lab, not a
production mode yet. Windows server delivery/inference not validated here.
No changes to Companion, Soundkeeper, live attendance, or microphone controls.

V0.3.5 — THE ECHO: NATIVE (experimental, fictional audio only)
--------------------------------------------------------------
No new packages, models, API accounts or paid services. Whisper Echo Lab
(including option 12) remains available unchanged. This release uses a local
Windows PowerShell 5.1 helper and Windows UI Automation, not audio capture.

1. Log out of InterpreCloud. Stop other audio, including notifications; Windows
   Live Captions may recognize system-wide audio. Do not use real calls.
2. Open Windows Live Captions (Win+Ctrl+L), select Overlaid on screen, install
   English (United States) and Spanish (Mexico) manually if necessary. Close
   and reopen the native window for a fresh caption block. Keep it visible
   at bottom right; it may be covered but must not be OS-hidden.
3. Launch WorkQuest, open expanded Companion, live display (Simulation off).
   In its Live Captions ... menu, select Start Native Echo (fictional audio
   only), and confirm. Wait for status; click EN or ES and wait for Windows
   to be ready and the mirror to poll before playing the matching test WAV.
4. Compare native captions to Companion. The mirror replaces each evolving
   snapshot (it does not append duplicates or silently correct recognition).
   It suppresses pre-existing text on attach/clear/resume. If the initial
   history is revised or scrolls, it deliberately clears the mirror and asks
   you to reopen Live Captions; if the ready label isn't accessible on your
   build, the first nonempty snapshot is treated as baseline and omitted.
5. Try EN/ES switches. The status shows last selected language, not independent
   recognition verification, unless the native ready label was observed.
   Window restacking is best effort without activation; click the Companion
   if Windows pops to the front. Position the native window manually behind
   the expanded dock. No native window is hidden, moved or closed by WorkQuest.
6. Optional ... menu: enable global Ctrl+Alt+E / Ctrl+Alt+S (both registered
   together, not saved, fixed keys in this preview). If unavailable, use buttons.
   Other apps / keyboard layouts may reserve these combinations. Pause clears
   the mirror and resumes from a fresh baseline, but does not stop Windows
   recognition. Clear affects only the mirrored display, not Windows itself.
7. Compact, Hide, Simulation, Stop Native Echo, and WorkQuest exit stop the
   mirror, clear its display and release shortcuts. Re-enable manually when
   expanded. Native Live Captions continues independently. The helper has
   a timeout; on error, reopen native captions / close menus manually and retry.

No automatic bilingual detection, simultaneous recognition, or automatic
real-call capture. No transcripts are saved by WorkQuest; memory is not
secure-erased, and Windows, OS diagnostics, screen capture and other apps
are outside this guarantee. Do not use professional audio without explicit
authorization and additional validation. The Windows caption engine can
misrecognize critical quantities; read captions only as auxiliary information.
The UIA helper is isolated from the Qt GUI and has one pending request at a
time. No Windows execution validation was performed in the build environment;
UI automation, focus, readiness detection, and window ordering need testing.

V0.3.5.2 — Native Echo transport hotfix
Read snapshots continuously using a dedicated PowerShell worker; explicit EN/ES
requests retire that worker, run a separate one-shot switch, then restart the
reader. No stdin command loop. Stages and timeouts are shown in the Companion
without logging caption text or raw errors. Startup can take longer than manual
PowerShell switching because a new helper is launched. Close any open Windows
caption menus before starting or retrying; select language before playback.
If timeout persists, report the exact stage label (no transcript needed).
Pause stops reading, not Windows recognition. Consent remains mandatory.
Windows integration remains untested in the build environment.

V0.4.0-alpha.4 — The Commitment Engine (initial implementation)
-------------------------------------------------------------
Close WorkQuest and back up data before extracting this cumulative update.
Overview > Configuration: edit minimum/optimal targets in MXN, USD or
connected minutes (completed demo registry calls, including hold and all
billing dispositions). USD remains the underlying billing currency. Uncheck
persistence for a day-only goal. New dates inherit effective defaults; days
already visited are snapshotted, and explicitly editing that date replaces
its snapshot. Older releases did not store historical FX/goals, so no such
history is fabricated. Simulation configuration is persisted separately in
calls-demo.sqlite3 and does not update live earnings or preferences.
Automatic FX is opt-in in live mode and uses the free Frankfurter v2
reference-rate endpoint https://api.frankfurter.dev/v2/rate/USD/MXN.
One attempted refresh per local day (including across app restarts); failure
retains saved rate. No network call in Simulation. Reference rates are not
actual payment-provider rates. Network request and Windows Qt UI not tested
in the build environment; mocked rate validation tested.
Weekly Council: Saturday/Sunday opens next week; load any week by date.
Add one or multiple periods Monday–Saturday, after regular shift and before
midnight. No automatic commitments. Save only already-approved LSA hours.
Removing/reducing/rescheduling future commitments requires self-confirmed
LSA authorization. No message is sent to LSA. Original plans remain in an
audit history; started/past periods are not editable in Alpha IV. Existing
legacy live plans remain readable. New planner is available year-round.
Attendance: simulated observations from Available/Attempted/OnCall/WrapUp
are intersected with regular and additional scheduled periods, excluding
regular breaks, and unioned to avoid duplicate time. Clock jumps/long gaps
are not evidence. Attendance is session-only and does not award/deduct XP;
live mode shows only planned targets. Overtime changes attendance targets,
not performance targets. The approved -1000 XP voluntary abandonment rule
is represented in the policy layer, not applied automatically. Adaptive
breaks, leave/holiday target reconciliation, historical attendance storage,
within-campaign changes and verified live progression remain future work.

V0.4.0-alpha.4.1 — Startup hotfix
Create the default-unchecked Simulation checkbox before BridgeDialog and
Sentinel constructors can read mode-dependent rates or time. The dashboard
reuses that same checkbox. No data migration or feature changes. Regression
checks include a source ordering check and an optional real Qt startup smoke
check in a temporary database.

V0.4.0-alpha.5.4 — The Connected Companion (live observation pilot)
----------------------------------------------------------------
Close WorkQuest completely and back up data before extracting this cumulative
update. Install only when safely between calls. Launch.vbs remains normal.
Connectivity > Open automatic observation: confirm authorization for timing
metadata, start observation and select the same InterpreCloud Brave tab within
five seconds. Keep its address bar visible and do not switch its tabs. The
validated PowerShell accessibility reader is unchanged. It remains read-only.
Use Hide panel (observation continues), not Stop and close, to keep observing.
Show The Companion. Its live status and approximate timer now follow verified
samples. When the visible Companion's Adaptive setting is enabled, Available
compacts, OnCall expands, WrapUp stays expanded and pending WrapUp remains
expanded through Unavailable until Available. Manually hiding the Companion
is respected; the observer never opens a hidden Companion. No microphone or
caption capture is enabled by status changes. A manual hold timer stops at
observed WrapUp; live hold history is not yet persisted. Attaching mid-call
shows OnCall without inventing a start time. Unknown/stale observations (over
2.5 seconds) clear the display timer and do not imply abandonment. Native Echo
remains a fictional-audio lab only; live notes are read-only in this preview.

Optional session-only checkbox in observation panel: Use combined Bridge
earnings estimate in Overview / Companion. Enable only if authorized and
if today's relevant calls are represented in the import/observation records.
This REPLACES the manual ledger total on screen, never adds it or writes it.
Reviewed exact imports are preferred; a matching observation is omitted.
Potential overlaps or near-overlaps (within five seconds) are withheld for
review. Nonoverlapping provisional observations contribute rounded minutes
only when the lower timing bound is at least 120 seconds and both bounds
round to the same value. This assumes such calls were serviced for estimation
only. Short or boundary-uncertain observations require exact import/review;
exact pending calls are excluded from payable minutes. Connected-minute goals
use the combined connected duration, including pending and nonserviced calls
when present, and are approximate. A read error reports estimate unavailable,
not verified zero earnings. Unchecking the option or closing/revoking consent
restores the original manual ledger display. Stopping observation alone keeps
the selected historical estimate visible until the checkbox is cleared.
No changes to stored call data schema, existing records, real attendance or
XP. Observed timestamps are sampled UI estimates, not platform event times;
page delay or missed transitions can still cause discrepancies. Continue the
console reference during acceptance testing. Actual CallID values, verified
short-call submission, softphone connection health and crash recovery remain
future work. No new dependencies. Windows UI execution is still required.

===============================================================================
V0.4.0 ALPHA V.6 — THE COMPLETE WORKSTATION (pilot)
===============================================================================
Install: exit WorkQuest, including tray; back up data; extract this cumulative
archive over the existing installation. Launch.vbs. Existing databases are
preserved; observation metadata adds two tables non-destructively. No new packages.

ONE-TIME STARTUP SETUP (only if permitted by your employer):
* Connectivity > Open automatic observation: grant observation permission,
  select automatic connection on startup, and select Bridge earnings estimates.
  CallID retention is a separate checkbox; leave off unless authorized. The old
  session-only permissions are not silently upgraded. Connect automatically now
  finds one verified Brave agent page; manual foreground selection remains.
* Settings > Workstation Startup: enable Open Companion automatically at startup.
* Companion Notes / Echo menus: enable each separate remembered authorization.
  Windows Live Captions must be opened independently. Keep microphone inclusion
  off for system audio. Echo never intentionally records audio or transcripts;
  it mirrors during an observed call while the expanded Companion is visible.
* Companion Settings > Layout mode: chosen live layout is remembered.
* Stop observation stops this session; revoking permission prevents startup.
  Changing CallID permission stops the reader; start again when appropriate.
  Removing retained CallIDs deletes their logical database fields, not external
  backups or forensic remnants. Revoke Notes/Echo in their menus.

WAITING TIME: the last observed Available anchor and periodic timestamp are
saved locally. Same-local-day gaps up to two hours can restore estimated elapsed
waiting time (WAITING TIME ~). A known non-Available state resets the anchor.
No attendance or XP is credited for time not observed. Initial auto discovery
waits for a unique verified page; automatic worker recovery attempts up to
three consecutive restarts, and a destroyed window may be rediscovered. Status
remains Unknown during gaps. An already active call or interrupted call without
complete timing cannot be reconstructed; use the exact status-only import.

LIVE CALL REGISTRY: Earnings > Live Call Registry (also accessible via Overview
and Connectivity). Review authorized saved operational records by date range,
search, sort and double-click for details. Exact imports take precedence;
uniquely matched observations provide permitted metadata without double-counting.
Potential overlapping records stay visible as conflicts and are excluded from
estimates. Uncertain rounding or disposition remains pending. Manual corrections
are audited. Historical records without metadata show Not recorded. Live holds
are manual Holdkeeper sessions with approximate offsets from observed start;
completed, continuously observed calls can retain them. Zero sessions means no
manual holds logged, not proof that no hold occurred.

CallID reading is experimental: only an explicitly associated accessibility
control with a numeric value is accepted, only with separate permission. No
neighboring client fields are searched for values. The worker never modifies the
browser. Short-call selection is provisional: last readable selected radio button
plus a subsequent Available observation with Call ID label gone. This is not
proof of server-side submission. If unavailable or contradictory, review manually.
New observations remain pending until the observed close; existing estimates are
preserved. No automatic payroll, verified live attendance or XP enforcement.

Windows UI Automation and actual Qt startup are not executable in the build
environment. The 470-test suite completed with 469 passed and one Qt integration
test skipped; no failures. Test between calls and preserve exact console fallback.

ALPHA VI.6 — DIAGNOSTICS / NAVIGATION PREVIEW (2026-11-30)
- Separate sidebar destinations for The Scribe and The Black Box; categorized, collapsible navigation with stored section visibility. Existing entry points preserved as shortcuts.
- The Black Box now offers a manually generated combined JSON (format 2): selectable authorized Black Box/resources, Scribe status-only timing, Bridge checkpoints/status and sanitized Call History totals. It does not include raw console lines, client identifiers, internal record IDs, notes, captions or credentials. No automatic sharing. Review and share only if separately authorized. Accounting includes Scribe timing only with Scribe authorization; Scribe comparisons require selected authorized Bridge evidence. Local day is explicit, UTC timing groups remain separate, and calls are assigned to their starting local day. A missing/failed section is marked unavailable or database_present=false, not evidence of zero activity. Export regenerates the report and uses timestamped filenames; it never overwrites an existing export. Earlier event versions remain readable and counts are broken down by version.
- Black Box day selection uses the existing scroll-safe dropdown. No change to accounting, observation rules, payroll, schedule calculation or XP. No dependencies or persistent database schema added. Native Windows UI acceptance pending.
- Deferred: fragment reconciliation across interrupted Bridge observations, WrapUp continuity, Intake Mode and automatic language/UTC handling, broader wheel protection and Adaptive Schedule Management (full deferred rest, effective schedule and conflict resolution). This preview is deliberately limited to report/navigation improvements.

ALPHA VI.7 — ADAPTIVE WORKSTATION / ACCOUNTING INTEGRITY PREVIEW (2026-11-30)
First bounded increment of the VI.7 milestone, based on the exact VI.6 source.
- Scribe may now retain the original first OnCall and final WrapUp timestamps when repeated OnCall messages occur without intervening contradictory states and exactly one independently retained uninterrupted Bridge candidate brackets both timestamps. Competing or mismatched candidates, missing WrapUp and same-timestamp conflicts remain unresolved. Without Bridge corroboration the standalone Scribe parser remains strict. Reviewed imports retain precedence; existing candidate review, closure and holds are retained when uniquely matched. Scribe comparison and report use the same parser when Bridge comparison is authorized.
- Fragmented Bridge evidence can now corroborate the disposition of a unique complete Scribe interval. Requires ordered interrupted checkpoints, no completed candidate on any fragment, observed Unknown gaps and correctly associated status transitions, matching first/start and last/WrapUp within the existing 2.5 second margin, no competing complete intervals/observations and one independently observed final Available closure with persisted result. No new billable checkpoints or fabricated hold duration. Existing single-checkpoint and disposition rules preserved, including the existing >=120 second presumption only with corroborated finalized timing; short unreadable closure remains pending and contradictory long not-serviced remains unresolved. Interrupted WrapUp without verified closure remains pending. Gaps without a journaled Unknown are not stitched by this preview. Existing evidence remains untouched; effective display can change when stronger evidence is present.
- Call History, Companion estimates and Accounting report use the shared effective registry. No new data collection, permission changes, schema migrations, dependencies, employer actions, live XP or attendance enforcement. No layout or schedule changes. Intake, per-call default language, adaptive rest, unobserved WrapUp recovery, UTC rollover refinements and background-tab resilience remain pending. Keep the dedicated work window separate; do not deliberately interrupt live calls to test this preview.
- 654 tests: 653 passed, 1 Qt startup integration skipped on Linux/Python 3.13; 22 new synthetic regression tests. Actual Windows integration, UI behavior and live accounting require owner acceptance. Keep VI.6 ZIP and independent data backup. When off a call and administrative work complete, exit fully via tray, extract over source preserving data/, .venv/ and Echo assets, run Run-Tests.bat, and restart only if tests have no failures. Verify existing history, pending rows, Companion and Scribe reconnect. Use a fresh authorized Engineering Report after normal use if needed; no raw logs or client content. If reverting, preserve new data first and overwrite source with VI.6 rather than restoring an older database.

ALPHA VI.8 — ADAPTIVE COMPANION PREVIEW (2026-11-30)
Current cumulative source release, based on the exact VI.7 archive. Windows acceptance is required before relying on the update during professional work.
- Companion Perspectives: click Quest Remaining to alternate countdown and elapsed scheduled activity; click Earnings or Progress independently to cycle Today / This Period / Shift So Far. Choices persist in the existing commitment settings. Today retains the established daily financial goals and daily connected-time denominator. The two new earnings references are scheduled working minutes × USD 0.14, converted using the existing daily FX rate. Shift So Far advances by whole scheduled working minutes elapsed, excluding breaks, lunch and gaps; committed overtime contributes once its scheduled time elapses. Rest-period This Period is neutral. Period connected seconds and payable earnings are prorated by each completed effective call's time overlap with the period, with no extra per-fragment rounding or changes to the underlying records. Work outside a scheduled working period is included in the daily and cumulative totals, not attributed to a different period. Pending timing contributes to Progress, but not unsupported earnings; conflict rows are excluded. Manual daily earnings are available cumulatively but cannot be attributed to an individual period without timestamps. No new attendance or XP calculation.
- Intake Mode: Settings > Intake now / Expanded now, or use Compact as before. In Automatic layout mode, current verified WrapUp (and observed pending administrative work) selects Intake, with Notes hidden, metrics and Echo pane visible on a bottom-right dock. Available selects Compact; OnCall selects Expanded. Manual choice remains for the same verified status; Unknown does not switch the layout. Always Compact/Always Expanded preferences remain supported. Expanded-to-Intake transitions do not reset notes, call/hold state or native Echo workers; existing Compact behavior stops the mirror and WrapUp ends caption mirroring as before. Temporary Intake geometry does not overwrite saved floating geometry. Nominal right half of available screen, widened only to fit minimum layout. Actual form access and Windows scaling require user acceptance; Compact/Hide remain fallbacks. No employer UI interaction or automated form submission.
- Echo menu > New call language: English (default), Spanish, Last used. A reliably observed new call permits one initialization opportunity, based on the native reader's verified language. If already correct, do not switch; a manual language action cancels initialization. Unknown/reconnect does not count as a new call. If language cannot be verified within 12 seconds, do not automatically switch during interpreting; manual controls remain available. This is a bounded preview, not a guarantee of initialization for every call; actual Windows language verification and delivery are not validated here.
- Black Box: fix the VI.7 reader regression that excluded VI.6. Format-1 records for VI.4 through current VI.8 are accepted with strict field validation; future or malformed version strings are rejected. Existing retained files are not rewritten and rotation may have removed older records. Add sanitized layout-mode/reason events and Scribe scope-rejection categories (window/process/process-start/multiple/date/invalid-target/missing), not actual identifiers or payloads. No change to authorization or UTC rollover policy.
- Fragment reconciliation: journal a categorical epoch-reset marker when a same-state OnCall checkpoint is interrupted and replaced. An explicitly corroborated ordered chain can use this marker or the existing Unknown/OnCall pair; terminal closure still required. Extend only a fragmented chain's sampled initial start allowance to 3 seconds on the late side, leaving the live 2.5-second maximum gap, single-checkpoint tolerance, final WrapUp tolerance, overlap exclusion, disposition policy and reviewed-source precedence unchanged. Historical checkpoints without the required marker remain unresolved unless independently reviewed. The previously reviewed 29-minute call stays reviewed; no retrospective invention of continuity or hold time.
- No new dependencies, database schema changes, data collection permissions, adaptive break/lunch policy, background-tab observation, automatic UTC rollover, live attendance or XP activation. The existing status journal gains one allowlisted stage value; VI.7 ignores that stage in exports and may not reconcile new epoch-reset fragments after a fallback. Preserve current data when reverting; never overwrite with a stale backup.
- Portable regression suite: 671 total, 670 passed, 1 Qt integration skipped (PySide6 unavailable on Linux/Python 3.13). 17 new synthetic tests; existing Qt startup integration expanded to cover click cycling and Intake transitions on Windows. Native Windows UI/Live Captions/geometry unvalidated here. No user diagnostic files or production databases included.
- Safe installation: finish call and administrative WrapUp; explicit tray exit; independent data backup; retain VI.7 ZIP; extract over the existing WorkQuest folder (not a new nested folder), preserving data/, .venv/ and Echo assets; Run-Tests.bat; launch only on successful suite. Verify existing history and earnings, independent card clicks, automatic and manual Intake, and Scribe connection. At UTC midnight (18:00 Mexico City local on this date), preserve permitted status evidence before clearing old console logs and confirming the fresh scope. If testing cannot fit comfortably before overtime, keep VI.7 and update off-shift. Use Compact or Hide if the employer form is obstructed. No deliberate live call interruptions for testing. Rollback: preserve current data then overwrite source with VI.7; do not restore old data merely to revert software.

ALPHA VI.9 — COMPANION REFINEMENT PREVIEW (2026-11-30)
Based on the exact cumulative VI.8 source archive and the owner's end-of-day feedback. This is a focused refinement, not the planned Adaptive Campaigns milestone.
- Settings > New call layout: Intake (new default) or Expanded, persisted in the existing workstation preference store. The preference applies in Automatic mode at the next verified OnCall transition; existing forced modes, WrapUp -> Intake, Available -> Compact, Unknown preservation and manual overrides for an unchanged verified state remain. Preference changes do not resize the current call immediately. A direct Intake / Expanded button is available in the noncompact header; Compact stays separate. Notes remain held in memory across the two noncompact modes, and no Echo restart is introduced by switching them. Actual native form access and header geometry require Windows validation.
- Echo: VI.8's reader may expose caption snapshots without a verified language (the native Ready text is not always present). Within the existing 12-second initialization window, a verified new call with authorized, active, selectable Echo may request the explicitly configured language once even when the current language is unknown. Uses the same native verified-selection transport as manual selection; this may be redundant when the unknown actual language was already correct. A known correct language, Last used, a manual language action, partial starts, expired initialization and same-call reconnects do not cause a new request. The 12-second cutoff limits when an automatic request starts, not when the native worker finishes. New sanitized echo.initialize categorical outcomes distinguish explicit requests, expired/last-used/already-selected, manual cancellation and rejected dispatch. No transcript, user identifiers, or new authorization collected. Windows language selection remains unvalidated in this build environment.
- No changes to Perspectives calculations, call records, payroll estimates, accounting precedence, database schemas, schedule/adherence policies, Scribe attachment/UTC rollover, or other workflow tools. Scribe continuity and Adaptive Campaigns remain separate pending work. Existing Black Box format-1 reader accepts compatible versions VI.4 through VI.9; falling back to VI.8 can exclude new VI.9 diagnostics but does not delete them.
- Portable verification: 688 tests total, 687 passed, 1 skipped (real Qt startup integration; PySide6 unavailable in the Linux environment). 17 additional synthetic/dispatch regressions; expanded existing Qt acceptance case. Python compilation and ZIP integrity checked. No new dependencies or production data bundled. Native Windows acceptance pending.
- Off-shift installation: exit through tray, preserve an independent data backup, extract over current installation preserving data/, .venv/ and Echo assets, run Run-Tests.bat, then launch and verify totals and the new preference/button. No simulated live employer calls needed. Observe default language and automatic layout on the next normal workday; report any native switching failures. Keep VI.8 as fallback; preserve current data on rollback.

WORKQUEST 0.4.0-alpha.6.10 — ALPHA VI.10 / OPERATIONAL CONTINUITY (PARTIAL PREVIEW)
=================================================================
- Scribe: automatic same-scope discovery and reader recovery retry after 5, 10, 15, 30, then 60 seconds while authorization and automatic reconnect remain enabled. A successful usable poll resets the backoff. Stop, authorization revocation, invalid data, or a changed console identity do not silently reconnect into unverified scope. Enabling auto-connect with a confirmed scope starts discovery when idle.
- UTC rollover: stop accepting clock-only events at the date boundary; retain already committed dated evidence and refresh the new-day comparison. Guard both attachment and polling against a UTC date change. The native reader exposes HH:mm:ss.mmm only, not a calendar date or a verified chronological row identity. Automatic new-day confirmation is NOT implemented; preserve permitted prior-day evidence, then confirm a fresh current-UTC-day console. No automated clearing or browser control. Old unseen events must not be assigned today's date. Same-day reuse still requires the saved window/process identity.
- Cross-UTC calls: if both dates have independently confirmed journal events, a trailing OnCall sequence and the adjacent day's first WrapUp can form one complete interval only when exactly one uninterrupted Bridge observation brackets both boundaries and no contradictory states or timestamp conflicts occur. No guessed start/end, no new disposition rules. Shared registry, Scribe comparison and Engineering Report use the same projection. Assign by start date as before. Missing or ambiguous evidence remains incomplete; without a Bridge match no cross-day join. A historical call with no saved Scribe start or end will not be recovered by this feature alone.
- No new dependencies, database schema, permissions, UI layout, scheduling, or XP changes. Existing Black Box format-1 reader accepts VI.4 through VI.10. Native Windows reader and actual rollover require acceptance; this release does not resolve the requirement for a fresh UTC scope each day.
- Safe install: explicit tray exit, independent data/ backup, keep VI.9, extract into existing installation preserving data/, .venv/ and Echo assets. Run Run-Tests.bat, verify 0 failures and data continuity. Only confirm scope if the actual console contains exclusively current UTC-day events; do not deliberately disrupt work to test reconnection. Roll back source only after preserving current data.
- Build validation: 702 tests, 701 passed, one Qt integration skipped in Linux; 14 new synthetic cases. Python sources compile. Windows acceptance pending.
