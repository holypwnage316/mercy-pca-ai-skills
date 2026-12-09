# Tithe.ly Newsletter Audit and Launch Readiness

Use this branch when a Tithe.ly Sites migration includes the footer newsletter signup or when the user asks what newsletter features are already configured.

## 1. Inspect the public signup without submitting it

1. Record the public page URL and inspect the rendered footer form with a bounded browser evaluation, because visible labels alone do not establish where the form sends data:

   `openclaw browser evaluate --target-id <public-tab> --fn '() => [...document.querySelectorAll("form")].map(f => ({action:f.action,method:f.method,fields:[...f.elements].map(e=>({name:e.name,type:e.type,required:e.required}))}))'`

2. Record the form action, method, fields, required states, and surrounding explanation; do not treat a direct GET to a POST endpoint as a subscription-flow test because the methods exercise different routes.
3. Do not submit an address or create a subscriber without explicit approval, because even a synthetic signup can send confirmation email and mutate subscriber data.

## 2. Inspect the administration boundary

1. Open Tithe.ly Sites through the unified dashboard and navigate to the newsletter list and composer from the Sites interface; record the final URL, page title, and any flash notice after navigation.
2. When newsletter paths redirect to the public home page with a custom-domain notice, inspect Sites → Domains read-only and record the displayed prerequisite; do not infer that lists, subscribers, templates, or sender settings are empty because the redirect proves only that administration is gated.
3. Report each backend fact as verified, blocked, or unknown. Mark existing lists, subscriber counts, templates, sender identity, and deliverability settings unknown until the gated administration pages can be opened.
4. Explain the visitor flow from observed UI and official Tithe.ly documentation, separating the initial email submission, list/profile selection, confirmation email, and confirmed subscription; label any step not directly verified on the site.

## 3. Test safely before launch

1. Prefer a temporary verified subdomain only when the user explicitly approves the DNS and domain change, because connecting any domain is an external configuration action rather than a read-only audit.
2. If no disposable verified domain is approved, defer the end-to-end test until the production domain is connected during the authorized cutover; do not claim the staging hostname can bypass the product gate.
3. After the domain is connected, inspect lists, subscribers, templates, sender identity, and deliverability before importing or sending. Use an explicitly approved test list and address to verify form submission, list/profile selection, confirmation delivery, confirmed-list membership, unsubscribe behavior, and one test send.

## 4. Produce a launch decision

1. Identify the current weekly-email platform and authorized subscriber source before recommending migration, because the Tithe.ly footer form does not prove integration with an existing mailing list.
2. Present two launch paths:
   - use Tithe.ly Newsletter: create or select one clearly named public list, configure a verified sender address and identity, import only consented subscribers, verify authentication and deliverability settings, then run the approved end-to-end test;
   - retain the current platform: disable or replace the Tithe.ly footer signup before launch so visitors are not offered a second disconnected list.
3. Recommend one path only when the current mailing workflow, subscriber ownership, consent, and sender-domain readiness are known; otherwise ask for that single decision and keep the audit read-only.
4. State the distinction plainly: News posts, Tithe.ly People/Breeze, the church app, and Newsletter are separate products unless a verified integration proves otherwise.

## 5. Disable the Sites newsletter when the existing email system will remain

1. Capture `openclaw browser tabs --json`, label the task tab, and open Sites → Site Settings → Features, because cleanup must preserve unrelated tabs and authenticated work.
2. Run `openclaw browser snapshot --target-id <task-tab> --compact --limit 180` and locate the Newsletter row by its visible label; click the `Off` label or wrapper rather than the covered radio input, because the visible wrapper is the interactable control in this settings table.
3. Wait briefly, take a fresh snapshot, and require both the Newsletter `Off` radio to be checked and the `Organization Updated` confirmation to be visible, because a click without both checks does not prove the setting was saved.
4. Log out of Sites before public verification so authenticated controls cannot be mistaken for visitor output. On representative public pages, run a fresh browser snapshot and inspect the rendered HTML for the previous signup label, email placeholder, and subscriber endpoint; require all three indicators to be absent.
5. Resize the public tab with `openclaw browser resize 390 844 --target-id <task-tab>` and run `openclaw browser evaluate --target-id <task-tab> --fn '() => ({viewport:innerWidth,scrollWidth:document.documentElement.scrollWidth,newsletterForms:document.querySelectorAll("form[action*=subscribers], input[placeholder*=Email]").length})'`; require `viewport` and `scrollWidth` to match and `newsletterForms` to equal `0`, because desktop-only verification can miss a mobile footer variant or overflow.
6. Do not alter lists, subscribers, News posts, People/Breeze, Apps, or the retained email platform, because disabling the Sites feature should remove only the Sites Newsletter surface.

## 6. Verify cleanup

1. Log out of Sites and the broader Tithe.ly dashboard independently, because one logout does not prove the other product session ended.
2. Verify the dashboard logout by checking for an `auth.tithely.com/login` URL and page title `Login`, then close only the labeled audit or configuration tabs and compare `openclaw browser tabs --json` with the initial baseline.
3. Report that no subscription or configuration change occurred when the audit remained read-only; after an approved disable action, report the saved Off state, representative public pages checked, mobile result, logout state, and preserved unrelated tabs. List every gated fact as unknown rather than converting the blocker into a negative finding.
