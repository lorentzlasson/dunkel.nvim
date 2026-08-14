# dunkel.nvim

 ![Dunkel banner](https://pub-323cc1b77c9d475483e613c7ebb11683.r2.dev/banner.png "Dunkel")

*A long walk during the dark hours, with soft reflections on the asphalt from tirelessly working traffic lights, 
occasionally interrupted by a car passing by - and you, in transit between islands of humming streetlights.*

**A neovim colorscheme**

## Fork

This is a fork of [fabrlyn/dunkel.nvim](https://codeberg.org/fabrlyn/dunkel.nvim) that adds:

- a `purple` accent color in all four palettes, used for ANSI magenta in terminal exports
- a `ghostty` export target: `:Dunkel colorscheme dark-kontrast ghostty`

## Installation

After installing `dunkel.nvim`, choose between one of the [four configurations](#colorscheme).

### lazy.nvim

```lua
-- `plugin/dunkel.nvim.lua`

return {
  'dunkel.nvim',
  url = 'https://codeberg.org/fabrlyn/dunkel.nvim.git',
  opts = {
    -- Enable colorscheme configuration for plugins:
    --   `true` = enabled
    --   `false` or missing key = disabled
    plugins = {
      fzf_lua = true, -- make sure to enable colors in the plugin as well, `opts.fzf_colors = { true }`.
      nvim_tree = true,
      vim_gitgutter = true,
    }
  }
}
```

## Colorscheme

Switch between the four variants with `colorscheme` and `background`.

```vim
:set background=dark
```

```vim
:set background=light
```

```vim
:colorscheme dunkel
```

```vim
:colorscheme dunkel-kontrast
```

### Dark

Dark version of the colorscheme.

**Palette**

![Palette of dark colorscheme](https://pub-323cc1b77c9d475483e613c7ebb11683.r2.dev/palette-normal-dark.png "Palette dark")

**Example**

![Example of dark colorscheme](https://pub-323cc1b77c9d475483e613c7ebb11683.r2.dev/example-normal-dark.png "Example dark")

**Configuration**

```lua
vim.cmd [[ colorscheme dunkel ]]
vim.cmd [[ background=dark ]]
```

### High contrast dark

High contrast dark version of the colorscheme.

**Palette**

![Palette of high contrast dark colorscheme](https://pub-323cc1b77c9d475483e613c7ebb11683.r2.dev/palette-kontrast-dark.png "Palette high contrast dark")

**Example**

![Example of high contrast dark colorscheme](https://pub-323cc1b77c9d475483e613c7ebb11683.r2.dev/example-kontrast-dark.png "Example high contrast dark")

**Configuration**

```lua
vim.cmd [[ colorscheme dunkel-kontrast ]]
vim.cmd [[ background=dark ]]
```

### Light

Light version of the colorscheme.

**Palette**

![Palette of light colorscheme](https://pub-323cc1b77c9d475483e613c7ebb11683.r2.dev/palette-normal-light.png "Palette light")

**Example**

![Example of light colorscheme](https://pub-323cc1b77c9d475483e613c7ebb11683.r2.dev/example-normal-light.png "Example light")

**Configuration**

```lua
vim.cmd [[ colorscheme dunkel ]]
vim.cmd [[ background=light ]]
```

### High contrast light

High contrast light version of the colorscheme.

**Palette**

![Palette of high contrast light colorscheme](https://pub-323cc1b77c9d475483e613c7ebb11683.r2.dev/palette-kontrast-light.png "Palette high kontrast light")

**Example**

![Example of high contrast light colorscheme](https://pub-323cc1b77c9d475483e613c7ebb11683.r2.dev/example-kontrast-light.png "Example high contrast light")

**Configuration**

```lua
vim.cmd [[ colorscheme dunkel-kontrast ]]
vim.cmd [[ background=light ]]
```
