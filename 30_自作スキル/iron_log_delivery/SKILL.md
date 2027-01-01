# Iron-log delivery

> これは頭脳が正本。
> 最終更新：2027-01-02

## Follow the loop-development rules ([[10_スペース/開発の最重要ルール]], agreed 2026-11-29)

- Judge the size first. Small change (light path): short change note first, build ONLY after the user says OK, never code before that OK. Big change (full path below): spec sheet first, wait for approval. This holds even on a direct order (「〜して」). No exception for post-delivery touch-ups, small add-ons, or extras found in a screenshot: each gets its change note first, and a new pointer updates the note and is re-presented before code (user closed this loophole 2026-12-26 after slips at v494–v496; gate reinforced 2026-11-29, 「絶対守ってね」).

- Size gate (2026-12-31, after the v590 slip): before presenting a change note or spec, state the size judgment and its reason first. Any one of these makes it a big change: touches multiple files / touches calculation, dates or storage / changes judgment or conclusion numbers / needs help or consultation-text follow-up. Small means all of: one file, low risk, a few lines to small scale. Exceptions (2027-01-02, settled at v594): the sw.js and test.html updates that come with every version bump do not count as multiple files, and a one-line help follow-up that only aligns wording stays a small change (changing the help explanation itself is big). Never trust a handoff or earlier chat calling it a 「変更メモ」; re-judge it yourself. Approval of a memo is not approval of a spec. When in doubt, treat it as big.

- When a fix needs decisions, open with a 決めること一覧 and decide one item at a time at the user's pace, keeping decided items on the list in the same words. The order of deciding is not approval to build. When edge cases pile up, restate the everyday behaviour in two lines and carry the rare cases on a recommendation instead of asking about each one. Explain an entry flow by walking each route step by step and count routes and buttons separately, never calling two routes one entrance because they share a button. When the user asks only for the recommendation, explain only that one.

- Full path, phase 1: write no code yet. Present a spec — target files and sections, the concrete changes, the existing features that must not be touched or broken, the step split (one step = one change unit; files are delivered whole, never split by line count), and the completion checklist — and wait for the user's approval. Write it in plain everyday words, stage by stage, each stage understandable on its own. When stages are separable, offer delivering one stage and stopping to confirm before the next instead of bundling everything into one approval. If the user says they do not understand, stop, re-present it smaller or drop that part; do not re-argue the same lump (2026-12-30: the lumped read-back spec was stopped with 「内容がよく分からないからやめとく」 and only moved when redone in stages; a 合計案 was likewise dropped with 「分からないから合計はなし」).

- In the completion checklist, mark anything that cannot be verified automatically (looks, animation, on-device rendering) as a device-check item for the user.

- Full path, phase 2: after approval, implement every step in order without stopping for per-step confirmation, unless staged delivery was agreed in phase 1, in which case deliver one stage, stop, and confirm before the next. Stop mid-way only when a decision the spec does not cover is needed. Run the phase-3 check for each step before moving to the next.

- Phase 3 (before delivery, reported with it): review as a strict reviewer — (1) syntax and references: unclosed brackets, undefined variables or functions, ID/class mismatches between files; (2) no breakage of the spec's untouchable features or saved data (IndexedDB and any remaining localStorage); (3) edge cases: empty data, zero, no input, rapid repeated taps must not error out; (4) every completion condition met, no missing code. Report which items were verified automatically and which go to the user as device checks. Fix problems before delivering, not after.

- AI team: read [[40_開発の実物/OPERATION]] before calling any seat; it is canonical for seats, signals (「会議して」「情報収集して」 and per-seat calls), which seats join automatically, call formats and the audit column, as seats change. Standing rules: auto-inclusion for BIG changes only (2026-11-29, 「大きい変更だけ自動で入れる」), small changes get NO automatic calls, free models only, one call per AI per task, no retries or self-initiated model switching, stop and report on 429/503, never send personal or record data, state what was sent in the spec or delivery report. Fact-check every claim against the real code, show what was adopted and what was not, fix only verified real bugs and report misreadings as misreadings. No majority vote; ゆち gives the recommendation and its reason, and the final decision stays the user's.

## Verify the live baseline before you build

