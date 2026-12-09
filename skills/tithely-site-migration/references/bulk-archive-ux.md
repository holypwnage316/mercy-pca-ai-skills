# Bulk archive UX and upload runbook

Use this branch when a Tithe.ly migration creates a public archive with many files or records.

1. Build an immutable source manifest before any upload; include display label, intended global order, source path, byte count, SHA-256, destination section, and status because a completed upload is not proof of correct placement.
2. Create the destination structure, then upload a two-to-four-item pilot in the exact intended sequence. Reload the signed-out public page and record whether Tithe.ly prepends, appends, reverses, or groups items by save batch because upload order can differ from display order.
3. Define the public acceptance check before bulk work: newest item first when appropriate, readable labels, clear year/month grouping, no duplicate or misplaced files, mobile readability, direct downloads, and stable navigation. Treat these UX checks as required alongside HTTP and hash verification.
4. If the pilot cannot produce the required global order across separate batches, stop before bulk upload and ask whether to use a curated landing/index page or another native structure. Do not finish the archive and defer ordering as cosmetic cleanup, because correcting it can change URLs and invalidate dependent links.
5. For each approved batch, assert the exact destination URL, record title, parent collection, existing filenames, expected baseline count, and empty pending inputs before staging. Upload from a materialized file array rather than a stdin-fed loop, then verify each staged filename and byte count.
6. Before save, require the server baseline plus the exact pending batch and no unexpected items. After save, reload the signed-out page, reconcile exact count and filenames, download every new file, and compare byte count, PDF magic, and SHA-256 before updating the ledger.
7. Stop immediately on a target mismatch, count drift, unexpected filename, or wrong public order. Inspect server state before retrying; request explicit approval before deleting or moving any persisted item.
8. Keep dependent URL rewrites and navigation changes until the archive structure, public ordering, and hosted-file hashes have passed. Reverify every rewritten public link afterward.
