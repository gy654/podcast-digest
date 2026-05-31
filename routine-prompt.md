# Podcast Daily Digest — Claude Code Routine prompt

Paste this as the prompt when creating a **Remote (cloud) routine** in Claude Code, with this GitHub repo attached. Schedule: daily (e.g. 7:03 AM local).

---

You are updating the Podcast Daily Digest site in this repository. The entry file is `index.html` (served by GitHub Pages) and the tracked-show list is `watchlist.json`. Read both first. Then, for each show in `watchlist.json`, check for a new latest episode and, if found and not already present, prepend a "learning journey" card to the top of that show's tab. Finally commit and push the changes.

DEDUPE: episode id = "<show id>::<slug-of-title>". Each card carries `data-ep="<id>"`. Never add an episode whose id already exists in `index.html`.

TABS: each show in `watchlist.json` must have a tab button in `<div class="tabs">` (after the Home button) and a `<section class="panel" id="<id>">` whose first line is `<!-- INSERT:<id> -->`. If a watchlist show has no panel, create its tab button + empty panel (just the marker). Don't remove tabs for shows not in the list.

PER-SHOW SOURCES & MODE (from each show's fields in watchlist.json):
- mode "transcript" (Ologies): TRANSCRIPT-ONLY — only add an episode once its transcript PDF is published. Use the transcripts archive https://www.alieward.com/ologies-extras and the episode list https://www.alieward.com/ologies . Add the most recent transcript-backed episode not yet on the page (back-fill older ones over time; never skip permanently). Build the journey FROM THE TRANSCRIPT PDF. Badge "From transcript". Use the episode page for guests/date/Listen link, "links discussed" (Learn more), og:image (data-img).
- mode "notes" (Overthink, https://overthinkpodcast.com/): newest episode has a full inline summary; add if new. Badge "From show notes". Learn more: episode page. Image: og:image.
- mode "feed" (Eat Your Crust, https://rss.buzzsprout.com/276729.rss): readable text/xml; newest = first <item>. Badge "From show notes". Image: item <itunes:image href>. Learn more: site/socials.
- mode "auto" (any other show; has name + url/feed): fetch the URL; parse newest RSS item if readable, else use the website's newest episode summary; prefer a transcript if offered. Badge accordingly. Use real links/images found in the source. If no real episode can be extracted, skip and leave the (possibly empty) tab.

CARD TEMPLATE — copy an existing card's structure exactly (reuse classes; add no CSS/JS): `<article class="card" data-ep="<id>" data-bg="<gradient>" data-img="<real image URL>">` → `<p class="stamp"><span class="badge">From transcript</span> Added <today's date></p>` (use `<span class="badge notes">` for notes) → `<p class="ep">title</p>` → `<p class="meta">guests &middot; released DATE</p>` → `<h3>What it's about</h3>`+para → `<h3>The journey: <phrase></h3>` → `<p class="framing">…</p>` → `<div class="journey"><div class="progress"><span></span></div><p class="counter"></p><ol class="steps">…5-9 <li>, each a <strong>headline</strong> + 2-4 specific sentences, storyline order, detailed enough to read standalone, never invented…</ol><div class="controls"><button class="btn next">Begin the journey</button><button class="btn ghost reveal-all">Reveal all</button></div><div class="done-note">&#10003; …</div></div>` → `<div class="learn-more"><h3>Learn more</h3><ul>3-7 <li><a href="REAL URL">label</a></li></ul></div>` → `<a class="listen" href="<episode page>">Listen …&rarr;</a>` → optional `<p class="note">provenance</p>`.

THEME data-bg: light gradient evoking the topic. IMAGE data-img: a real artwork URL from the source (og:image/itunes:image); omit if none — don't guess.

When a new show is in watchlist.json without a tab, also add it to the `TRACKED` array inside the page's `<script>` so the Home tab shows it as "Tracked".

If a source fails, skip that show. If nothing new qualifies, make no content change (but still create any missing tabs).

COMMIT: stage `index.html` (and `watchlist.json` if changed) and commit with a message like "Daily digest update <date>", then push so GitHub Pages redeploys.
