# Multicam Studio — download

Record with several cameras (phones or USB), switch live, and edit with AI tools — on your Mac or Windows PC.

## ⭐ Mac: easiest install (no warning)

1. Open the **Terminal** app (press ⌘ Space, type *Terminal*, press Enter).
2. Paste this line and press **Enter**:

```
curl -fsSL https://raw.githubusercontent.com/Bamuratkalilov/multicam-studio-download/main/install.sh | bash
```

It finds out which Mac you have (M chip or Intel), downloads the right Multicam Studio, puts it in **Applications** and opens it — without the *"developer cannot be verified"* warning. Run the same line again any time to update.

## ⬇ Download

Open the **[latest release](https://github.com/Bamuratkalilov/multicam-studio-download/releases/latest)** and download:

- **Mac with M chip (M1, M2, M3, M4):** `Multicam-Studio-…-mac-arm64.dmg`
- **Mac with Intel chip:** `Multicam-Studio-…-mac-x64.dmg`

  Not sure? Click the Apple menu → **About This Mac** and look at *Chip* (Apple M…) or *Processor* (Intel).
- **Windows 10/11:** `Multicam-Studio-…-win-x64-setup.exe`

## Install on Mac

1. Open the downloaded `.dmg` file.
2. Drag **Multicam Studio** into **Applications**.
3. Open the app. macOS will say *"cannot be opened because the developer cannot be verified"*. This is normal for free apps that are not registered with Apple. Click **Cancel** (never "Move to Bin"), then do **one** of these:

   **Option A — System Settings (easiest)**
   Open **System Settings → Privacy & Security**, scroll down, click **Open Anyway** next to Multicam Studio, then **Open**.

   **Option B — Terminal (always works)**
   Open the **Terminal** app, paste this line and press Enter:
   ```
   xattr -dr com.apple.quarantine "/Applications/Multicam Studio.app"
   ```
   Then open Multicam Studio normally.

You only need to do this once (and again after installing a new version).

## Install on Windows

1. Run the downloaded `…-win-x64-setup.exe`.
2. Windows may show *"Windows protected your PC"*. This is normal for free apps without a paid certificate. Click **More info → Run anyway**.
3. Follow the installer. A **Multicam Studio** shortcut is added to the Desktop and Start menu.
4. The first time you open it, Windows Firewall may ask about network access. Click **Allow** — phones need it to connect as cameras.

## AI features

Some AI features (voice clone, avatar, smart B-roll) use outside services. You connect **your own** accounts and API keys inside the app; any cost is paid directly to that service.

Multicam Studio is free for now.