- Read the live files in toshi1213bus-cmd/iron-log on GitHub before you build or deliver, record the commit, file sizes and version numbers you saw, and state the baseline commit and versions in the delivery.

- Treat a local copy, a remembered version and a file the user sends as a claim to check, not as proof of the latest version.

- Compare the file the user sends with the live GitHub file by content or hash before you say which one is newer.

- Diff every touched file against the live-verified baseline before delivery and read every hunk, not just the intended change.

- If the diff contains any hunk outside the approved change, stop and rebuild the delivery on the live file instead of delivering it.

- When the user says a delivery uses old data, stop and re-read the live repository before you defend the delivery.

## Check the current screen and live CSS first

- Follow the visual change gate in [[10_スペース/開発の最重要ルール]] and [[30_自作スキル/gorilla_ui_check/SKILL]] before implementing a visual change. Put current measured position and margins and an inventory of every related mechanism (animations, transitions, overlaps, parent margins) in the change note first, re-measure against those numbers before delivery, and stop tweaking to find the cause when the same spot is called misaligned twice.

- Build a mock, placement diagram or figure of an existing screen from the current live screen itself, never from memory or a simplified redraw. Open the live version in the state being judged, zero records for a first-run screen, and copy its cluster order, wording, and every field, button and label, showing each or marking it moved or removed and naming what a new element displaces. Check it against [[20_運用ルール/AGENTS]], [[30_自作スキル/gorilla_ui_check/SKILL]], and the component it imitates, including chevron tier and position and the open-heading gold line and film staying on the heading only. A layout dropping or reordering clusters is not decision-ready. When the decision is about tapping, make it respond to that tap, or label it plainly as size-only and not tappable first.

- For a new screen or a new side of the app that must match the existing app, inventory every shared element against its reference screen before the first delivery, not after device checks: frame mechanism and width, heading position and size, chevron presence, tier and right edge on every tappable row and select field, corner radius per element type (a top frame and an input or button can differ), button wording and colours, and tap feedback. Render the new screen beside the reference and check each inventoried element in place. (2026-12-30: the household side needed v571–v580 for this alignment, including 「シェブロンだけができてない」 after a chevron fix that missed a row).

- Search the rendering layer for every user-visible word you change, list each place the old word appears, and verify the change against a screenshot of the rendered page, not only the judgement function or terms you already know.

- Put the woff2 font files and bg.css into any working copy you measure in, and confirm through `document.fonts` that the real font has loaded before recording a position, margin, text or digit width; without them text measures wider and a fixed offset lands too far on the device. State viewport width and font state in the change note; numbers taken before it loaded are no measurement.

- Prefer a layout that flows from the reference element, the way the settings page help sits beside its heading, over a fixed pixel offset from measured text width. When a fixed offset is unavoidable, measure the gap and baseline against that flowing reference on every affected page, not only the first.

- Read the live theme.css on GitHub before you write a CSS rule, and grep it for every variable name you plan to use. Never invent a theme variable, because a rule that uses a missing variable has no visible effect even when the file matches byte for byte. Use the exact gold gradient, `linear-gradient(180deg, var(--gold-hi), var(--gold-lo))`.

- Check the Tailwind class remap block in theme.css before you override a utility class, because that block repaints utility classes with `!important` and a plain override loses silently. Give an override `!important` too when the remap sets the same property, and verify live instead of trusting that the files match.

- Check whether an element display comes from an ID rule before you hide it with the hidden class, because an ID rule beats the Tailwind hidden class. Add a rule such as `#topNav.hidden { display: none }`, or toggle the hidden attribute with a matching `[hidden]` rule, and verify by computed style in the live browser rather than by class list.

- Read the reference element's actual CSS before you match its frame, colour, corner radius or size, and name the rendering mechanism it uses. A real border, padding showing a gradient through, a background, a box-shadow and an outline can share the same pixel width and still look different on each edge and at the corners.

- Copy the reference element rendering mechanism and its properties, including border width, border style, border colour, border radius, background and box-sizing, unless the approved change says otherwise. State the mechanism in the delivery report and not only the measured pixel value.

