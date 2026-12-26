<div align="center">

<img src="assets/icon.svg" width="140" alt="">

# bufferinator.nvim

Nuke, blast or yeet your buffers with style.

[![CI](https://github.com/mthnglac/bufferinator.nvim/actions/workflows/ci.yml/badge.svg)](https://github.com/mthnglac/bufferinator.nvim/actions/workflows/ci.yml) [![Neovim 0.11+](https://img.shields.io/badge/Neovim-0.11%2B-57A143?logo=neovim&logoColor=white)](https://neovim.io) [![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

</div>

Forty open files, and you need one of them. Press `<C-q>`, press a number, done.

![A floating menu over the code with five numbered actions, from closing hidden buffers to closing all](assets/menu.png)

## Features

- **One key, one number.** The menu shows what each number does, so there is nothing to remember.
- **Keep what you see.** Close the buffers no window shows and leave your layout alone.
- **Never loses work.** Buffers with unsaved changes stay open, and a message names them.
- **Start over.** Close everything except the current buffer, or everything.
- **Your key, or none.** Change it, or turn it off and use `:BufferinatorMenu`.
- No dependencies.

## Installation

Needs Neovim 0.11 or later. With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
	"mthnglac/bufferinator.nvim",
	opts = {},
}
```

## The menu

| Key | |
|---|---|
| `1` | cancel |
| `2` | close hidden buffers: those no window shows, in any tab |
| `3` | close the current buffer |
| `4` | close all buffers except the current one |
| `5` | close all buffers |
| `q` / `<Esc>` / `<C-c>` | cancel |

`:BufferinatorMenu` opens it as well.

## Options

The defaults:

```lua
require("bufferinator").setup({
	keymap = "<C-q>", -- opens the menu, in normal mode
	disable_keymaps = false, -- true: set no key, only the command
})
```

`:help bufferinator` has all of this inside Neovim.

## Tests

```sh
nvim --headless --cmd "set rtp+=." -c "PlenaryBustedDirectory tests/"
```

They need [plenary.nvim](https://github.com/nvim-lua/plenary.nvim); the plugin itself has no dependencies.
