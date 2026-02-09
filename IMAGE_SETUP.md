# Image Viewing Setup for Neovim

## What was installed:
1. `~/bin/imgcat` - iTerm2's image viewer utility
2. ImageMagick - Image processing library (via Homebrew)
3. `~/.config/nvim/lua/plugins/image.lua` - Neovim plugin config

## How to use:

### In terminal (most reliable):
```bash
~/bin/imgcat path/to/image.png
```

### In Neovim (experimental with SSH + tmux):
- Open a markdown file with image links
- Images should render automatically (if protocol works through tmux)

## Testing:
```bash
# Test imgcat in terminal
~/bin/imgcat /path/to/any/image.png

# Test in Neovim
nvim test.md
# Add: ![test](path/to/image.png)
```

## To remove everything:
```bash
# Remove plugin
rm ~/.config/nvim/lua/plugins/image.lua
# Then in Neovim: :Lazy clean

# Remove imgcat
rm ~/bin/imgcat

# Remove ImageMagick (optional)
brew uninstall imagemagick

# Remove this file
rm ~/.config/nvim/IMAGE_SETUP.md
```

## Known limitations:
- iTerm2's image protocol may not pass through SSH + tmux reliably
- If images don't show in Neovim, use `imgcat` directly in terminal
- Consider using `chafa` for ASCII art previews as fallback
