# Tithe.ly Sites Block Editing

Use this reference when migrating content into an existing Tithe.ly Sites page.

## 1. Edit an existing text-with-photo block

1. Enter Sites through the unified Tithe.ly dashboard and navigate to the exact staging page.
2. Open the block's **Edit content** control; update heading, subheading, Body, and approved buttons. For exact multi-paragraph source content, open TinyMCE's **Source code** dialog, replace the placeholder HTML once, save the dialog, then click **Save Block Element**; this preserves paragraph boundaries, bold lead-ins, and exact links better than typing through the visual editor. Reload the exact staging URL and compare the ordered paragraph text after normalizing whitespace plus every final `href` against the source before continuing. Do not silently correct source wording or punctuation while migrating exact text.
3. Open **Edit image**, use **Upload New Image** for approved source assets, and save the selected image. Reload the page and inspect the rendered block's CSS background-image URL because the builder may render the image as a background rather than an img element.
4. When selecting an existing media item, click the item's nearest `.tm-cursor-pointer` card rather than its filename text, because only the card toggles selection and enables **Save and Close**. After the modal closes, click the block toolbar's **Save** and reload the page to verify the final CDN/background URL.
5. Change a block layout through its remote layout form, because checking a radio or clicking a thumbnail can preview locally without persisting. Inspect the target form and submit the selected value with the page's Rails remote helper:

   `openclaw browser evaluate --target-id <tab> --fn '() => { const f=[...document.querySelectorAll("form.js-block-layout-form")].find(x=>x.action.includes("blocks/<block-id>/")); const i=[...f.querySelectorAll("input[type=radio]")].find(x=>x.value==="<layout-value>"); i.checked=true; Rails.fire(f,"submit"); return {action:f.action,value:i.value}; }'`

   Wait for the remote update, reload the exact staging URL, and verify the server-rendered container class or layout-specific DOM. On Mercy's current template, `text_media_6` is the image-free wide text layout and `question_and_answer_6` is the wide Q&A layout; verify these values from the live form before reuse because templates can differ.
6. To set or replace a page header image, open the page-header toolbar, choose the image background mode, use **Upload from Media**, select the approved media card, click **Save and Close**, then click the page-header toolbar's explicit save control. Reload the public page and inspect the rendered CSS `background-image` URL because closing the media modal selects the asset but does not by itself prove the header persisted.
7. To move a content image into the page header, set the header background first and verify it survives reload, then switch the original content block to an image-free layout. Keep the media item in the library because removing the duplicate from the block does not require deleting the source asset.
8. Save with the block's explicit save control, reload the page, and verify the server-rendered text, buttons, width, absence of the duplicate image, and final header/background image URL.

## 2. Add or audit a new block safely

1. Capture the signed-out public page baseline and its existing block IDs before opening the block chooser, because entering a block type can create a server-side placeholder before an explicit save.
2. After opening a chooser or preview, reload the exact public staging URL and inspect for a new `id="block-<id>"`, stock imagery, or placeholder copy before doing any other edit; treat any new block as a real mutation until the signed-out page proves otherwise.
3. If the block was unintended, hide it reversibly through its status form rather than deleting it. Submit the target block's hidden status through Rails UJS:

   `openclaw browser evaluate --target-id <tab> --fn '() => { const f=[...document.querySelectorAll("form.js-block-status-form")].find(x=>x.action.includes("/blocks/<block-id>/")); const i=[...f.querySelectorAll("input[name=\"block[status]\"]")].find(x=>x.value==="hidden"); if (!f || !i) throw new Error("status form missing"); i.checked=true; Rails.fire(f,"submit"); return {action:f.action,value:i.value}; }'`

   Wait for the remote update, reload while signed in, and verify the block is marked unpublished or hidden. Then log out, reload the public page, and verify the block ID, stock image, and placeholder text are all absent before reporting restoration.
4. When the new block is intentional, configure its text, image, layout, and status before leaving the editor; reload signed out and verify the exact block order, content, final media URL, and responsive layout so a partially configured placeholder never reaches visitors.
5. For long structured pages, use one native Text With Photo block per approved section, alternate image sides where the live layout supports it, and use image-free wide blocks for the introduction and closing section; this keeps content readable without custom Legacy HTML or CSS.

## 3. Build a Q&A block from source FAQs

1. Add a **Q&A** block only after the user approves the layout; set its heading, subheading, and approved background image.
2. Use **Add element** to create one question at a time. Open the newest /blocks/<block-id>/block_elements/<element-id>/edit link, enter the exact question and complete answer, save, return to **Add element**, and repeat.
3. After all elements are saved, reload the public staging page and verify question order, complete answers, and internal links. Do not rely only on visible collapsed text in the editor.

## 4. Embed a Breeze form

1. Obtain the exact embed snippet from Forms **Share Form**.
2. Add a **Text With Photo** block at the approved page position and open the Body editor's **Source code** dialog.
3. Add the page-level heading and any context or privacy notice above the embed when the embedded form omits its own title or description, because the standalone Form description may not render inside the iframe.
4. Paste the complete embed div plus the Tithe.ly/Breeze form_embed.js script, save the element, switch the block to the verified image-free wide layout, and reload the exact page.
5. Verify the iframe renders every approved field, option, required state, and recipient or notification setting before replacing any existing block.
6. Test mobile from a fresh page load at the mobile width, require zero horizontal overflow, and compare the iframe height with the embedded form document height so the last field and Submit control are not clipped.
7. Delete an old block only after the embedded replacement is visible and functional; confirm any deletion modal explicitly, then reload and verify only the intended form remains.

## 5. Verification

1. Verify the staging page while signed in, then log out and reload it to check the visitor-visible result.
2. Check the signed-out page at desktop and mobile widths with full-page screenshots, because editor previews do not prove the visitor layout. Run `openclaw browser resize 1440 1000`, capture `openclaw browser screenshot --full-page <tab>`, then run `openclaw browser resize 390 844` and capture a second full-page screenshot. At mobile width, run `openclaw browser evaluate --target-id <tab> --fn '() => ({innerWidth,scrollWidth:document.documentElement.scrollWidth,overflow:document.documentElement.scrollWidth-innerWidth})'` and require `overflow: 0`; inspect both images for hierarchy, spacing, truncation, and readability, then restore the original viewport.
3. Verify every external action from the signed-out DOM, because visible button text does not prove the saved destination. Enumerate each approved anchor's text, absolute `href`, and `target` with `openclaw browser evaluate`; require the exact destination and `target="_blank"` when a new tab was approved, then request each destination with `web_fetch` and require a successful HTTP response.
4. Verify primary and secondary actions in rendered order and in both screenshots, because equal visual weight can obscure the preferred path. Require the primary service to appear first and remain visually dominant while approved alternatives follow as clearly secondary blocks.
5. Confirm no placeholder text remains, all source links now point to approved new-site destinations, and the old production URL was never opened in an authenticated editor.
6. Close only task tabs and preserve unrelated pre-existing tabs.