# Home Assistant add-ons

## Yotube

Turn YouTube Music playlists into [Yoto](https://yotoplay.com) playlists, and keep them in
sync. Each song gets a little pixel icon made from its album art, shown on the Yoto player.

### Install

1. In Home Assistant, go to **Settings → Add-ons → Add-on Store**.
2. Open the **⋮** menu (top right) → **Repositories**, paste this repository's address and
   click **Add**:

   ```
   https://github.com/efficiencynerd/home-assistant-addons
   ```

3. Close the dialog, find **Yotube** in the store (refresh the page if needed) and click
   **Install**.
4. Follow the add-on's **Documentation** tab: create a free Yoto developer app, paste its
   Client ID in the **Configuration** tab, start the add-on, and connect it to Yoto.

Works on Intel/AMD machines and on ARM ones (Raspberry Pi, Home Assistant Green).

### What you need

- A Yoto account, and a few minutes to create a developer app at
  <https://dashboard.yoto.dev> (the Documentation tab walks you through it).
- YouTube Music playlists that are public or unlisted.

### About

Yotube is a personal project by [kinsoi](https://github.com/kinsoi/yotube), MIT licensed.
This add-on uses [a fork](https://github.com/efficiencynerd/yotube) that adds album-art icons
and a login that works when Yotube runs on Home Assistant. Not affiliated with Yoto or
YouTube. Downloading audio from YouTube may conflict with YouTube's Terms of Service: use it
for personal, family use only.
