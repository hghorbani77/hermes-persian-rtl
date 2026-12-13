# Hermes Persian RTL

**Complete Persian (Farsi) localization for Hermes Desktop** — UI language pack, Persian fonts with an in-settings switcher, page-aware RTL layout, and translated system notifications.

[فارسی](README.fa.md)

![Version](https://img.shields.io/badge/version-2.0.0-blue) ![License](https://img.shields.io/badge/license-MIT-green) ![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20macOS%20%7C%20Linux-lightgrey)

## Features

- **Full Persian UI pack** — registers `فارسی` in Settings → Appearance → Language and translates the desktop catalog (menus, settings, market, dialogs).
- **Selectable Persian fonts** — Vazirmatn, Shabnam, Sahel and Arad are bundled (SIL OFL) and switchable from the plugin's own settings page; IRANSans is supported when installed on your system (it is a commercial font and cannot be redistributed).
- **Page-aware direction** — the chat page keeps its LTR shell (main menu pinned left, status bar pinned right) while every other page (Settings, Market, Views, Connections…) uses the app's native RTL layout, optimized for Persian.
- **Hardcoded-string translator** — strings that bypass the language catalog (several settings descriptions, market cards, plugin pages) are translated at runtime.
- **Persian notifications** — Windows toast titles/bodies from Hermes are translated before display.
- **Persian chat paragraphs** — paragraphs that start with an English term but are mostly Persian stay right-to-left instead of flipping.
- **Persian `@` key fix** — Shift+2 types `@` instead of `٬` while a text field has focus.
- **Status-bar chip** — shows the active language at the right end of the status bar.

## Installation

### Windows (recommended)

Download the latest release ZIP, extract it, open PowerShell inside the extracted folder and run:

```powershell
.\install.ps1
```

### macOS / Linux

```bash
chmod +x install.sh
./install.sh
```

### Manual

1. Copy `desktop/plugin.js` to `<HERMES_HOME>/desktop-plugins/persian-rtl/plugin.js`
   (Windows default: `%LOCALAPPDATA%\hermes\desktop-plugins\persian-rtl\`).
2. Copy `locales/fa.yaml` to `<HERMES_HOME>/locales/fa.yaml`.
3. Set the built-in options (the installers do this for you):

   ```bash
   hermes config set display.language fa
   hermes config set desktop.font_family Vazirmatn
   ```

4. Restart Hermes Desktop and pick **فارسی** under Settings → Appearance → Language if not already active.

## Configuration

Open **Settings → Extensions → Persian RTL** inside Hermes Desktop:

![Persian RTL plugin settings](docs/screenshot-settings.png)

| Option | Description |
| --- | --- |
| UI language | Enable the Persian language pack and RTL text direction |
| Persian font | Apply the selected Persian font instead of the theme font |
| UI font | Vazirmatn / Shabnam / Sahel / Arad (bundled) or IRANSans (system-installed) |
| Font scope | Apply the font to chat text only, or to the whole app |
| Text size / Code size | Independent prose and code sizes |
| Status-bar chip | Show the language chip in the status bar |
| Persian @ key | Persian-layout Shift+2 fix |

## Fonts & licenses

| Font | License | Bundled |
| --- | --- | --- |
| Vazirmatn · Shabnam · Sahel · Arad | SIL OFL 1.1 | Yes — embedded as WOFF2 in `desktop/plugin.js` |
| IRANSans | Commercial (by the author) | No — install it on your system first |

All bundled fonts are embedded as WOFF2 inside `desktop/plugin.js`; the OFL text is in `fonts/OFL.txt`. Code in this repository is MIT-licensed (see `LICENSE`), fonts remain under their own OFL licenses.

## Uninstall

Delete `<HERMES_HOME>/desktop-plugins/persian-rtl/` and `<HERMES_HOME>/locales/fa.yaml`, then restart Hermes Desktop. Optionally reset:

```bash
hermes config set display.language en
```

## A note on the Hermes Market listing

This plugin localizes Hermes by translating rendered UI text at runtime, which the official plugin catalog's *desktop surface* rule does not allow for listed plugins (catalog entries must stay inside the plugin SDK surface). It is therefore distributed here as a standalone plugin you install directly. If Hermes later ships official hooks for locale packs and hardcoded-string localization, this project will happily move to the catalog.

## Requirements

- Hermes Desktop (current releases; Windows, macOS or Linux)
- No other dependencies

## License

MIT for the code — see [LICENSE](LICENSE). Bundled fonts are under SIL OFL 1.1 — see [fonts/OFL.txt](fonts/OFL.txt).
