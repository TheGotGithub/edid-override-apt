# EDID Override Tool apt repo

Signed apt repository for **edid-override-tool**: fixes the wrong EDID of the CL07 / CL10 HDMI touch
screens (ED-MONITOR-101C) on Raspberry Pi and sets the on-screen keyboard size.

Web page: https://thegotgithub.github.io/edid-override-apt/

## Install

> **Raspberry Pi OS bookworm (Debian 12) only.** Check with `grep VERSION_CODENAME /etc/os-release`.
> On **trixie** (Debian 13) you do not need this tool: squeekboard 1.42+ keeps the keyboard at least
> 1/3 of the screen height. To make it bigger there, use
> `gsettings set sm.puri.Squeekboard scale-in-horizontal-screen-orientation 1.2`.
> Do not install this package on trixie (not tested).

Before you start: connect the screen (HDMI), the touch cable (USB-C) and the screen's DC power,
and make sure the Pi is online.

### Option 1: one command

```
curl -fsSL https://thegotgithub.github.io/edid-override-apt/install.sh | sudo EDID_SCREEN=10.1 EDID_KEYBOARD=L bash
sudo reboot
```

### Option 2: apt

1. Add the repo (once per Pi):

   ```
   curl -fsSL https://thegotgithub.github.io/edid-override-apt/KEY.gpg | sudo tee /usr/share/keyrings/edid-override.gpg >/dev/null
   echo "deb [signed-by=/usr/share/keyrings/edid-override.gpg] https://thegotgithub.github.io/edid-override-apt ./" | sudo tee /etc/apt/sources.list.d/edid-override.list
   sudo apt update
   ```

2. Install:

   ```
   sudo EDID_SCREEN=10.1 EDID_KEYBOARD=L apt install edid-override-tool
   sudo reboot
   ```

| Setting | Values |
|---------|--------|
| `EDID_SCREEN` | `10.1` or `7`. Leave out to set the screen later from the desktop icon |
| `EDID_KEYBOARD` | `real`, `M` (180 mm), `L` (160 mm, default), `XL` (130 mm) |
| `EDID_SETUP=0` | skip the Wayland / squeekboard / Chrome layout setup |

The package also switches the desktop to Wayland (labwc), starts squeekboard with the touch screen,
turns the on-screen keyboard on, adds wide keyboard layouts for URL / email fields and puts the
**EDID Override** icon on the desktop.

### Check

```
edid-override-tool --status
```

Expected: `Override: ON  CL10-HDMI  160 x 90 mm  audio yes`

- If it says `Warning: ... kanshi ... forces 1024x768`, set 1024x600 in **Control Centre → Display**.
- If it says `Screen's EDID: not readable over HDMI`, the HDMI cable has no working DDC lines. The tool
  uses the built-in CL07 factory EDID instead, but try another cable.
- On the screen: open the **EDID Override** icon → **Test keyboard**, tap a URL field in Chrome, check touch.

### Change the keyboard size

Desktop icon **EDID Override** → choose a size → **Preview** → **Apply (save)**. No reboot needed.
Or: `edid-override-tool --apply 10.1 --keyboard XL`

### Update / remove

```
sudo apt update && sudo apt upgrade
sudo apt remove edid-override-tool
sudo reboot
```

Removing turns the override off first.

Signing key fingerprint: `6EB3 2863 DA98 851A 666C 0A18 9E1E 04D6 EFC2 FA46`