- Render the changed page in the real browser before you claim two elements match, and zoom the screenshot to inspect all four corners and each edge of both elements side by side. Treat equal geometry or equal computed pixels as insufficient proof when the corners are clipped or one edge looks thinner, darker or brighter than the reference. For an overlay frame or spotlight, also render every state that shifts the layout, such as records present and absent, and confirm the whole frame stays inside the viewport for targets at the screen edges. When an element is added to or removed from a bar or row, render the new first and last elements selected too: edge styles (corner radius, selection line) move to them (v551: removing the save display gave the settings button the right-edge rounding and bent its selection line).

- When the change touches a position-coded mark, a colour retirement or unification, an accordion or bottom sheet, timer digits, a toast or a keypad, open [[30_自作スキル/iron_log_delivery/visual-and-interaction-details]] and follow the matching section.

## Confirm scope, placement and ambiguous wording before you build

- Build only the change the user approved, and build a rejected direction only after the user approves it again.

- Keep Gorilla Fitness and Gorilla Household as separate apps inside the one app (2026-12-30): separate screens, data, explanations and guidance, with no household guidance in fitness screens or documents and none the other way; only the version number is unified across the whole app. A change on one side does not add pointers, entries or explanations to the other side unless the user asks. Button wording follows the standing mapping: 記録 for leaving an event, 保存 for confirming settings or edits, 追加 for adding a thing, with the entrance label matching the opened heading.

- Keep cardio on its own page, unmerged with the workout record page, and add no timer auto-start that depends on saving, because the user saves only after all sets are done.

