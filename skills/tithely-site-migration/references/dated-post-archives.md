# Dated post archives in Tithe.ly News

Use this branch when migrating a WordPress category, announcement archive, weekly update archive, or other dated post collection into Tithe.ly Sites News.

## 1. Classify the source by complete content

1. Query the WordPress REST API for every post in the requested category and paginate until the returned total is reached; compare the captured count to the API total because titles and opening paragraphs alone can misclassify mixed-format posts.
2. Inspect each complete rendered body, headings, links, date, slug, and images before proposing subsets; treat a pastoral reflection followed by announcements as one mixed-format weekly update when that is how the source published it, because format changes do not make it a separate content class.
3. Build a manifest with source ID, source URL, title, slug, publication datetime, complete body HTML, ordered headings, ordered links, and image references; preserve the original publication timestamp because the destination listing and archive filters depend on it.
4. Ask one bundled question for unresolved scope choices after the manifest is complete; do not infer that older formats should become a separate blog or that body wording should be rewritten.

## 2. Prove a representative pilot

1. Select at least one older mixed-format post and two recent-format posts because the pilot must exercise every source structure before bulk creation.
2. Create only the approved pilot posts, leaving destination samples and the remaining archive untouched until public verification and explicit approval.
3. Build an explicit visual-slot manifest before assigning media, naming the archive/listing page header separately from each post's featured or thumbnail image, because one supplied image can be intended for the collection brand while another is intended for every post card. Record the approved asset and crop behavior for each slot; do not treat a page header image and post thumbnail as interchangeable.
4. Set the destination title, full body HTML, original publication datetime, and approved post thumbnail, then save and reload both the public post and listing card; verify the rendered image URL and crop in each location rather than trusting the editor state.
   - Replace an existing Tithe.ly News image in one save rather than appending another image: inspect the edit form for the current image index and ID, stage the approved media URL in the next `news_post[images_attributes][<next-index>][photo_url]` field, set `news_post[images_attributes][<current-index>][_destroy]` to `true`, and submit **Save News Post** once. This preserves one featured-image association while replacing the old asset.
   - Use `openclaw browser evaluate --target-id <tab> --fn '() => [...document.querySelectorAll("input[name*=\"images_attributes\"]")].map(x=>({name:x.name,value:x.value,type:x.type}))'` before and after the save; require exactly one surviving image association after reload so a visually correct card does not hide a duplicate attachment.
   - Reload the signed-out post and listing with a unique query string such as `?verify=<nonce>`, then inspect the rendered `img.src` or direct HTML for the approved filename because an ordinary reload can briefly return a stale cached image.
5. Set the approved archive/listing header independently, reload the main archive page, and verify its rendered CSS background-image or img URL at desktop and mobile widths because a correct post thumbnail does not prove the collection header is correct.
6. Record any destination-generated behavior that the source did not specify, including automatically assigned stock images, fixed routes, native labels, and dates duplicated between the body and destination header; ask for the desired bulk rule instead of silently normalizing it.

## 3. Verify source fidelity programmatically

1. Fetch each signed-out public destination URL and parse only the article container; compare normalized text, ordered links, title, and human-readable publication date to the manifest because editor previews can conceal omissions or HTML entity differences.
2. Decode HTML entities before link comparison so a source query string containing &amp; is compared to the browser's decoded & value rather than reported as a false mismatch.
3. Require exact ordered-link counts and equality for every pilot post; report the combined verified link total so bulk authorization is grounded in visible evidence.
4. Verify the listing page shows the pilot in newest-first order and that year/month filters can retrieve older and newer publication dates; do not rely only on the default listing.
5. Test the listing and every pilot page at desktop width and a 390-pixel mobile viewport; compare document.documentElement.scrollWidth with innerWidth and inspect headings, card images, and article links because a successful save does not prove responsive usability.
6. Confirm the old source URLs still return successfully, log out, close only task tabs, and verify the tab list because staging migration must leave production and unrelated browsing state untouched.

## 4. Gate bulk work

1. Present the pilot URLs, exact text/date/link results, ordering and mobile results, and every destination-generated UX issue before requesting bulk approval.
2. Obtain explicit approval for the image rule, duplicate-date rule, deletion of destination samples, and remaining import count because pilot approval does not authorize irreversible cleanup or the full archive.
3. After approval, apply the chosen rules consistently to the manifest and import in resumable batches; verify server state before retrying any timed-out create because retries can duplicate posts.
4. For a large authorized import, submit the supported `/news` remote form with the page's CSRF token and the same Rails-UJS request headers (`Accept: text/javascript, application/javascript, application/ecmascript, application/x-ecmascript` and `X-Requested-With: XMLHttpRequest`). Include the title, full body, original `published_at`, published/feed flags, and approved `news_post[images_attributes][0][photo_url]` in the same request so Tithe.ly creates one post with the intended thumbnail. Capture the response script's destination path in the resumable ledger, keep batches bounded, and re-read the admin inventory after each batch.
5. Treat an HTML-format 500 response as indeterminate rather than failed because Tithe.ly can commit the post and then fail while rendering the wrong response format; inspect the inventory before any retry. Prefer the JavaScript Accept header, which returns the normal 200 response script.
6. After bulk creation, verify every public post against the prepared manifest for normalized article text, original date, ordered links, and thumbnail filename. If Tithe.ly strips a source emoji, resubmit that character as its numeric HTML entity and require the rendered character to match rather than silently dropping or rewriting it.
7. Delete approved destination samples one at a time only after the full real archive passes verification; after each deletion re-read the exact inventory, then require each former sample URL to return 404 and the final page counts to equal the source total.
