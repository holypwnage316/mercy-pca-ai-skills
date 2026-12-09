# Contact Forms and Follow Ups

Use this branch only when the migrated source page includes a contact, registration, request, or subscription form.

## 1. Inventory the source form

1. Record every field in order, including label, input type, placeholder, required state, options, and conditional behavior.
2. Record visible introductory copy, submit-button text, confirmation text, recipient choices, and any public contact details surrounding the form.
3. Treat dropdown labels as categorization data, not conditional email routes. Tithe.ly Forms uses one form-level **Email Responses To** list for every submission; ask Bryan which common mailbox or mailboxes should receive all responses. Preserve the dropdown choices for display and internal tagging, and do not promise per-answer email routing.

## 2. Inspect Tithe.ly before creating anything

1. Open Forms through the unified dashboard route, for example:

   `https://app.tithely.com/<organization-id>/breeze?continue=/forms`

2. Record existing forms before creating one because an empty list and a hidden onboarding dialog can look similar.
3. Open **Create New Form** only to inspect templates until Bryan has approved the field list and routing. Template choices may include General, Registration, and Blank.
4. Open Follow Ups setup read-only and record existing option names, descriptions, assignees, and deadlines. Do not infer that existing defaults apply to a new website form.

## 3. Ask for the missing decisions in one message

Ask Bryan to confirm:

- exact public fields and dropdown options;
- required versus optional fields;
- one common notification mailbox or mailbox list for all categories, because native Tithe.ly Forms does not conditionally route email by dropdown choice;
- whether submissions should add or update a person record;
- whether every submission or only selected categories should create a follow-up;
- follow-up option name, assignee, description, and days to complete;
- visitor confirmation text or email;
- spam/reCAPTCHA behavior and whether an approved synthetic test submission may be sent.

Create and embed the form once its public fields, required states, common notification mailbox, and confirmation behavior are approved. If follow-up assignment or deadlines remain unresolved, leave the follow-up automation uncreated and report that blocker separately; do not hold the approved page/form migration hostage to an independent workflow decision.

## 4. Build and connect the approved form

1. Create the form once with the approved template and field order. For an old-site contact form with custom fields, start from **Blank**, rename the section/form, and add fields by dragging them into the form canvas. Set labels, options, and required flags in the field's edit controls, then reorder the field elements to match the approved source order.
2. Open **Go to Settings** and set the approved common mailbox in **Email Responses To**. Configure the confirmation page/email text as approved, then create the form once. Reload the Forms list and verify its name, zero-entry baseline, public **View Form** URL, field order, required markers, dropdown options, and recipient setting.
3. Use **Share Form** to capture the generated embed snippet. In Tithe.ly Sites, add a **Text With Photo** block, open its Body editor's **Source code** dialog, paste the exact embed snippet, and save. Reload the Contact page and verify the embedded form's fields/options before replacing or deleting the old native contact block.
4. Create category tags from the dropdown choices only when the automation design is approved. Configure the form's **Auto-Tag Form Respondents** automation so each dropdown value applies its matching tag; verify the mappings after save.
5. Create or reuse Follow Up options only when their name, assignee, description, and deadline match the approval. A tag-triggered Follow Up can run after a respondent is matched to a Breeze profile; a brand-new form entry is not automatically a person record, so document the profile-connect step or use an explicitly approved external integration if immediate no-touch follow-up is required.
6. Save and reload Forms, Follow Ups, automations, and the staging page before claiming completion. Do not submit a test entry without Bryan's explicit approval.

## 5. Verify safely

1. Verify labels, required markers, options, confirmation copy, privacy text, and the embedded/link destination from the public staging page.
2. Verify routing configuration in the admin UI.
3. Do not submit real personal data. If Bryan approved a synthetic test, use clearly marked test values, confirm notification and follow-up creation, then remove or resolve the test record if the system permits and Bryan authorized cleanup.
4. Record the form ID/URL, page URL, follow-up option, assignee, deadline, notification targets, and test result in the migration run record.

## 6. Distinguish the built-in Sites newsletter signup

1. Treat the global **Sign up for our Newsletter** block as a mailing-list signup rather than a Breeze contact form, because its server-rendered form posts one `email` field to the Sites `/subscribers` endpoint and already includes the site's spam/reCAPTCHA flow. Do not create or embed a second form unless Bryan asks for additional fields or different behavior.
2. Verify the rendered form action, input name, and Subscribe control with a bounded DOM inspection; do not submit a real or synthetic address without explicit approval.
3. Manage subscribers and outgoing messages through Sites **Newsletters**, not Breeze Forms or Follow Ups. If that area reports that a custom domain is required, record the domain dependency and leave the signup block in place rather than inventing a workaround.
4. Explain that contact-form categories and newsletter subscriptions are separate flows: a contact-form request for weekly email does not automatically enroll the address in Sites subscribers. Ask whether that category should remain a manual request or be replaced by a link to the dedicated newsletter signup.
5. After the custom domain and newsletter sender/template are configured, obtain approval for one clearly marked synthetic signup, then verify subscriber storage, confirmation behavior, delivery, and unsubscribe handling before claiming the newsletter workflow is complete.
