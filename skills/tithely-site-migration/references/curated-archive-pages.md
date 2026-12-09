# Curated archive pages

Use this procedure after a bulk archive is uploaded and byte-verified but Tithe.ly's native attachment listing produces poor ordering, unreadable filenames, or an overly long flat page.

## 1. Preserve the verified backend

1. Keep the existing hosted files and their URLs unchanged because re-uploading would invalidate verified hashes and dependent links.
2. Do not reorder, delete, or rename backend attachments merely to improve presentation; build the public interface from the verified hosted URLs instead.
3. Export a local manifest containing each hosted URL, SHA-256, date, category/service label, and any unavailable-source note; abort if the unique hosted URL count differs from the verified archive count.

## 2. Generate the curated page body

1. Sort records by date descending and use a deterministic tie-breaker such as Morning before Evening because the public order must be stable across rebuilds.
2. Put the latest high-value records first with human-readable labels such as `Morning — November 8, 2026`.
3. Group the archive by month or another user-approved interval with newest groups first.
4. Use semantic disclosure markup to keep long archives scannable and mobile-friendly:

   `<details open><summary><strong>November</strong></summary><ul>…</ul></details>`

   For Mercy bulletin year pages, keep every month expanded by default because Bryan prefers the dates visible without another click. Keep the month headings for scanning, do not append bulletin counts, and state only that the archive is grouped by month with newest dates first.
5. Label links with readable dates and categories, not raw filenames; keep the direct verified hosted URL as the `href`.
6. Keep unavailable-source dates and reasons in the private migration ledger; do not place missing-file explanations on the public year pages unless Bryan explicitly requests them.
7. Save the generated HTML and a manifest containing the exact order, labels, URLs, and counts so the page can be rebuilt without scraping Tithe.ly.

## 3. Build an unlinked pilot

1. Create a separate Tithe.ly Page with a title that marks it as a UX pilot; do not change public navigation yet.
2. Enter the generated HTML through the page body's Source Code editor because it preserves semantic `details` and link markup more reliably than repeated visual-editor actions.
3. Save the source-code modal, then click the parent page's Save Text control; reload the page and verify the server-rendered markup before continuing.
4. Keep the original Collection, Programs, attachments, sermon links, and menu destination unchanged while the pilot is under review.

## 4. Verify the pilot

1. Compare the signed-out page against the local manifest and require:
   - exact page title and headings;
   - newest record links first;
   - exact group order and item order;
   - exactly the expected number of unique hosted PDF/file URLs;
   - zero missing or unexpected URLs;
   - no private missing-source notes or internal migration details appear unless Bryan approved them for public display;
   - the public navigation still pointing to the existing archive during the pilot.
2. Test disclosure controls by opening a collapsed group and confirming its links become visible and functional.
3. Resize the managed browser to a narrow mobile viewport, such as `390 844`, and require `document.documentElement.scrollWidth <= innerWidth + 1` because horizontal overflow makes a long archive unusable.
4. Capture signed-out desktop and mobile screenshots and record their paths in the run ledger.
5. Reuse the prior backend file-hash verification rather than downloading every file again unless a URL changed.

## 5. Roll out only after approval

1. Present the unlinked pilot URL and its verification summary for user review.
2. After explicit approval, generate matching curated pages for the remaining archive partitions from their manifests. Before creating each page, inspect the Tithe.ly Pages listing for the exact title/slug and reuse an existing page after an interruption so retries cannot create duplicates. Create one page, paste its generated HTML through the Source Code editor, click the parent Save Text control, reload signed out, and require the exact manifest count/order before creating the next page. Do not report the rollout as started until the first final page is actually saved and verified; after any progress message, continue with the next authorized tool action in the same active run instead of ending on a status-only promise.
3. Build a concise landing page with current items first and links to the verified curated archive pages. Inspect every pre-existing landing-page block and disable stale template blocks such as an empty News block before navigation cutover, because hiding the old interface behind the new body still produces a confusing public page. Reload signed out and require the intended headings and links to be present and placeholder headings or empty-state text to be absent.
4. Change the public navigation only after every replacement page passes the same signed-out desktop/mobile and URL-manifest checks. Re-read the signed-out homepage and require the exact menu href after saving because the admin menu row alone does not prove the public navigation changed.
5. Keep the backend Collection/Programs as the verified file store unless the user separately approves their removal; the curated pages are the public interface, not a replacement for the file ledger.
6. Treat deletion of a pilot page or old public interface as a separate destructive action requiring explicit approval. After approval, delete only the exact pilot slug from the Pages listing, require its public URL to return 404, and recheck every final replacement page plus navigation before claiming cleanup complete.