- Put a feature's explanation, criteria and scores in the help of the page where it appears, not where a related explanation already lives, naming that page in note and diagnostics (v515 put the stagnation criteria in the wrong page's help, fixed v516). When the user says something is missing or disappeared, verify placement and cause first, from live code and, for a data condition, their actual records, before suggesting cache or presenting a fix note; a likely condition is a hypothesis, not a memo basis (v517 conclusion guess, corrected by the user's CSV).

- When development rules or procedures are split or migrated across files, test findability before presenting the set. From each file the user would open first, search the everyday phrase they would use for each core procedure, such as 「バージョンを上げる」. If the procedure lives in another file, add a one-line signpost in the first file carrying that exact phrase and a link to the owning file, instead of duplicating the procedure or only explaining where it is after the user fails to find it (2027-01-01, brain stage 4: the version-up checklist lived in 02_開発引き継ぎ, the user searched the migrated rules file and could not find it, then approved adding the signpost line).

- Ask one clear question before you build when a number, unit or interaction target is ambiguous, and offer a short direction choice first when a design change could go two ways, such as adding a frame or keeping cards plain.

## Test interactive changes before you deliver

- Syntax check every changed JavaScript and CSS file before you deliver it.

- Test each new interactive element by the action the user will take, including tapping an undo button in a toast and opening a keypad inside a full-screen layer.

- Run a small logic check for calculations, dates and counts, including calendar-day counting for backup dates and rounding at the stated unit.

- Search test.html for old literals when a spec changes a calculated value or a label.

- Since v264 test.html carries EXPECTED_FILES (size + first 12 hex of SHA-256) for the main files (index.html, app-core.js, foods-data.js, the extras-*.js files (eight from the v445 split, plus extras-household.js since v569; extras.js itself deleted), theme.css, bg.css, sw.js) plus APP_VER matching the sw.js cache version. EVERY delivery updates entries for touched files and APP_VER and includes test.html, or a correct version fails the diagnostic. bg.css (about 1.9MB) is checked from device cache only; the rest are fetched and hashed.

- Run the diagnostic page after a spec change and confirm the checks for the new value and wording pass; a delivery with a failing check is reported as failing, with the failure named, even when the same failure occurs on the live baseline. Report counts only from the execution output itself: read the actual pass and fail counts and every failing line, and check them against any summary line before reporting. If they disagree, report the failures and the disagreement, never an all-pass. A summary, a subagent report or a remembered count is not the run (2026-12-30, v556: all 312 reported passing while the run in the conversation showed ○326・×4 with failure lines). The same check applies to any test or audit count in a delivery report, including whether a failure also occurs on the live baseline before calling it pre-existing.

- Check any safety guard against the diagnostics themselves before delivery. When a guard fires on a state the diagnostic run itself creates, such as a guard copy being present while tests run, list every diagnostic check that state can block and prove those checks still pass in that state, or exempt the running diagnostic explicitly. A guard verified only in normal use can fail its own snapshot checks on the device.

## Deliver one approved change at a time

- Deliver one change in one set of files, bump each touched file version consistently, and keep the current font sizes, size feel and black-and-gold theme variables, using theme variables for new parts.

- Keep the delivery short and plain, name the files and versions, and end with the approval question when the workflow requires confirmation before the next step. Write nothing to GitHub and register, send or pay nothing without the user's approval.

- When a fix only detects, warns about or recovers from a failure, say so plainly, name the residual risk, and state whether a root fix that removes the failure path exists before calling the work complete. The same applies to a degraded substitute for an unreadable required asset (black background, text-only, missing mark): that is not a repair. Verify each required asset loads (diagnostics and device check); if one cannot, fail visibly rather than emit an incomplete artifact, unless the user explicitly chooses that form (2026-12-29 share card, 「読めないじゃ困る」).

## Present the Git upload procedure with every delivery (rule added 2026-12-07 at the user's request)

- With every iron-log delivery, present the upload procedure tailored to that delivery, not just the file names and versions. The user uploads from Android (Acode terminal) into the clone at ~/iron-log (TERMINAL PUBLIC in the editor's file view). The normal route since 2026-12-16 is the `~/deliver.sh` script installed on the phone; read [[10_スペース/開発の最重要ルール]] before the delivery and follow it if its procedure text differs from this skill, because that file is canonical.

- Pack every delivered file (test.html included) flat into one zip and create a 1-hour temporary public link via Muse storage (`/opt/hatch/bin/remote-storage upload-file --path ~/workspace/<file> --ttl-hours 1`; one approval card; anyone with the link can open it until expiry, say so, reissue if it lapses). Pass `--ttl-hours 1` explicitly (default 48 hours) and check the returned expiry is about an hour out. Then give exactly one paste-now line (plus the deletion `rm` line below when a file is deleted) with the real link, version, summary and file names filled in: `bash ~/deliver.sh "<link>" "vXXX <summary>" <file1> <file2>`. The script pulls, downloads and unzips, shows `git status`, and stops: the user presses y only when only the delivered files changed, and only then does it add, commit and push. Enter aborts with no commit; extracted files stay until the next delivery overwrites them. After a push, verify live byte-for-byte (read-only). The push decision stays the user's.

- Label which block to paste now. Add no second command block as example or future form unless labelled not to paste now; prefer omitting it beside a paste-now line. When a command installs or replaces something, say in plain words what it does and does not touch before the user pastes it, for example that saving `deliver.sh` to the home folder runs nothing and touches no repository, and that the saved file survives closing Acode.

- When a delivery deletes a file, say so before the paste lines and name that one `deleted:` line as the correct status, the exception to the usual do-not-press-y on deleted. Give the `rm` line as its own paste first (zip extraction cannot delete), then the `deliver.sh` line including the deleted name so the deletion is staged, and verify after the push that it is gone from live. Any other deleted or extra file still means do not press y.

- When `deliver.sh`, the link or wget fails, when duplicate download names appear, or when undoing a delivered version, open [[30_自作スキル/iron_log_delivery/git-upload-fallbacks]] and follow it instead of improvising a route.

## Reference

- [[40_開発の実物/extras-map]]: extras-*.js の目次（セクション一覧・開始行・window公開一覧）。extras-*.js を変更する前に開く。作り直すのは行が増減したりセクションが動いた時だけ（2027-01-02確定）。同じ行の置き換えだけなら作り直さず、その旨を納品報告に書く。

- [[30_自作スキル/iron_log_delivery/visual-and-interaction-details]]: position-coded marks, colour inventories, accordions, sheets, timer digits, toasts and keypads. Open it when a change touches one of those.

- [[30_自作スキル/iron_log_delivery/git-upload-fallbacks]]: manual upload route, duplicate download names and undoing a version. Open it only when the normal `deliver.sh` route fails or an undo is asked for.

## Available connectors

- [GitHub](/opt/hatch/connectors/github/CONNECTOR.md) for reading the live iron-log repository, files, issues and pull requests.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Ask the user to upload the current file and state its source when the live repository and the local copy disagree and a fresh read does not settle it.

