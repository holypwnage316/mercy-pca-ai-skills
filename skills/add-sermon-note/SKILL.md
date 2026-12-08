---
name: add-sermon-note
description: "Add or update Mercy sermon notes in Tithely Apps from a matching bulletin, with writable fields, verification, and cleanup."
---

# Add Mercy Sermon Note

1. Locate the exact published bulletin for the requested service and date, then extract the sermon title, speaker, passage, main proposition, and every printed outline point; do not infer or paraphrase missing content.
2. Check Tithely Apps → Sermon Notes for an existing record with the same title and date; update the exact match instead of creating a duplicate, and ask before changing an ambiguous match.
3. Set the record title, service date/time, speaker and passage metadata exactly from the bulletin or the user's correction.
4. Build the note body from the printed Sermon Notes side of the bulletin:
   - Add a `## Sermon Outline` heading.
   - Copy the main proposition exactly.
   - Add each numbered outline point as its own heading, preserving the printed verse range.
   - Insert a `{note}` user-note field directly below every outline point so app users can type notes beside the structure they were given.
   - Do not substitute one generic blank Notes section when the bulletin provides an outline.
5. Save once, then reopen or read back the same record and confirm the title, date, body text, and expected count of `{note}` fields persisted.
6. Verify the public ChurchLink note page without authentication: require HTTP 200, exact proposition and outline text, and one writable textarea for every inserted `{note}` field.
7. Confirm Tithely is signed out, close every tab opened for the task, preserve unrelated tabs, and report the public note URL plus cleanup status.
