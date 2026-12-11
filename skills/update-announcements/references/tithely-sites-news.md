# Tithely Sites news publication

Use this procedure when Tithely Sites is the requested or currently authoritative announcement destination.

## 1. Establish scope and state

1. Open `https://mercypca.org/` and `https://mercypca.org/news` signed out before choosing a backend, because the public domain is authoritative after a platform cutover even when legacy WordPress still responds elsewhere.
2. Treat a Tithely-rendered public domain as the Tithely surface and do not create a legacy WordPress copy unless the user explicitly requests dual publication, because `/wp-admin/` on the public domain may now be a Tithely route rather than evidence that WordPress remains authoritative.
3. Record every requested publication surface in the task manifest before editing, because authorization for one website does not authorize another.
4. Check `https://mercypca.org/news` for the intended title and date before creating anything, then inspect the authenticated news list for a matching draft, because an interrupted save or publication may already have created the record.
5. Reuse only an exact matching draft or post; stop and ask when multiple records plausibly match, because another create action could produce a duplicate.
6. Generate the website and social drafts from the same privacy-reviewed manifest, because separate freehand edits can reintroduce private locations, access instructions, or conflicting details.

## 2. Sign in safely

1. Reuse an authenticated Mercy Sites session when one exists, then open `https://mercypca.org/news/listing` and require the Tithely news editor or authenticated listing, because this route reaches the current Sites news administration surface.
2. When authentication is required, follow `church-website-login` and the secret-form-filling procedure in `openclaw-browser-cli`; pass authorized Bitwarden values through a non-persistent FIFO to `openclaw browser fill --fields-file`, because command arguments, ordinary files, snapshots, and output must not contain credentials.
3. Reuse the validated submit-control ref after filling and take the next snapshot only after submission or navigation, because a pre-submit snapshot can serialize the populated password.
4. Verify the authenticated page belongs to Mercy PCA before editing, because one Tithely identity can access multiple organizations and products.

## 3. Create or resume the news post

1. Open `https://mercypca.org/news/listing` and use the rendered new-post form or resume the exact matching draft, because the current Sites editor exposes the title, published date, rich-text body, and publication state there.
2. Set the title in the existing announcement style, set the intended date, and enter the complete privacy-reviewed body with headings, paragraph breaks, and public links.
3. In **Images → Upload from Media**, select the existing media item whose title is exactly `announcements.jpg`; do not select `announcement-thumbnail.jpg`. Use that same selected image for the news-listing thumbnail and the individual announcement page header, then verify both surfaces show it before completion, because the similarly named thumbnail is not Mercy's approved announcement image.
4. When the body uses TinyMCE, set and verify it through `window.tinymce.activeEditor`: call `setContent(html)`, fire `change`, then compare `getContent()` and `getContent({format:'text'})` with the manifest, because DOM text alone does not prove the editor model received the content.
5. Close any open TinyMCE **Source Code** dialog with its **Cancel** control before clicking page controls, because the modal intercepts pointer events even when the underlying button is visible.
6. Compare the editor with the manifest for quote and attribution, worship details, announcement sections, interesting links or the exact no-links sentence, dates, locations, public contacts, exclusions, and normalized destinations.
7. Leave **Published** unchecked for review-only work and save the record once, then require the saved page to show **Unpublished**, because a draft request authorizes persistence but not public release.
8. Leave the Tithely author blank when the editor offers no author choices and existing Tithely announcement posts use no author, because inventing or forcing a legacy WordPress author can create unsupported metadata.
9. Before retrying an uncertain save or publish action, inspect the current URL, saved page, authenticated news list, and public archive for the matching record, because a timeout or navigation failure does not prove the action failed.

## 4. Verify a saved draft

1. On the saved authenticated page, verify the exact title, date, complete body, headings, destinations, privacy exclusions, and visible **Unpublished** label against the manifest, because an editor-side check alone does not prove the stored record is complete.
2. Request the draft URL signed out and require a login redirect or other non-public result, then verify the title is absent from `https://mercypca.org/news`, because both checks are needed to establish that the record was not published.
3. Prepare social copy from the same manifest but leave the final post URL pending until publication, because an authenticated draft URL is not shareable.

## 5. Verify a published result

1. Open the final news URL signed out and verify the title, full body, headings, links, privacy exclusions, and absence of stale content against the manifest.
2. Open `https://mercypca.org/news` signed out and verify the matching title and date appear in the archive; require identity, not list position alone.
3. Use `web_fetch` on the final page and archive when available and require HTTP 200 responses, because an authenticated preview does not establish public reachability.
4. Add the verified public URL to the social copy and compare that copy with the published post before delivery, because draft or guessed URLs must not be shared.

## 6. Clean up

1. Activate the visible **Logout** link and then reopen `https://mercypca.org/news/listing` to require a redirect to `/login`, because navigating to a guessed logout route or closing tabs does not prove the authenticated session ended.
2. Close the admin, preview, mailbox, and public-verification tabs opened or reused for the task, then inspect the tab inventory and preserve unrelated tabs.
3. Report save/publication state, logout verification, and tab cleanup separately, because successful content work does not imply successful session cleanup.
