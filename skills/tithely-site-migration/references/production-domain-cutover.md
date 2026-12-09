# Production domain cutover

Use this branch only after the staging site is complete and the user explicitly authorizes launch.

1. Inventory the authoritative DNS before editing it so rollback preserves every service. Run each name and record type as a separate query because one mixed `dig` invocation can silently apply the final type globally and omit records:

   `dig +short NS <domain>`

   `dig +noall +answer <domain> SOA`

   `dig +noall +answer <domain> A`

   `dig +noall +answer www.<domain> A`

   `dig +noall +answer <domain> AAAA`

   `dig +noall +answer www.<domain> AAAA`

   `dig +noall +answer www.<domain> CNAME`

   `dig +noall +answer <domain> MX`

   `dig +noall +answer <domain> TXT`

   `dig +noall +answer _dmarc.<domain> TXT`

   Query the domain's RDAP record to identify the registrar, but treat the NS and SOA answers as authoritative for the DNS host. Inspect the authoritative DNS control panel to capture records that cannot be enumerated from public DNS, including known DKIM selectors and service-specific subdomains. Save the existing root and `www` web records, TTLs, and complete mail-related records as the rollback baseline, then confirm each command returned the expected name and type before proposing a cutover.

2. Re-read Tithe.ly's current launch requirements before proposing values because hosting targets can change. Fetch the official article through its public Zendesk API when the rendered help page blocks automation:

   `curl -sS 'https://support.tithe.ly/api/v2/help_center/en-us/articles/30802316124567.json' | jq -r '.article.updated_at, .article.html_url, .article.body'`

   Extract the required root and `www` record types and targets, the domain format expected in Sites, AAAA handling, and Cloudflare proxy requirement. Do not rely on a previously remembered IP address.

3. Present one explicit approval checkpoint containing the exact DNS records to replace, the records that will remain untouched, the launch window, the rollback values, and the post-cutover checks. Treat production DNS changes and making a domain primary as one authorized cutover; do not infer approval from staging edits or planning.

4. Change only the root and `www` website records at the authoritative DNS host. Preserve MX, SPF, DKIM, DMARC, verification TXT, autodiscovery, subdomains, and every unrelated record because Tithe.ly hosts the website but not email. Remove an existing `www` CNAME or root/`www` AAAA record only when it conflicts with the current official Tithe.ly instructions, and keep its old value in the rollback baseline.

5. In Tithe.ly Sites, open Settings → Domains, add the exact domain format required by the current help article, save it, and make it primary only after the required DNS answers resolve to Tithe.ly. Verify both apex and `www` routes rather than assuming Tithe.ly's redirect direction.

6. Poll authoritative DNS and public HTTPS with bounded checks:

   `dig @<authoritative-ns> +noall +answer A <domain> A www.<domain> AAAA <domain> AAAA www.<domain>`

   `curl -sSIL --max-time 20 https://<domain>/`

   `curl -sSIL --max-time 20 https://www.<domain>/`

   Require the intended A answers, a valid HTTPS response, one canonical hostname, and no redirect loop. Allow certificate issuance and resolver caches time to settle without repeatedly changing records.

7. Re-query `MX`, root `TXT`, `_dmarc` TXT, and known DKIM selectors after the web cutover, and compare them exactly with the baseline. Send or receive a real test message only with separate authorization because DNS equality verifies preservation but not end-to-end mail delivery.

8. Verify the public site signed out on desktop and a 390px mobile viewport. Check the homepage, navigation, forms, giving, events, media, sermons, bulletins, announcements, images, downloads, and horizontal overflow; inspect source and generated links for staging-host or retired-host dependencies.

9. After the production domain is primary, open Settings → Redirects and add the old-to-new path map because Tithe.ly enables redirects only after launch. Use relative destinations for internal pages, absolute destinations only for external sites, avoid redirect chains, preserve default redirects, and test every source URL for a direct 301 to its final destination.

10. Update feeds, app links, sitemaps, canonical URLs, and integrations that still use the staging hostname only after the production hostname works. Keep the old host active for an agreed observation window; do not cancel hosting or delete source content during launch.

11. Roll back when the site cannot serve valid HTTPS, critical routes fail, or email records changed unexpectedly. Restore the recorded root and `www` records exactly, remove or demote the new primary domain only when needed to stop a loop, verify the old site and mail DNS, and report the observed failure before attempting a second cutover.
