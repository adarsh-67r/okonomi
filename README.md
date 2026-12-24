<div align="center">

<img src="assets/logo.svg" alt="" width="96">&nbsp;&nbsp;&nbsp;&nbsp;<img src="assets/wordmark.svg" alt="okonomi" width="280">

Omarchy, the way I like it.

</div>

> *Omakase* (お任せ): the chef decides.<br>
> *Okonomi* (お好み): you pick what you like.

[Omarchy](https://omarchy.org) is named after the first. This is the second: my own picks on top of it, kept here so I can get my desktop back on any machine.

<table>
<tr>
<td colspan="2"><a href="assets/screenshots/terminals.webp"><img src="assets/screenshots/terminals.webp" alt="fastfetch, Neovim and lazygit in glassy terminals"></a></td>
</tr>
<tr>
<td width="50%"><a href="assets/screenshots/desktop.webp"><img src="assets/screenshots/desktop.webp" alt="The Solitude wallpaper with the bar and dock"></a></td>
<td width="50%"><a href="assets/screenshots/cliamp.webp"><img src="assets/screenshots/cliamp.webp" alt="fastfetch next to the cliamp music player"></a></td>
</tr>
<tr>
<td width="50%"><a href="assets/screenshots/neovim.webp"><img src="assets/screenshots/neovim.webp" alt="Neovim with the file tree open"></a></td>
<td width="50%"><a href="assets/screenshots/lazyvim.webp"><img src="assets/screenshots/lazyvim.webp" alt="The LazyVim start screen"></a></td>
</tr>
</table>

## 献立 · The order

<p align="center">
<img src="assets/receipt.svg" width="480" alt="A receipt. My order: Brave Origin instead of Chrome, Neovim instead of Plain, the Solitude theme, Papercraft icons, an Arch logo, glassy windows and bar, a shorter date and time, 14 px text, and fastfetch when a terminal opens. On the side: VS Code, OpenCode, Antigravity CLI, pnpm, Spotify, VLC, Discord, OnlyOffice, Microsoft fonts, Free Download Manager and Cloudflare WARP. Hold the LibreOffice, printing and Chrome.">
</p>

The full lists are in [packages.txt](packages.txt) and [remove.txt](remove.txt). Browsers, documents and video are only lightly see-through, set in [hyprland.lua](home/.config/hypr/hyprland.lua). Keybindings and the rest of Hyprland stay stock.

## 注文 · Install

On a fresh Omarchy install:

```sh
git clone https://github.com/adarsh-67r/okonomi.git ~/okonomi
~/okonomi/install.sh
```

It adds [Chaotic-AUR](https://aur.chaotic.cx) for the apps Arch doesn't package, asks before removing any apps, and backs up the files it replaces to `~/.local/state/okonomi/`. VS Code extensions come back through Settings Sync.

## 台所 · What's inside

```
okonomi
├── install.sh      packages, files, settings
├── packages.txt    what gets added
├── remove.txt      what can go
├── test.sh         checks the restore
├── assets/         artwork and screenshots
└── home/           my files, laid out like ~
```

Theme, font, text size and default apps are set in `settings()` in [install.sh](install.sh).

## おかわり · Save changes

After changing something on this machine:

```sh
./install.sh save   # copy my files into home/
./test.sh           # restore them to a temporary home and check
```

<br>

<div align="center">
<sub>Built on Omarchy 4.0.0.alpha &nbsp;·&nbsp; <a href="LICENSE">MIT</a></sub>
</div>
