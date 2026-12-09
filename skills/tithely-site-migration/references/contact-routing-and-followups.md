# Tithe.ly Contact Routing and Follow Ups

Use this reference when migrating a contact form that includes a routing/category dropdown.

## 1. Separate notification routing from internal workflow

1. Configure **Email Responses To** with the approved shared recipient or comma-separated recipient list, because a Breeze form sends every submission to the same form-level recipients.
2. Preserve the source category dropdown, because its selected value can still drive tags and follow-up routing even though it cannot conditionally change the notification email recipient.
3. Verify the saved recipient value by reopening the form's settings; do not infer delivery from the form embed alone.

## 2. Build the form without test submissions

1. Create the form fields and category options from the approved migration manifest.
2. Keep first/last-name required states consistent with the source; use required email, category, subject, and message fields only when approved.
3. Obtain the exact embed snippet from **Share Form**, embed it on the staging Contact page, and verify the rendered iframe before deleting the old staging contact block.
4. Do not submit synthetic personal data unless Bryan explicitly authorizes a test submission, because a submission can create people, tags, emails, and follow-up actions.

## 3. Route categories through tags and follow ups

1. Configure the dropdown's per-option auto-tagging, using one stable tag per category, because Breeze can apply a different tag for each selected answer.
2. Create or reuse one Follow Up option per category only after the assignee and deadline are confirmed.
3. Create one Automation per category with this sequence:
   - when a person is newly added to the category tag;
   - assign the matching Follow Up option;
   - keep the deadline and assignee from the approved workflow.
4. Record that form respondents who already match Breeze profiles can be tagged automatically, while brand-new respondents must first be connected to a Breeze profile from **Forms → View Entries → More Actions → Connect Person**; the tag-triggered Follow Up then runs after profile connection. Treat this human profile-matching step as part of the workflow rather than promising an immediate native Follow Up for unknown visitors.
5. If Bryan requires immediate category-specific follow-ups with no profile-connection step, stop and propose a custom/external integration; do not claim the native form builder can do conditional recipient routing or immediate unknown-person follow-ups.

## 4. Verify the configuration

1. Reopen the form and verify field order, labels, required states, category options, confirmation page/email text, and **Email Responses To**.
2. Reopen each category tag, Automation, and Follow Up option and verify the names, assignee, deadline, and tag-to-follow-up mapping.
3. Reload the staging Contact page logged out and verify the embedded form renders once and the old native form is absent.
4. Report the profile-connection limitation in the completion summary so the church knows how new submissions become follow-ups.
