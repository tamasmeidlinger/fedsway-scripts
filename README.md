# Needed

- Lazygit
- Vscode
- Neovim better config

# Done

- Installed neovim, git
- Setup keyd
- Dotfiles
- Background
- Neovim
- nwg-look
- ohmyzsh
- p10k
- sddm-theme
- waybar
- foot
- dunst
- rofi
- wofi
- sway

# Tested

- [x] 00-essentials
- [ ] 01-dotfiles
- [x] 02-keyd
- [x] 03-background
- [x] 04-neovim
- [x] 05-nwg-look
- [ ] 06-ohmyp10k-1
- [x] 07-ohmyp10k-2
- [ ] 08-sddm-theme

# Problems

- 01-dotfiles cp command syntax error FIXED - NOT tested in one go
- 06-ohmyp10k-1 sets up ohmyzsh which sources the shell so it interrupts the rest.
- 08-sddm-theme cp command syntax error FIXED - NOT tested in one go

# Additional info

## Time/timezone not correct

### Check current settings

```bash
timedatectl
```

### Set timezone

```bash
# Set Danish timezone
sudo timedatectl set-timezone Europe/Copenhagen

# Configure hardware clock to use UTC
sudo timedatectl set-local-rtc 0

# Ensure NTP synchronization is enabled
sudo timedatectl set-ntp true
```

### UTC

**UTC (Coordinated Universal Time)** is the world's standard time reference.

### RTC

RTC stands for **Real-Time Clock**.

It's a small hardware clock on your motherboard that keeps track of time even when your computer is turned off.

It has its own battery (usually a CMOS battery).

```bash
sudo timedatectl set-local-rtc 0
```

The `0` means: Use UTC instead of local time for the hardware clock (RTC).

| Setting | Meaning                    |
| ------- | -------------------------- |
| 0       | RTC uses UTC (recommended) |
| 1       | RTC uses local time        |

## WiFi not working on 5Ghz

### Check network status

```bash
nmcli general status
nmcli device status
nmcli connection show
```

### Connect to WiFi

#### Enable / Disable Wi-Fi

```bash
nmcli radio wifi on
nmcli radio wifi off
```

#### List available wifi networks

```bash
nmcli device wifi list
```

#### Connect to a network

```bash
nmcli device wifi connect "SSID" password "PASSWORD"
```

#### Avoid 5Ghz band on wifi connection

```bash
nmcli connection modify "<CONNECTION_NAME>" 802-11-wireless.band bg
```

To reset:

```bash
nmcli connection modify "<CONNECTION_NAME>" 802-11-wireless.band ""
```

### Bring connection up/down

```bash
nmcli connection up "MyWifi"
nmcli connection down "MyWifi"
```

## Multimedia

https://rpmfusion.org/Configuration

https://rpmfusion.org/Howto/Multimedia
