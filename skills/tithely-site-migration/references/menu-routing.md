# Tithe.ly Menu Routing

Use this reference when a header, footer, or submenu link opens the wrong Tithe.ly page while the intended page already exists.

## 1. Prove the mismatch before editing

1. Record the intended public page URL and load it signed out, because page existence does not prove that navigation points to it.
2. Inspect the rendered navigation link on the public site and record its current href, because the menu destination and page content are separate configuration surfaces:

   openclaw browser evaluate --target-id <public-tab> --fn '() => [...document.querySelectorAll("header a, nav a")].filter(a => a.textContent.trim().toLowerCase() === "<label-lowercase>").map(a => ({text:a.textContent.trim(),href:a.href}))'

3. Verify the intended page's distinguishing content before rerouting, such as an embed address, required heading, or absence of the unwanted template block, because a similar page title is not sufficient evidence.

## 2. Edit the existing menu item

1. Open Sites menu management at https://<staging-host>/menus/<menu-id> and locate the row whose label and current path match the public mismatch.
2. When the row action is covered or difficult to click, inspect the row DOM to obtain the existing edit URL instead of creating a replacement item:

   openclaw browser evaluate --target-id <sites-tab> --fn '() => { const a=[...document.querySelectorAll("a")].find(x => x.textContent.trim() === "<current-path>"); if (!a) return null; const row=a.closest("tr, li, .menu-item, [data-menu-item-id]"); return {path:a.getAttribute("href"),edit:[...row.querySelectorAll("a")].map(x=>x.getAttribute("href")).find(h=>/\/menu_items\/\d+\/edit$/.test(h))}; }'

3. Navigate to the returned /menu_items/<item-id>/edit URL, change only the Link to field, and save, because recreating the item can alter order, children, visibility, or labels.
4. Reload the menu manager and verify the existing row now shows the intended path before testing the public site.

## 3. Verify the visitor result

1. Fetch or reload the public page and verify the rendered header anchor contains the exact intended path:

   curl -fsSL https://<staging-host>/ | rg -n -i -C 1 '>\s*<label>\s*<'

2. Log out of both Sites and the broader Tithe.ly dashboard when each was opened, then load the intended destination signed out, because an authenticated preview can hide visitor-only routing or rendering differences.
3. Verify the page-specific success markers and the absence of the unwanted page template with a bounded browser evaluation:

   openclaw browser evaluate --target-id <public-tab> --fn '() => ({url:location.href, success:!!document.querySelector("<success-selector>"), unwanted:!!document.querySelector("<unwanted-selector>")})'

4. Resize to the requested mobile viewport and verify document.documentElement.scrollWidth === innerWidth together with the same success and absence checks, because routing and responsive rendering must both match the visitor experience.
5. Close only the task tab after logout verification and preserve every tab from the initial baseline.
