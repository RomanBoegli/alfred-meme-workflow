# Changelog

## 2.2.0

- Videos (MP4, MOV, M4V) are memes too: they stay videos, keep their sound and show up in the grid with 🎬 and a still frame. `↩` copies the video file, so it pastes with sound wherever a file can be pasted. No `ffmpeg` needed.
- Adding a video offers **Convert to an animated GIF** in the overview (needs `ffmpeg`), which was the only option before. WebM stickers are still converted by default.
- The starter collection has its first two video memes.
- Videos that were already lying in your meme folder appear in the grid; `memeadmin` → **Annotate … without details** gives them a title and keywords.

## 2.1.0

- The manage keyword is now `memeadmin` (was `memes`), so it is harder to mix up with `meme`. Change it in Configure Workflow if you prefer.

## 2.0.0

A plain meme browser for your own collection, ready for the Alfred Gallery.

- **Choose your meme folder** when installing (Configure Workflow → Meme folder). Your memes and `_index.yml` live there. 1.x installs keep using the old workflow data folder until you pick one.
- The workflow no longer bundles memes, so it's a small download. `memes` → **Add the starter collection** downloads the 160 curated memes with notes into your folder, without overwriting anything you have.
- Removed the Telegram sticker import and the bot token setting. Adding videos still turns them into animated GIFs.
- Removed the in-workflow update check; install new releases from GitHub (or through Alfred once it's in the Gallery).
- Sharper 512 px icon.

## 1.1.0

- Update check: the `memes` menu shows "Update available" when a newer release is on GitHub (checked at most once a day); `↩` installs it, keeping your memes. `memes update` checks right away.

## 1.0.0

First public release.

- `meme [query]` shows memes in Alfred's Grid View. The query is typo-tolerant and ranked by title, keywords and notes; animated memes are marked with ▶︎.
- `↩` copies the file plus PNG/GIF image data, so pasting works in chat apps, mail, browsers and Office. `⌘↩` reveals, `⌥↩` copies the path, `⌃↩` edits.
- Every meme has a title, keywords, notes, source and date in `memes/_index.yml`.
- `memes` manages the collection: add the Finder selection (or use the "Add to Memes" Universal Action or a hotkey) with a step-by-step guide, edit, remove, annotate files without details, clean up stale entries.
- "Cut out the subject" removes the background of a still image with macOS's built-in subject detection.
- Import Telegram sticker packs from a `t.me/addstickers/…` link; emoji become the starting title and keywords.
- Videos and video stickers become animated GIFs (or WebP) with transparency; needs `ffmpeg`.
- Installed workflows keep the collection in Alfred's workflow data folder, so it survives updates; a git checkout linked with `bin/link` uses its own `memes/`.
