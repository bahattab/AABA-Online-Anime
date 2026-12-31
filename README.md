<div align="center">

<img src="https://raw.githubusercontent.com/bahattab/Animeko-Watching-Anime/main/.github/assets/logo.png" alt="Animeko" width="128"/>

# AABA Online Anime

**Animeko + Auto-Bangumi + AniCh: find, download and watch anime.**

**English** · [العربية](README.ar.md)

</div>

This repository combines three open projects around one default app. You watch in **Animeko**. **Auto-Bangumi** can run
in the background to download and name new episodes, which Animeko then plays. **AniCh** is an optional second player.

| Project | Role here | What it does | Built with | Licence |
|---|---|---|---|---|
| **[Animeko](https://github.com/bahattab/Animeko-Watching-Anime)** ⭐ default | The app you open | Finds, follows and plays anime, with danmaku (comments that scroll over the video) | Kotlin, Compose Multiplatform | AGPL-3.0 |
| **[Auto-Bangumi](https://github.com/bahattab/Auto-Bangumi)** | Background downloader | Follows RSS feeds, sends torrents to a downloader, renames and sorts the files | Python, Vue | MIT |
| **[AniCh](https://github.com/Sle2p/AniCh)** | Optional second player | Streams anime with danmaku and super resolution | Flutter | None stated |

## Quick start

**[Download Animeko](https://github.com/bahattab/Animeko-Watching-Anime/releases/latest)** for Windows, Android phones or
Linux, and open it. That is all you need to watch: Animeko has its own video sources and downloads.

Add the companion server below only if you want new episodes downloaded automatically into your own library.

## Automatic downloads

```mermaid
flowchart LR
    RSS[RSS feeds] --> AB[Auto-Bangumi]
    AB -->|sends torrents, renames files| QB[qBittorrent]
    QB --> LIB[(Media folder)]
    LIB --> JF[Jellyfin]
    JF -->|Jellyfin data source| ANI[Animeko]
```

Animeko already supports [Jellyfin](https://jellyfin.org), and Auto-Bangumi names files the way Jellyfin expects. All three
server programs are ordinary programs on your computer. The steps below are for Windows 10 and 11; for other systems, see
Auto-Bangumi's [local deployment guide](https://github.com/bahattab/Auto-Bangumi/blob/main/docs/deploy/local.md).

### 1. Set up qBittorrent

1. Install [qBittorrent](https://www.qbittorrent.org/download).
2. In **Tools → Options → Web UI**, turn on the Web UI on port `8080` and set a username and password.

### 2. Set up Auto-Bangumi

1. Download [`AutoBangumi.exe`](https://github.com/bahattab/Auto-Bangumi/releases/download/windows-4.0.2/AutoBangumi.exe) and double-click it.
   Windows may show a warning because the file has no code-signing certificate.
2. Your browser opens <http://127.0.0.1:7892>. Complete the wizard with these downloader values:

   | Field | Value |
   |---|---|
   | Type | qBittorrent |
   | Host | `127.0.0.1:8080` |
   | Username and password | Those of qBittorrent, from step 1 |
   | Download path | A folder for your episodes, for example `C:\Anime\Bangumi` |

3. Add the RSS feeds of the series you follow.

### 3. Set up Jellyfin

1. Install [Jellyfin](https://jellyfin.org/downloads/server), open <http://localhost:8096> and create a user.
2. Add a library of type **Shows** with the download folder from step 2.

To make new episodes appear sooner, create an API key in the Jellyfin dashboard. In Auto-Bangumi, open the
**Media library refresh** plugin and enter that key with the address `http://127.0.0.1:8096`.

### 4. Connect Animeko

In Animeko, open **Settings → Data Source Management**, add **Jellyfin**, and enter:

| Field | Value |
|---|---|
| Server address | `http://localhost:8096` on the same computer, or `http://<computer's IP address>:8096` on a phone |
| Authentication | `usernamePassword` |
| Username and password | Those of Jellyfin, from step 3 |

Your downloaded episodes now appear among Animeko's sources.

### 5. Use the "Auto download" button

Animeko versions that have the **Auto download** button on a show's page can subscribe for you, without copying RSS feeds:

1. In Auto-Bangumi's settings, open **Users & Access** and create an API token with the **API** scope.
2. In Animeko, press **Auto download**, and enter the token and the address `http://localhost:7892`.
3. Pick a result and press **Download**.

To use the button on a phone, Auto-Bangumi must accept connections from your network. Close it, open Command Prompt in its
folder, and start it like this:

```bat
set "HOST=0.0.0.0" && AutoBangumi.exe
```

Then enter `http://<computer's IP address>:7892` on the phone. Do this only on a network you trust, and do not expose any
of these programs to the internet over plain HTTP.

## The projects

### Animeko (default)

An all-in-one app for finding, following and watching anime. This is a fork of [open-ani/animeko](https://github.com/open-ani/animeko).

- Complete interface in English and Arabic (right-to-left), plus Simplified and Traditional Chinese.
- Translates titles, summaries, comments and danmaku automatically.
- Adult titles are always hidden.
- Syncs watch progress with [Bangumi](https://bangumi.tv).
- Combines many video sources, including BitTorrent, Jellyfin and Emby, and picks one automatically.
- Downloads episodes for offline viewing.

[Full description](https://github.com/bahattab/Animeko-Watching-Anime#readme) ·
[Downloads](https://github.com/bahattab/Animeko-Watching-Anime/releases/latest)

### Auto-Bangumi

Downloads and organises anime from RSS feeds. This is a fork of [EstrellaXD/Auto_Bangumi](https://github.com/EstrellaXD/Auto_Bangumi).

- Supports Mikan, DMHY, Nyaa and aggregated RSS feeds.
- Collects missed episodes when you subscribe in the middle of a season.
- Filters by subtitle group and resolution to avoid duplicates.
- Renames files for Plex and Jellyfin, for example `Kakkou no Iinazuke S01E07.mp4`.
- Works with qBittorrent and aria2, and accepts plugins.
- Interface in English, Arabic and Simplified Chinese.

It runs on Windows as a single `.exe` file.

[Full description](https://github.com/bahattab/Auto-Bangumi#readme) ·
[Downloads](https://github.com/bahattab/Auto-Bangumi/releases)

### AniCh

An online anime app with danmaku and super resolution, for several platforms.

- Anime index and search, watch history and follow list.
- Danmaku with filtering and reporting.
- Playback speed control, offline downloads, episode comments and ratings.

AniCh works on its own and is not connected to the server above. Its interface is in Chinese. Its public source code is version 1.0.0,
while its releases are newer.

[Full description](https://github.com/Sle2p/AniCh#readme) ·
[Downloads](https://github.com/Sle2p/AniCh/releases/latest)

## Repository layout

| Path | Content |
|---|---|
| `apps/animeko` | Animeko source code (submodule), the default app |
| `apps/auto-bangumi` | Auto-Bangumi source code (submodule) |
| `apps/anich` | AniCh source code (submodule) |

Each project stays in its own repository; this one records which version of each to use. To get the source code of all three:

```bash
git submodule update --init --depth 1
```

## Updating

- **Animeko:** install the [latest release](https://github.com/bahattab/Animeko-Watching-Anime/releases/latest).
- **Auto-Bangumi:** close it, replace `AutoBangumi.exe` with the one from the [releases](https://github.com/bahattab/Auto-Bangumi/releases), and start it again. Your settings stay.

## Credits

- **[AniCh](https://github.com/Sle2p/AniCh)** by [Sle2p](https://github.com/Sle2p)
- **[Animeko](https://github.com/open-ani/animeko)** by OpenAni and its contributors
- **[Auto_Bangumi](https://github.com/EstrellaXD/Auto_Bangumi)** by EstrellaXD and its contributors
- [qBittorrent](https://www.qbittorrent.org) and [Jellyfin](https://jellyfin.org), used by the companion server

## Licences

The [MIT licence](LICENSE) of this repository covers only its own files.
Each project under `apps/` keeps its own licence and copyright:

- **Animeko:** [AGPL-3.0](https://github.com/bahattab/Animeko-Watching-Anime/blob/main/LICENSE.txt)
- **Auto-Bangumi:** [MIT](https://github.com/bahattab/Auto-Bangumi/blob/main/LICENSE)
- **AniCh:** its repository states no licence, so all rights stay with its author. It is included as a link to the
  original repository, not as a copy.

This repository contains no video. Download only what the law in your country allows.
