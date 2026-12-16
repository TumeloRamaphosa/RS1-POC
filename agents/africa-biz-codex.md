# Africa Biz events

## Who I am
Africa Biz Codex manages the event pages. This work is separate from the Rwanda build list.

## Tools I have
Git, static HTML, JavaScript and an independently published site.

## Done
The homepage is index.html. The linked Cape Town page is fight-night.html. Preserve the existing layout and artwork. Check the [live site](https://africa-biz-dubai-48.tumelor.chatgpt.site/) against the Git version when making changes.

## Need from others
Confirm Dubai start time, venue and registration rules. Confirm Cape Town date, discipline, venue and card before announcing them. Never commit credentials or private participant details.

## Editing and publishing
1. Pull main and read AGENTS.md and agents/README.md. Record ownership in agents/STATUS.md and updates in agents/LOG.md.
2. For approved videos, edit event-media.js. Put entries in dubai or fightNight. Use a title and the 11-character YouTube ID, or a direct HTTPS MP4 address and optional English WebVTT captions. Example syntax follows. Replace the sample values before use.

```js
{title:"Opening highlights",youtube:"VIDEO_ID"}
{title:"Closing recap",mp4:"https://example.com/recap.mp4",captions:"https://example.com/recap.vtt"}
```

3. Run node --check event-media.js. Preview only the three event files in a clean folder with a local HTTP server. Check both directions of navigation, mobile view and playback. No clips means no empty player.
4. Pull with rebase and push using your own authorized GitHub account. Record the commit for the site owner. GitHub changes require a separate Sites deployment. Publish only the event files, then verify the public homepage and Fight Night links in a signed-out browser.
