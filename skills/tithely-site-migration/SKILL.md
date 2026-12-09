---
name: "tithely-site-migration"
description: "Migrate Mercy pages or dated post archives into Tithe.ly Sites with source manifests, scoped pilots, verification, and safe cleanup."
---

# Tithe.ly Sites Migration

Use this workflow when Bryan asks to copy or rebuild content from the current Mercy website into the new Tithe.ly Sites staging site.

## Guardrails

1. Treat the current Mercy site as read-only because it remains live during migration; never log into or modify it unless Bryan separately requests that action.
2. Treat Tithe.ly Sites as the primary workspace for the new Mercy website; use the broader Tithe.ly dashboard only for Forms, Follow Ups, people, or other products required by the task.
3. Do not infer new wording, images, layout, links, recipients, form behavior, or follow-up rules. Inspect both sites first, then bundle every unresolved choice into one question before saving a change.
4. Preserve existing unrelated staging content and tabs because the migration is incremental.
5. Do not launch, change DNS, publish the new site to the production domain, or remove the old site unless Bryan explicitly authorizes that separate cutover.
6. When Bryan says to stop because he is taking over the page manually, stop all browser actions immediately and do not refresh, inspect, save, delete, add, log out, or close task tabs, because even cleanup can disrupt his live editor state. Cancel any pending action when possible, then report only the last server-confirmed mutation and any action whose result is uncertain; leave the authenticated session and tabs untouched unless he separately asks for cleanup.

## 1. Establish browser state and source scope

1. Read the browser-automation and openclaw-browser-cli skills when using browser CLI fallback.
2. Record existing tabs with:

   `openclaw browser tabs --json`

3. Open the exact old public URL Bryan supplied in a labeled tab; do not substitute a similar page found through search.
4. Open the exact corresponding Tithe.ly staging URL in a second labeled tab.
5. Verify the two URLs and page titles before extracting or editing.

## 2. Capture the old page without changing it

1. Read the rendered old page and capture:
   - page title and introductory copy;
   - headings and ordered sections;
   - FAQ questions and complete answers, including links;
   - service times, addresses, phone numbers, and other factual details;
   - images and CSS background-image URLs with dimensions when available;
   - forms, field labels, select options, required states, confirmation text, and destination links.
2. For accordions or collapsed content, inspect the rendered DOM rather than only visible text. A bounded CLI evaluation can enumerate the complete entries:

   `openclaw browser evaluate --target-id <source-tab> --fn '() => [...document.querySelectorAll("details")].map(d => ({text:d.innerText,links:[...d.querySelectorAll("a")].map(a=>({text:a.innerText,href:a.href}))}))'`

3. Record conflicting facts instead of resolving them silently. Ask Bryan which value to migrate when the old page disagrees with the staging site's known organization data.
4. Keep the old site tab read-only throughout the task; verify no authenticated old-site editor was opened.

## 3. Inspect Tithe.ly before designing the migration

1. Log in through the unified Tithe.ly account at `https://app.tithely.com/login`, then enter Sites through the **Sites** product link. Do not use the staging site's `/login` form with the unified account because it is a separate legacy login.
2. Fill credentials from the `Tithely` Bitwarden item through a FIFO-backed `openclaw browser fill --fields-file` call. Do not snapshot after filling a password; submit with the ref from the pre-fill snapshot, then snapshot after navigation.
3. Navigate to the exact staging page and inspect:
   - existing page title, navigation location, template blocks, and hidden blocks;
   - available edit controls for page header, block image, block content, element text, and page body text;
   - whether saving is immediate or requires **Save Text**, **Save Block**, or another explicit control.
4. Inspect Forms and Follow Ups read-only when the source page includes a form. Follow the optional setup branch in `references/contact-forms-and-followups.md`; when the source includes a routing/category dropdown or requires Follow Ups, also follow `references/contact-routing-and-followups.md` so notification recipients, category tags, profile matching, and follow-up assignment are handled separately.
5. When the migration includes the footer newsletter signup or a newsletter-readiness audit, follow `references/newsletter-audit-and-launch.md` so the public POST form, domain gate, backend unknowns, testing boundary, and launch decision are verified without creating a subscriber.
6. When editing page blocks, images, Q&A elements, or embedded forms, follow `references/sites-block-editing.md` so each save is verified from the server-rendered staging page before dependent edits.
6. When migrating a large file or record archive, follow `references/bulk-archive-ux.md` before bulk uploads because the pilot must prove public ordering, labels, grouping, mobile readability, and stable links—not merely file presence. If the native attachment listing still produces a poor archive after verified uploads, follow `references/curated-archive-pages.md` to build an unlinked curated-page pilot from the existing hosted URLs before changing navigation. When migrating a WordPress category or other dated post archive into Tithe.ly News, follow `references/dated-post-archives.md` so full-body classification, source manifests, representative pilots, exact link checks, destination-generated imagery, and bulk approval are handled before the remaining import.
7. When migrating a leadership or staff page backed by Tithe.ly people profiles, follow `references/leadership-people.md` so existing profiles are reused, one display group controls the page, verified source images replace template stock imagery, and sample-user deletion waits for public verification.
8. When the user explicitly authorizes launch or asks for a production-domain plan, follow `references/production-domain-cutover.md` so current Tithe.ly requirements are rechecked, authoritative DNS and rollback values are captured, email records remain unchanged, and signed-out production verification precedes retirement of the old host.
9. Compare source requirements to available staging controls and ask one bundled question for every choice the source cannot answer, including whether a form is embedded or placed on a dedicated page and, for a dedicated form, whether its text and button belong inside an existing related content block or in a separate block; also resolve content adaptation, image selection, form routing, follow-up assignment, and links that should remain on the old site before editing, because choosing only the page location does not settle the link placement.

