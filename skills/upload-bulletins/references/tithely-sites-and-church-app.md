# Tithe.ly Sites and Church App branch

Use this branch only when the request includes Tithe.ly Sites or a Church App sermon note. Keep the Reformation, Sites, main Tithe.ly dashboard, and Church App results separate, because authentication and completion in one product do not prove access or success in another.

## 1. Track destinations independently

1. Add one row per requested destination to the run record: Reformation bulletin, Tithe.ly Sites bulletin archive, and Church App sermon note. Record each row as pending, completed and verified, or blocked, because one blocked product must not erase completed work in another.
2. Record the source PDF filename, byte size, and SHA-256 once, then attach that fingerprint to each bulletin destination, because every public copy must match the supplied source unless the user explicitly authorizes a changed PDF.
3. Record the browser tab baseline and assign a stable label to every task tab, because cleanup must close only task tabs and preserve unrelated tabs.

## 2. Publish the Tithe.ly Sites bulletin

1. Reuse an authenticated Tithe.ly Sites session or enter through the organization dashboard's Sites product; verify the Sites administration surface before changing content, because the public site and the main Tithe.ly dashboard are distinct surfaces.
2. Treat the manually maintained landing page at `https://mercypca.org/pages/bulletins` and the applicable `/bulletin-archive/<year>` page as two mandatory Tithe.ly destinations. Open both and check for the service date and source fingerprint before uploading, because updating only the year archive leaves the visitor-facing latest-links page stale.
3. Upload the exact source PDF once and create or update the dated year-archive entry. Then edit the `Latest Bulletins` text block on `/pages/bulletins` so every bulletin in the current batch appears there with its morning/evening identity, full service date, and exact final PDF URL. Put the newest service first, keep all same-date services together, and keep the Browse the Archive links pointed at the current `/bulletin-archive/<year>` routes.
4. Save or publish both destinations only within the authorization already granted. Reload each saved surface before retrying an uncertain action, because a slow response or closed modal is not evidence that the update failed.
5. Verify signed-out visitor access on `/pages/bulletins` and the applicable year archive independently. Require every current-batch service/date to appear exactly once on both surfaces and require each link to resolve to the same uploaded PDF bytes, because an uploaded media file or a year-archive entry alone does not complete the Tithe.ly bulletin publication.

### Replace a corrected published PDF

1. Open the existing dated year-archive entry and the matching link on `/pages/bulletins`; record their title, service identity, date, position, and current media link before editing, because a corrected file must replace both visitor-facing references rather than create a second item.
2. Upload the corrected PDF once, replace the existing year-archive media reference, and update the matching `Latest Bulletins` link to the same final PDF URL. Save each surface once and inspect saved state after an uncertain response, because a duplicate upload or entry is not a valid recovery.
3. Reload the signed-out year archive and `/pages/bulletins`; require exactly one matching service/date link on each whose final PDF bytes match the corrected source hash, and verify the former media link is no longer either surface's target because a successful upload alone does not prove replacement.
4. Compare any separately rendered bulletin text with the corrected PDF and update it in the same change when needed, because the public page and downloadable bulletin must not disagree.

## 3. Verify the public PDF exactly

1. Download the final public PDF without an authenticated browser session:

   `curl -fsSL -D .openclaw/tmp/bulletin.headers -o .openclaw/tmp/bulletin.public.pdf '<PUBLIC_PDF_URL>'`

2. Require a final HTTP `200`, `Content-Type: application/pdf`, and a nonzero byte count, because an HTML error page can otherwise look like a successful download.
3. Verify byte-range delivery separately:

   `curl -fsSL -r 0-1023 -D .openclaw/tmp/bulletin.range.headers -o .openclaw/tmp/bulletin.range.bin '<PUBLIC_PDF_URL>'`

   Require HTTP `206`, a matching `Content-Range`, and 1024 returned bytes when the file is larger than 1024 bytes, because the app and embedded viewers may depend on range requests.
4. Compare source and public SHA-256 values:

   `shasum -a 256 '<SOURCE_PDF>' .openclaw/tmp/bulletin.public.pdf`

   Report exact-copy verification only when the hashes match, because matching titles and file sizes are insufficient.

## 4. Create the Church App note only with App access

1. Open `https://dash.churchlinkapp.com/Dash/login` in its own labeled task tab and inspect the empty form before entering credentials, because a Tithe.ly Sites or organization-dashboard session does not establish Church App access.
2. Use a credential explicitly associated with the ChurchLink/Church App dashboard or request user-assisted sign-in. Do not test an ordinary Tithe.ly credential merely because the brands are related, because failed guesses expose secrets and do not establish the correct account.
3. Follow the secure form sequence in `../church-website-login/SKILL.md`: fill and submit without an intermediate snapshot; if login fails with fields populated, clear them before capturing diagnostic state, because snapshots and DOM dumps can expose filled secrets.
4. After access is verified, create the sermon note from the verified bulletin metadata and add the requested multiline writable text-area field. Reopen or preview the note and type a temporary harmless value into the field, then remove it if the interface persists test content, because seeing a field does not prove it accepts user input.
5. If App access is blocked, leave the bulletin destinations completed, record the App row as blocked with the required access, and keep only the App login tab when the user will sign in manually, because unrelated completed work must not be repeated.

## 5. Clean up each product

1. Log out of Tithe.ly Sites through its actual authenticated logout control, then open the organization dashboard in the same browser profile, open the button with `data-testid="header-user-menu-toggle"`, and follow its **Logout** link; require the resulting page to show **Welcome Back!**, **Sign in now to access your Tithe.ly account!**, and **Login with Email**, because a Sites `/logout` navigation or a `/error/404` page does not prove the shared Tithe.ly session ended.
2. Log out of every other authenticated product whose work is complete and verify its login page or a login requirement on a protected URL, because closing a tab alone does not end the session.
3. Close completed task tabs and compare the remaining inventory with the baseline. Preserve an App login tab only during an active user-assisted sign-in pause, because it is the one resumable state still needed.
3. Report the public bulletin URLs, exact hash verification, App-note status, logout status, and tab-cleanup status as separate results, because a combined success statement can hide a partial blocker.
