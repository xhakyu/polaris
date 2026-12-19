# Polaris for macOS

![Polaris: your Mac's vitals, sound and focus, one click from the menu bar](https://github.com/xhakyu/polaris/releases/latest/download/hero.png)

Polaris lives in your menu bar: system stats, fans, sound and cleanup in the **stat panel**, and your agenda, Lock In
timer, notes and clipboard history in the **island panel** that drops out of the notch (or, on Macs without one, from the menu bar).

> **Warning: macOS will block Polaris until you allow it.** Polaris is signed with its own certificate, not an Apple
> Developer ID, and Apple hasn't notarized it, so macOS doesn't recognize its developer. If you download the `.dmg` from
> [Releases](https://github.com/xhakyu/polaris/releases) in your browser, macOS will say Polaris can't be opened. Dismiss
> that message, then open **System Settings › Privacy & Security**, scroll to the **Security** section, click
> **Open Anyway** next to Polaris, and confirm with your password. You only need to do this the first time you install.
> The Terminal installer below doesn't trigger this.

![A short tour of Polaris: the island panel, the stat panel and Clean](https://github.com/xhakyu/polaris/releases/latest/download/demo.gif)

Watch it in full quality: [Polaris-demo.mp4](https://github.com/xhakyu/polaris/releases/latest/download/Polaris-demo.mp4).

![The stat panel: live system stats, per-app sound and fan curves](https://github.com/xhakyu/polaris/releases/latest/download/stat-panel.png)

![The island panel: agenda, tasks and a Lock In timer from the notch](https://github.com/xhakyu/polaris/releases/latest/download/island-panel.png)

![Clean: find caches, logs and leftovers, then watch the Polaris star sweep them away](https://github.com/xhakyu/polaris/releases/latest/download/clean.png)

![Sticky notes: checklists, stacks and pins, synced with Apple Notes](https://github.com/xhakyu/polaris/releases/latest/download/notes.png)

![Clipboard: everything you copy, from text and links to images and files, a click away](https://github.com/xhakyu/polaris/releases/latest/download/clipboard.png)

![The glance: your next event, task or Lock In timer, right in the menu bar](https://github.com/xhakyu/polaris/releases/latest/download/glance.png)

![A 7-day free trial, then buy once and keep it](https://github.com/xhakyu/polaris/releases/latest/download/welcome.png)

Polaris keeps itself up to date: when a new version is out, Update installs it and restarts Polaris. And when you
delete an app, Polaris finds the files it left behind and opens Clean with them ready to delete.

This repository holds only the downloads and the installer. Polaris's source is not public.

## Install

In Terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/xhakyu/polaris/main/install.sh | bash
```

The installer downloads the latest Polaris, checks it against its published checksum, puts it in Applications and
opens it. Or download the `.dmg` from [Releases](https://github.com/xhakyu/polaris/releases) and drag
Polaris into Applications, then allow it as described in the warning above.

**Needs:** a Mac with Apple silicon and macOS 14 or later.

**Macs without a notch:** the island panel still works, it just has no notch to come out of. It drops down from the
top center of the screen when you click the glance notice in the menu bar or the island button at the top of the stat
panel. Polaris notices there's no notch and turns off opening it by resting the pointer at the top of the screen.

## Permissions

Polaris asks for these in the welcome tour or when you first use the feature that needs them. You can skip any of
them: Polaris works without them, and a feature you don't allow just stays off. You can see them all in
Polaris › Settings › Permissions, and change them any time in System Settings › Privacy & Security.

| Permission | What it's for | What Polaris does with it |
|---|---|---|
| **Calendars** | Agenda, the glance notice and widgets | Shows your events, and deletes one only when you ask. Events stay in Calendar; Polaris keeps no copy. |
| **Reminders** | Tasks, the glance notice and widgets | Shows your reminders, and adds, completes or deletes one only when you ask. |
| **Automation › Notes** and the **Polaris Notes Markdown** shortcut | Syncing sticky notes to Apple Notes (optional) | Creates and edits the notes you sync, in a Polaris folder. Your other notes are left alone. The shortcut can be read in Shortcuts. |
| **System Audio Recording** | Per-app volume and speakers in the Sound tab | Changes each app's volume and output. Nothing is recorded or saved; this is just what macOS calls the permission. |
| **Administrator password** for the fan helper | Setting fan speeds | Installs a small helper once. It drives the fans only while Polaris runs; otherwise they're back to macOS. Uninstalling Polaris removes it. |
| **Full Disk Access** | Clean, for the Trash and removed apps' leftovers | Lets Clean look in folders macOS otherwise hides, and delete only what you pick. Without it, Clean still finds caches and logs. |
| **Administrator password** for Free up memory | Free up memory in the System tab | macOS asks each time it runs. Polaris never sees or stores the password. |
| **Notifications** | Updates | Tells you when a new version is ready. |

**Clipboard** needs no permission. It keeps what you copy on this Mac only, in Polaris's own folder, and deletes it
after the time you pick in Settings › Island › Clipboard (24 hours unless you change it). Passwords and other items
that password managers mark as private are never saved. Clear empties it at any time.

**Network:** Polaris checks GitHub for new versions. It talks to its license server when you start the trial or
enter or deactivate a key, and once a day after that, sending only your key and an anonymous ID for this Mac (a hash,
not its serial number). The speed test pings apple.com (or 1.1.1.1 and 8.8.8.8) and runs Apple's own `networkQuality`.
Polaris has no accounts, ads or analytics, and doesn't send your events, reminders, notes, clipboard or files anywhere.

## Free trial and license

The stat panel's System and Sound tabs are always free. Start the 7-day free trial in the app whenever you're ready
(once per Mac), and a license key unlocks everything for good.

**[Buy Polaris: $19.99, once](https://polaris-license.polaris-app.workers.dev/buy)**, or click Buy Polaris in the
app. Checkout is by Stripe; your license key shows on the page after paying. Enter it in Polaris › Settings ›
License.

A key works on one Mac at a time: to move it, deactivate it in Settings › License on the old Mac first. Keep your
key safe: a lost key, or a key left on a lost Mac, can't be recovered or freed, and purchases aren't refunded.

## Uninstall

Quit Polaris, then move it from Applications to the Trash. Its settings, notes and clipboard history
are in `~/Library/Application Support/Polaris` and `~/Library/Preferences/com.polaris.Polaris.plist`.
