# Yotube

Turns YouTube Music playlists into Yoto playlists and keeps them in sync.
Open it from the **Open Web UI** button, or at `http://homeassistant.local:8080`.

## Options

| Option | What it does |
|---|---|
| `yoto_client_id` | **Required.** Client ID of your app on <https://dashboard.yoto.dev>. |
| `public_url` | The address you open Yotube with. `PUBLIC_URL/auth/callback` must be an allowed callback URL of your Yoto app. |
| `icon_source` | `album_art`: each song's icon is made from its album art. `library`: picked from Yoto's icon library. |
| `sync_cron` | When playlists sync automatically (cron syntax, Home Assistant's time zone). Default: every day at 12:00. |
| `allowed_hosts` | Extra host names allowed to open Yotube, comma-separated. `.local` names and IP addresses always work. |
| `anthropic_api_key` | Optional: lets Claude pick library icons. Not needed for album-art icons. |
| `log_level` | Log detail. |

If you change the port under **Network**, change `public_url` to match.

## Moving an existing Yotube install

1. Copy the existing `yotube.db` (stop the old Yotube first, or use a SQLite backup) to
   the Home Assistant **share** folder as `share/yotube-import/yotube.db`
   (e.g. through the Samba add-on).
2. Start the add-on. It imports the file once, only if it has no data of its own yet.
3. Stop the old install so two copies do not sync the same playlists, then delete
   `share/yotube-import/yotube.db` (it contains your Yoto sign-in).

## Updates

The add-on only updates when a new version is published in this repository; each
version wraps the Yotube release with the same number (`ghcr.io/efficiencynerd/yotube`).
yt-dlp, which downloads from YouTube, still updates itself at every start.
