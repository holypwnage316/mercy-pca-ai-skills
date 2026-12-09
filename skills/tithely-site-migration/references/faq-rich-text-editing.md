# Tithe.ly FAQ rich-text editing

Use this procedure when changing one FAQ answer or another TinyMCE-backed block element without replacing unrelated page content.

1. Open the public page while authenticated, enter page editing, and open the specific block element; use the element heading and visible answer as the identity check because toolbar and element refs are dynamic.

2. Click TinyMCE's `Source code` button, then inspect the modal textbox before editing; preserve every unrelated paragraph and tag because filling the whole source field replaces the element body.

3. Fill the source textbox with the complete intended HTML, click the modal's `Save` button, and then click the outer `Save Block Element` button; both saves are required because the first only returns the HTML to TinyMCE and the second persists the block element.

4. Verify the public response directly before logging out:

   `curl -fsSL "$PAGE_URL" | rg -n -i -C 2 'EXPECTED_TEXT|STALE_TEXT'`

   Require the expected text to appear and the stale text to be absent because the authenticated editor can display unsaved local state.

5. Log out of the website session, reload `$PAGE_URL`, and evaluate the signed-out page at desktop width and at `390x844`; require the expected text, absence of stale wording, and `document.documentElement.scrollWidth === innerWidth` because public rendering and narrow layouts are the visitor-facing proof.

6. Recheck any nearby link whose destination motivated the text change, then log out of the Tithe.ly dashboard and close only the task tab; preserve unrelated tabs because cleanup must not disturb the user's browser state.