## 4. Build only the approved staging version

1. Use the existing Tithe.ly page and layout when Bryan approves migration into that layout; reproduce the old layout only when he explicitly requests a close visual match.
2. Copy source wording exactly when requested. Otherwise preserve meaning and structure while adapting only the formatting needed by Tithe.ly.
3. Reuse source images only when Bryan approved them or the request explicitly includes the full page as-is. Download the exact source asset, verify that its MIME type and dimensions match an image rather than an error page, and upload it once with descriptive alt text. If the original image URL is dead, recover the exact archived asset from an authoritative snapshot such as the Wayback Machine; verify the recovered file before upload and never substitute a different image without asking. After save, reload the staging page and verify the final CDN/background-image URL.
4. Preserve source links unless Bryan directs a new-site destination. During migration, ask before replacing a live WordPress link with a staging or future URL.
5. Make one narrow edit at a time. After each modal or save action, reload the staging page and verify the server-rendered result before the next dependent edit. When a block layout thumbnail changes the preview but does not survive reload, set the intended `input[name="block[layout]"]` radio in that block's `.js-block-layout-form` and submit it through the site's Rails UJS handler with `Rails.fire(form, "submit")`; reload and verify the server-rendered column classes before continuing, because a thumbnail click alone can be preview-only.
6. When Bryan requests timed progress reports, record the next update deadline before starting the next tool loop and send a concise non-final status by that deadline even when the same blocker remains. Before each update, read the current server state or local artifact and report only an observed saved result, verified count, or concrete blocker; never describe a plan, restart, or intended next step as progress already underway. If a previous turn ended without a persistent worker, say plainly that no work continued before resuming. Continue with the next tool action in the same turn after each status update, because sending an update alone does not keep the work active. After each long-running call or troubleshooting cycle, compare elapsed time with the requested interval; state the last verified save, the current blocker, and what remains, then set the next deadline. Keep the work in an active run or arrange a persistent completion/watch path before promising another timed update. If the run must end, state that work is paused and do not promise a clock time; never end the turn with a future update promise that has no delivery mechanism. Do not let repeated tool calls postpone the update, because silence is not an acceptable progress signal.
7. Never create a duplicate page, form, follow-up option, or media item merely because an action timed out; inspect the server state first.

## 5. Preflight and verification

1. Reload the public staging page outside the edit modal and compare it with the approved migration manifest.
2. Verify:
   - exact page URL and title;
   - required headings, paragraphs, FAQs, and links;
   - images and alt text;
   - service times, address, phone, and contact details;
   - no placeholder text remains;
   - no source-only private data or forwarding headers leaked;
   - old production page remains unchanged and accessible.
3. When a form is included, verify field labels, required states, options, submission destination, confirmation behavior, notifications, and follow-up automation without submitting real personal data. Use an explicitly approved synthetic test only when Bryan authorizes a test submission.
4. Capture a concise completion record containing source URL, staging URL, choices Bryan approved, assets migrated, forms/follow-ups created, verification results, and remaining blockers.

## 6. Logout and cleanup

1. Log out of Sites with its footer **Logout** link and verify the signed-out message.
2. Log out of the Tithe.ly/Breeze dashboard separately whenever it was opened, because signing out of Sites does not prove the broader product session ended. Open the dashboard profile menu, activate **Logout**, run `openclaw browser wait --time 1500`, and verify that the resulting URL is on `auth.tithely.com/login` with the page title `Login`.
3. Close only tabs opened for the migration and verify their tab IDs are gone with `openclaw browser tabs --json`; preserve every tab recorded in the initial baseline.
4. Report what changed only after server-rendered verification. If the work is blocked on a decision, report the exact unresolved choices and make no speculative mutation.
