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

Animeko already supports [Jellyfin](https://jellyfin.org), and Auto-Bangumi names files the way Jellyfin expects.
`compose.yaml` runs the three server programs together, so neither app needs changes.

### 1. Start the server

You need Git and [Docker](https://docs.docker.com/get-docker/) with Docker Compose.

```bash
git clone https://github.com/bahattab/AABA-Online-Anime.git
```

```bash
cd AABA-Online-Anime
```

```bash
git submodule update --init --depth 1 apps/auto-bangumi
```

```bash
docker compose up -d --build
```

Episodes go to `data/media`. To change the folder, the time zone or the file owner, copy `.env.example` to `.env` and edit it
before you start the server.

### 2. Set up qBittorrent

1. Show its temporary password:

   ```bash
   docker compose logs qbittorrent
   ```

2. Open <http://localhost:8080>, sign in as `admin`, and set your own password in the Web UI options.

### 3. Set up Auto-Bangumi

Open <http://localhost:7892> and complete the wizard with these downloader values:

| Field | Value |
|---|---|
| Type | qBittorrent |
| Host | `qbittorrent:8080` |
| Username and password | Those of qBittorrent, from step 2 |
| Download path | `/downloads/Bangumi` |

Then add the RSS feeds of the series you follow.

### 4. Set up Jellyfin

1. Open <http://localhost:8096> and create a user.
2. Add a library of type **Shows** with the folder `/media/Bangumi`. The folder appears after the first download.

To make new episodes appear sooner, create an API key in the Jellyfin dashboard. In Auto-Bangumi, open the
**Media library refresh** plugin and enter that key with the address `http://jellyfin:8096`.

### 5. Connect Animeko

In Animeko, open **Settings → Data Source Management**, add **Jellyfin**, and enter:

| Field | Value |
|---|---|
| Server address | `http://localhost:8096` on the same computer, or `http://<computer's IP address>:8096` on a phone |
| Authentication | `usernamePassword` |
| Username and password | Those of Jellyfin, from step 4 |

Your downloaded episodes now appear among Animeko's sources.

> **Network access:** the Auto-Bangumi and qBittorrent pages open only on the computer that runs them. Jellyfin is open to your
> local network so that phones can reach it. Do not expose it to the internet over plain HTTP.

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

It also runs on Windows without Docker, as a single `.exe` file.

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
| `compose.yaml` | The companion server |
| `docker/auto-bangumi.Dockerfile` | Builds the Auto-Bangumi fork, with its Arabic interface |

Each project stays in its own repository; this one records which version of each to use. To get the source code of all three:

```bash
git submodule update --init --depth 1
```

## Updating

Get the latest version of this repository:

```bash
git pull
```

Get the matching Auto-Bangumi version:

```bash
git submodule update --init --depth 1 apps/auto-bangumi
```

Rebuild and restart the server:

```bash
docker compose up -d --build
```

Do not use the update button inside Auto-Bangumi: it installs the original project's version, without this fork's changes.

## Licences

The [MIT licence](LICENSE) of this repository covers only its own files: the server setup and the documentation.
Each project under `apps/` keeps its own licence and copyright:

- **Animeko:** [AGPL-3.0](https://github.com/bahattab/Animeko-Watching-Anime/blob/main/LICENSE.txt)
- **Auto-Bangumi:** [MIT](https://github.com/bahattab/Auto-Bangumi/blob/main/LICENSE)
- **AniCh:** its repository states no licence, so all rights stay with its author. This repository only links to it.

This repository contains no video. Download only what the law in your country allows.
