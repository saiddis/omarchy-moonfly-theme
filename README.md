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
  terminal extras), except `brown`, which moonfly doesn't have. Omarchy turns
  them into the terminal, Hyprland, Neovim, btop, Chromium and other configs.
- `shell.toml`: the bar, menus, popups, notifications and lock screen with
  opaque surfaces, hairline borders and an accent selection, instead of the
  shell Omarchy would generate.
- `t3code.json`: colours for T3 Code.
- `backgrounds/`: the wallpaper.
- `unlock.png`: an unlock screen, under Style > Unlock.

### Neovim (optional)

Omarchy colours Neovim with its Aether colorscheme (the screenshot above). It
uses this theme's colours but assigns them to syntax differently from
moonfly: strings are green instead of khaki, for example.

For the original moonfly colorscheme on Omarchy's default Neovim setup
(LazyVim), save this as `~/.config/nvim/lua/plugins/zz-moonfly.lua` and
restart Neovim:

```lua
local function is_moonfly()
  local path = vim.fn.expand("~/.local/state/omarchy/current/theme.name")
  return vim.fn.filereadable(path) == 1 and vim.fn.readfile(path)[1] == "moonfly"
end

return {
  {
    "bluz71/vim-moonfly-colors",
    name = "moonfly",
    lazy = true,
    init = function()
      -- A live theme change loads Aether: put moonfly back afterwards
      vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("omarchy_moonfly", { clear = true }),
        callback = function()
          vim.defer_fn(function()
            if vim.g.colors_name == "aether" and is_moonfly() then
              vim.cmd.colorscheme("moonfly")
              vim.cmd("runtime! plugin/after/transparency.lua")
            end
          end, 50)
        end,
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = function(_, opts)
      if is_moonfly() then
        opts.colorscheme = "moonfly"
      end
    end,
  },
}
```

Keep the `zz-` so it loads after Omarchy's own theme settings. It only
applies while the current theme is `moonfly`, the name this one gets from
`omarchy theme install`. Omarchy's transparency still applies.

If you switch to Moonfly with Neovim open, Aether may show briefly first.
After a live switch, some tab bar and plugin colours can stay off until you
restart Neovim, with or without this file.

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
