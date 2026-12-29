<p align="center">
  <img src="https://img.shields.io/badge/Fedora-45-51A2DA?style=for-the-badge&logo=fedora&logoColor=white" alt="Fedora"/>
  <img src="https://img.shields.io/badge/Niri-DMS-FF6B9D?style=for-the-badge" alt="Niri"/>
  <img src="https://img.shields.io/badge/Zsh-5.9-15C02E?style=for-the-badge&logo=gnu&logoColor=white" alt="Zsh"/>
  <img src="https://img.shields.io/badge/Sync-Script-FFB800?style=for-the-badge" alt="sync.sh"/>
</p>

<h1 align="center">~/.config</h1>

<p align="center">
  <b>My personal dotfiles</b><br>
  <sub>Fedora 45 · Niri · Dux Shell · Rosé Pine vibes</sub>
</p>

---

## Quick Start

```bash
git clone git@codeberg.org:D3B-0x0/dotfiles.git ~/dotfiles
cd ~/dotfiles
./sync.sh sync
```

## Usage

```
./sync.sh status    check what's changed
./sync.sh sync      sync, commit, push (with prompts)
./sync.sh quick     sync + auto-commit (ask before push)
```

> **How it works:** `sync.sh` copies selected configs from `~/.config` into the
> repo, shows a diff, and prompts you to commit and push. One direction only —
> system → repo.

## What's Tracked

<details>
<summary><b>Directories (32)</b></summary>

| | | | |
|---|---|---|---|
| `atuin` | `bat` | `btop` | `cava` |
| `dms/plugins/dmsThemeSync` | `dms/themes` | `environment.d` | `eza` |
| `fastfetch` | `fish` | `fontconfig` | `fuzzel` |
| `herdr-app/layouts` | `herdr-app/mods/tmux-prefix` | `herdr-app/themes` | `kde-material-you-colors` |
| `kitty` | `lazydocker` | `lazygit` | `matugen` |
| `mpv` | `niri` | `nvim` | `qt5ct` |
| `qt6ct` | `tmux` | `xdg-desktop-portal` | `yazi` |
| `yt-dlp` | `yt-x` | `zathura` | `zed` |

</details>

<details>
<summary><b>Files (16)</b></summary>

| | | | |
|---|---|---|---|
| `background` | `chrome-flags.conf` | `code-flags.conf` | `dms/clsettings.json` |
| `dms/monitors.json` | `dms/plugin_settings.json` | `dms/plugins.lock.json` | `dms/settings.json` |
| `herdr-app/keys.json` | `herdr-app/settings.json` | `kdeglobals` | `resetdocker.sh` |
| `starship.toml` | `.zshrc` | `.zsh_aliases` | `.zsh_exports` |

</details>

## Adding New Configs

1. Add the dir or file to `.config/` in this repo
2. Append its name to `DIRS_TO_SYNC` or `FILES_TO_SYNC` in `sync.sh`
3. Run `./sync.sh sync`

## Structure

```
dotfiles/
├── sync.sh                # the one script
├── installer/
│   └── packages.txt       # reference list of installed packages
├── .config/               # tracked configs
├── .gitignore
├── LICENSE
└── README.md
```

## Packages

`installer/packages.txt` is a **reference-only** list of packages installed on
this system. Not automated — just a snapshot for reproducibility.

```bash
# View
cat installer/packages.txt

# Regenerate from current system
dnf5 repoquery --userinstalled | sed 's/-[0-9].*//' | sort -u > installer/packages.txt
```

## System

| | |
|---|---|
| **OS** | Fedora 45 Workstation |
| **Kernel** | 7.3.x |
| **Shell** | Zsh 5.9 + Starship |
| **Compositor** | Niri + Dux Shell (DMS) |
| **GPU** | NVIDIA (proprietary) |
| **Disk** | Btrfs + LUKS2 + Snapshots |

## License

[MIT](LICENSE)
