# Yotube

Turns YouTube Music playlists into Yoto playlists, and keeps them in sync. Paste a
playlist link, and the songs land in your Yoto library, ready for the Yoto app or a
Make Your Own card. When the playlist changes on YouTube Music, Yoto follows.

## 1. Create a Yoto developer app (once)

Yotube talks to Yoto with your own developer app. It is free and takes a few minutes.

1. Go to <https://dashboard.yoto.dev> and sign in with your Yoto account.
2. Create an application: a **public client** (no client secret).
3. Add the allowed callback URL **`http://localhost:8080/auth/callback`**, exactly like
   that, even though Yotube runs on Home Assistant (step 4 explains why).
4. Enable the scopes **`user:content:manage`** and **`offline_access`**.
5. Copy the **Client ID**.

## 2. Configure and start

1. In this add-on's **Configuration** tab, paste the Client ID into **Yoto Client ID**,
   and click **Save**.
2. Go back to the **Info** tab, turn on **Show in sidebar** if you like, and click **Start**.

## 3. Open Yotube

Click **Open Web UI**, or open `http://<your Home Assistant IP>:8080` from any device
on your home network.

## 4. Connect to Yoto

Yoto only sends you back to `localhost` after logging in, and `localhost` is your own
computer, not Home Assistant. So the login ends on a page that does not load, and you
bring its address back to Yotube by hand. It happens once.

1. In Yotube, open **Settings** and click **Connect to Yoto**. A Yoto login tab opens.
2. Log in. You end up on a page that cannot load, at an address starting with
   `http://localhost:8080/auth/callback?code=…`. That is expected.
3. Copy that whole address from the address bar, paste it into the box in Yotube's
   Settings, and click **Finish connecting**. Do it within a few minutes: the code expires.

## 5. Make a playlist

Click **New playlist** and paste a YouTube Music playlist link (public or unlisted), or
pick songs one by one. After a few minutes it shows up in the Yoto app. To put it on a
card, link it to a blank Make Your Own card in the Yoto app: the card follows the playlist
from then on.

## Options

| Option | What it does |
|---|---|
| Yoto Client ID | **Required.** From step 1. |
| Song icons | `album_art`: each song's 16×16 icon is made from its album art. `library`: picked from Yoto's icon library. |
| Sync schedule | When playlists sync on their own (cron syntax, Home Assistant's time zone). Default: every day at noon. |
| Extra host names | Only if you open Yotube under a name that is not an IP address or a `.local` name. |
| Anthropic API key | Optional: lets Claude pick library icons. Not used for album-art icons. |
| Log level | How much detail the **Log** tab shows. |

## Good to know

- Yotube has no login of its own: keep it on your home network, never expose port 8080
  to the internet.
- If Yotube asks to reconnect (Yoto ended the session), repeat step 4.
- **"Sync failed" with download errors:** YouTube changed something. Restart the add-on:
  it updates its YouTube downloader (yt-dlp) at every start. Then sync again.
- **"Could not read playlist":** the playlist must be public or unlisted. Private
  playlists and "Liked music" cannot be read.

## Moving an existing Yotube install

1. Copy the existing `yotube.db` (stop the old Yotube first) to the Home Assistant
   **share** folder as `share/yotube-import/yotube.db`, e.g. with the Samba add-on.
2. Start the add-on. It imports the file once, only if it has no data of its own yet.
3. Delete `share/yotube-import/yotube.db` afterwards: it contains your Yoto sign-in.

## Updates

The add-on updates only when a new version is published in its repository. yt-dlp, which
downloads from YouTube, updates itself at every start.

Downloading audio from YouTube may conflict with YouTube's Terms of Service. Use Yotube for
personal, family use only, with content you are allowed to listen to.
