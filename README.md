# dunkel.nvim

 ![Dunkel banner](./resource/image/banner.png "Dunkel")

*A long walk during the dark hours, with soft reflections on the asphalt from tirelessly working traffic lights, 
occasionally interrupted by a car passing by - and you, in transit between islands of humming streetlights.*

**A neovim colorscheme**

## Installation

After installing `dunkel.nvim`, choose between one of the [four configurations](#Colorscheme).

### lazy.nvim

```lua
-- `plugin/dunkel.nvim.lua`

return {
  'dunkel.nvim',
  url = 'https://codeberg.org/fabrlyn/dunkel.nvim.git',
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

![Palette of dark colorscheme](./resource/image/palette-normal-dark.png "Palette dark")

**Example**

![Example of dark colorscheme](./resource/image/example-normal-dark.png "Example dark")

**Configuration**

```lua
vim.cmd [[ colorscheme dunkel ]]
vim.cmd [[ background=dark ]]
```

### High contrast dark

High contrast dark version of the colorscheme.

**Palette**

![Palette of high contrast dark colorscheme](./resource/image/palette-kontrast-dark.png "Palette high contrast dark")

**Example**

![Example of high contrast dark colorscheme](./resource/image/example-kontrast-dark.png "Example high contrast dark")

**Configuration**

```lua
vim.cmd [[ colorscheme dunkel-kontrast ]]
vim.cmd [[ background=dark ]]
```

### Light

Light version of the colorscheme.

**Palette**

![Palette of light colorscheme](./resource/image/palette-normal-light.png "Palette light")

**Example**

![Example of light colorscheme](./resource/image/example-normal-light.png "Example light")

**Configuration**

```lua
vim.cmd [[ colorscheme dunkel ]]
vim.cmd [[ background=light ]]
```

### High contrast light

High contrast light version of the colorscheme.

**Palette**

![Palette of high contrast light colorscheme](./resource/image/palette-kontrast-light.png "Palette high kontrast light")

**Example**

![Example of high contrast light colorscheme](./resource/image/example-kontrast-light.png "Example high contrast light")

**Configuration**

```lua
vim.cmd [[ colorscheme dunkel-kontrast ]]
vim.cmd [[ background=light ]]
```
