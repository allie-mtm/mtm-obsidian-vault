---
type: workflow
status: active
created: 2026-11-24
tags: [configurator, fact-base, automation, apps-script, google-drive]
related:
  - "[[2026-11-24 Configurator Option Export — Review (Q4 2026)]]"
---

# Configurator Export Alert (Apps Script)

Emails Allie when a file is added to (or replaced in) Daniel's configurator export folder. Runs daily in Allie's own Google account at script.google.com. It's free and keeps running when the Mac is off.

- **Folder watched:** https://drive.google.com/drive/folders/1MIp0mBBlNYzHnxb4hLzfke4KBUCSxTFV (subfolders too, e.g. `csv/`)
- **Schedule:** daily, ~7am. Quiet days send nothing. Daily also catches off-cycle re-uploads.
- **First run:** records a starting point only. It does not email the files that are already there.
- **If it breaks** (folder moved or access removed): Google emails Allie its own "script failure" notice.

## Status
**LIVE since 2026-11-24.** Set up by Claude in Allie's browser, and Allie granted the permissions herself.
- Project: https://script.google.com/home/projects/1MtpDw1QfModdrX9tjutCdSDKXz-vKb3REq5P0osvVXZ9dDIBRxajvFfH/edit
- 1 time-based trigger runs `checkConfiguratorExports` daily at about 7am. `setup` completed at 1:23pm.
- Not tested yet: a manual run of `checkConfiguratorExports`. The editor's function dropdown didn't accept automated clicks. The first real test is the 2026-11-25 ~7am run, and if it fails Google emails a failure notice.

## Setup (one time, ~5 min)
1. Go to https://script.google.com and click **New project**. Rename it "Configurator Export Alert".
2. Delete the sample code and paste in the script below. Click **Save**.
3. In the function dropdown at the top, pick **setup** and click **Run**.
4. Google asks for permission. Click **Review permissions**, choose your account, then **Advanced → Go to Configurator Export Alert → Allow**. It asks for Drive access because Apps Script can't limit access to one folder. The script only *reads*.
5. Done. Check under **Triggers** (clock icon, left side). You should see one daily trigger for `checkConfiguratorExports`.

To stop it, delete the trigger, or delete the project.

## Script
```javascript
const FOLDER_ID = '1MIp0mBBlNYzHnxb4hLzfke4KBUCSxTFV';

// Run once: sets the starting point and creates the daily trigger.
function setup() {
  ScriptApp.getProjectTriggers().forEach(t => ScriptApp.deleteTrigger(t));
  ScriptApp.newTrigger('checkConfiguratorExports').timeBased().everyDays(1).atHour(7).create();
  PropertiesService.getUserProperties().setProperty('lastCheck', String(Date.now()));
}

function checkConfiguratorExports() {
  const props = PropertiesService.getUserProperties();
  const last = Number(props.getProperty('lastCheck') || Date.now());
  const now = Date.now();
  const hits = [];
  scan_(DriveApp.getFolderById(FOLDER_ID), '', last, hits);

  if (hits.length) {
    const lines = hits.map(h => `• ${h.kind}: ${h.path}\n  ${h.url}`).join('\n\n');
    MailApp.sendEmail(
      Session.getEffectiveUser().getEmail(),
      `Configurator export folder: ${hits.length} new/updated file(s)`,
      `Daniel's configurator export folder has changes:\n\n${lines}\n\n` +
      `Folder: https://drive.google.com/drive/folders/${FOLDER_ID}`
    );
  }
  props.setProperty('lastCheck', String(now));
}

function scan_(folder, prefix, since, hits) {
  const files = folder.getFiles();
  while (files.hasNext()) {
    const f = files.next();
    const created = f.getDateCreated().getTime();
    const updated = f.getLastUpdated().getTime();
    if (created > since) hits.push({kind: 'NEW', path: prefix + f.getName(), url: f.getUrl()});
    else if (updated > since) hits.push({kind: 'UPDATED', path: prefix + f.getName(), url: f.getUrl()});
  }
  const subs = folder.getFolders();
  while (subs.hasNext()) {
    const s = subs.next();
    scan_(s, prefix + s.getName() + '/', since, hits);
  }
}
```
