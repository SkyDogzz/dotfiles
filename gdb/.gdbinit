# Catppuccin Mocha colors for the GDB TUI.
set style enabled on
set style filename foreground cyan
set style function foreground magenta
set style variable foreground yellow
set style address foreground green
set style title foreground white
set style title background blue
set style highlight foreground black
set style highlight background cyan

# Equal-width source and register windows, arranged left to right.
tui new-layout side { -horizontal src 1 regs 1 } 1 cmd 1
