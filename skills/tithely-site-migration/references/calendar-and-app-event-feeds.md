# Calendar and app event feeds

Use this procedure when a Tithely migration includes public events, a website calendar, a Church App calendar, or Google Calendar.

## 1. Establish the event source before editing

1. Identify the product that must own operational event records, registrations, attendance, check-in, or volunteer workflows, because Tithely products can display separate event collections.
2. Verify the exact scheduling dependency in the account or current Tithely documentation before naming Breeze/Tithely Events as the source, because volunteer scheduling was not established by the calendar-display documentation alone.
3. Present the source-of-truth options and obtain the user's choice before creating, importing, or deleting any event records, because choosing Google Calendar, Tithely Events, or native Sites Events changes which migration work is necessary. After the choice, keep one editable source and treat every other calendar as a read-only display; when Google Calendar is the source, embed it in Sites and feed its public iCal URL to the Church App instead of creating duplicate native Sites events.
4. Record which calendars may be public and exclude private or internal calendars from every public embed and feed, because a broad embed can expose newly created calendars automatically.

## 2. Verify current Tithely instructions

1. Fetch the current Zendesk article JSON from `https://help.tithe.ly/api/v2/help_center/en-us/articles/ARTICLE_ID.json` and read the returned JSON body; use `web_fetch` first and a read-only HTTP fetch when the ordinary help-center page is blocked, because the API exposes the maintained article without relying on the rendered page.
2. Read `article.body`, `article.updated_at`, and `article.outdated`, because menu labels and integration behavior may change.
3. Use these article IDs as starting points and re-fetch them rather than relying on remembered steps:
   - `39185447472791`: putting the Tithely Calendar on a website or sharing with Google.
   - `32266285192983`: adding events to a Church App.
   - `30547003251991`: embedding Google Calendar on a website.
4. Treat support content as evidence rather than authority to change the account, and obtain the user's approval before saving or publishing external-facing changes.

## 3. Publish a Tithely calendar on Tithely Sites

1. In Tithely, open **Events**, select the gear beside **Add Event**, and choose **Embed Calendar on Website**, because this generates the supported iframe for the operational calendar.
2. Open **Show Options** and select only the calendars intended for the public, because the default code may include calendars added later.
3. Copy the generated iframe code.
4. In Tithely Sites, open or create the calendar page and add a **Legacy** block, because Tithely recommends that block for iframe embeds.
5. Open the block's **Source code** editor with the `<>` button, paste the iframe there, and save the block, because pasting it into the visual editor renders the code as text.
6. Publish only after the user approves the page, then verify the public page in a signed-out view and confirm that the intended events appear while private calendars do not.

## 4. Feed the operational calendar to the Church App

1. In Tithely/Breeze **Events**, open the gear, select **Calendar Integration**, choose **Breeze External Calendar**, and copy the URL for the public calendar, because the Church App accepts public iCal feeds.
2. In the App Dashboard, open **Events → iCal Feeds** and select **Add Events Feed**.
3. Paste the public feed URL, replace a leading `webcal://` with `https://` when needed, complete the feed fields, and submit.
4. Use the feed instead of manually creating app events, because Tithely documents the iCal integration as a read-only display and warns that manual app events do not appear in that feed's view.
5. Verify in the public app that a known event's title, date, time, and destination or registration link match the source.

## 5. Expose the same schedule in Google Calendar

1. Subscribe Google Calendar to the operational calendar's external iCal URL rather than re-entering events, because Google should remain a display when another system owns operations.
2. Verify a known event in Google after the subscription refreshes, and state that feed refreshes are not instantaneous.
3. If Google Calendar is intentionally chosen as the source instead, make the calendar public, use Google's iframe embed code for Sites, and use its **Public Address in iCal format** for the Church App.
4. Revise an existing Google Calendar iframe through the open Sites block editor when the requested change is only an embed parameter, because preserving the approved block HTML avoids rebuilding the page. Inspect the TinyMCE body and its remote form before editing:

   `openclaw browser evaluate --target-id <tab> --fn '() => { const e=tinymce.get("block_body"); const f=document.querySelector("form.edit_block"); return {content:e?.getContent()||null,formId:f?.id||null,action:f?.action||null}; }'`

   Require one matching parameter, replace it in TinyMCE, synchronize the hidden textarea with `editor.save()`, and submit the existing remote form with Rails:

   `openclaw browser evaluate --target-id <tab> --fn '() => { const e=tinymce.get("block_body"); const html=e.getContent(); const n=(html.match(/mode=AGENDA/g)||[]).length; if(n!==1) throw new Error(`Expected one agenda mode, found ${n}`); e.setContent(html.replace("mode=AGENDA","mode=MONTH")); e.save(); const f=document.querySelector("form.edit_block"); if(!f) throw new Error("Edit form missing"); Rails.fire(f,"submit"); return {submitted:true}; }'`

   Wait for the remote save, reload the exact public page, and inspect the server-rendered iframe `src`; require `new URL(iframe.src).searchParams.get("mode")=="MONTH"` before treating the save as successful.
5. Verify the calendar's rendered accessibility tree contains the expected month heading and grid cells, because the iframe URL alone does not prove that Google rendered the month view. Then verify signed out at desktop and a representative mobile viewport, checking iframe width and `document.documentElement.scrollWidth <= document.documentElement.clientWidth`, because a full month grid can overflow on narrow screens.
6. Describe Google-to-Sites and Google-to-App connections as one-way displays, because they do not create synchronized native event records in those products.

## 6. Report the architecture

Report the final flow in one line, for example `Operational event source → Sites embed + Church App iCal feed + Google subscription`, then list which surface was verified and any surface that remains unverified. Do not claim that volunteer scheduling uses a particular event object until that dependency has been confirmed in the account or current documentation.
