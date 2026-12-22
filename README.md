# linux-kiosk-broadcast

Low-cost digital signage on Linux Mint Xfce, reusing thin clients. Each kiosk downloads videos, images and PDFs from a central folder and plays them full screen in a loop.

Full step-by-step guide, with screenshots: [Multimedia kiosk broadcast with Linux](https://brunohenrique.collovini.com.br/kiosk.html)

## Files

| File | What it does |
|---|---|
| `sync_broadcast.sh` | Downloads the files with rclone, from Google Drive or any other rclone backend |
| `loop_slideshow.sh` | Plays every video, image and PDF in order, in a loop |
| `loop_slideshow.desktop` | Starts the slideshow when the computer logs in |

## Install

The examples use a user called `kiosk` with automatic login, and an rclone remote called `gdrive` (create it with `rclone config`).

```bash
sudo apt install rclone mpv feh evince xdotool unclutter

mkdir -p ~/BROADCAST ~/.config/autostart
cp sync_broadcast.sh loop_slideshow.sh ~/
cp loop_slideshow.desktop ~/.config/autostart/
chmod +x ~/sync_broadcast.sh ~/loop_slideshow.sh
```

Edit `SITE` in `sync_broadcast.sh` to match your site folder, then run `crontab -e` and add this line to download once a day, at 5 am:

```
0 5 * * * /home/kiosk/sync_broadcast.sh
```

Run `~/sync_broadcast.sh` once to download the first files, then reboot.

## Folders in the central repository

```
BROADCAST/
├── MKT/       marketing
├── SHORTS/    short videos
├── HR/        human resources
├── TD/        training and development
└── SITES/
    └── GB/    files for one site only
```

Everything is copied into one folder and played in file name order, so start each name with a number: `0-MKT-welcome.mp4`, `1-HR-notice.png`.

## Good to know

- `rclone copy` only adds files. Delete a file from the central folder and it keeps playing until you also delete it from `~/BROADCAST` on the kiosk.
- If your user is not called `kiosk`, change the path in `loop_slideshow.desktop` and in the cron line.

---

By Mr. Buick Sk, [Bruno Henrique Collovini](https://brunohenrique.collovini.com.br)
