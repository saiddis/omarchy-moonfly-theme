# Moonfly for Omarchy

The [moonfly](https://github.com/bluz71/vim-moonfly-colors) palette by
bluz71 for the whole [Omarchy](https://omarchy.org) desktop. It's flat and
quiet like moonfly in Neovim: a near-black canvas, neutral greys, moonfly
blue as the one accent for focus and selection, and moonfly's own colours
for states.

![Moonfly: Neovim and a terminal over the theme's wallpaper](preview.png)

## Install

```sh
omarchy theme install https://github.com/saiddis/omarchy-moonfly-theme
```

Or open the Omarchy menu, go to Install > Style > Theme, and paste the URL.

## What's in it

- `colors.toml`: stock moonfly colours (from vim-moonfly-colors and its
  terminal extras), which Omarchy turns into the terminal, Hyprland, Neovim,
  btop, Chromium and other configs.
- `shell.toml`: the bar, menus, popups, notifications and lock screen with
  opaque surfaces, hairline borders and an accent selection, instead of the
  shell Omarchy would generate.
- `t3code.json`: colours for T3 Code.
- `backgrounds/`: the wallpaper.
- `unlock.png`: an unlock screen, under Style > Unlock.

### Icons

The icons stay Omarchy's Yaru. The author uses WhiteSur-dark. To use it too,
install `whitesur-icon-theme` from the AUR, then run:

```sh
echo WhiteSur-dark > ~/.config/omarchy/themes/moonfly/icons.theme
omarchy theme set moonfly
```

## Credits

- Colours: [vim-moonfly-colors](https://github.com/bluz71/vim-moonfly-colors)
  by bluz71 and the vim-moonfly-colors authors, MIT licensed. If you like
  the palette, star that repo.
- Wallpaper: `flower_tokyo.png` from
  [D3Ext/aesthetic-wallpapers](https://github.com/D3Ext/aesthetic-wallpapers).
  That collection doesn't name the original artist. If you made it, please
  open an issue so you can be credited, or have it replaced.

## License

MIT, see [LICENSE](LICENSE). It includes moonfly's licence for the palette.
