# dots

My dotfiles. The repo mirrors `$HOME`.

## Setup

	brew install stow
	git clone https://github.com/danehobrecht/dots.git ~/Documents/git/dots
	cd ~/Documents/git/dots
	stow -t ~ .
	mkdir -p ~/.claude/skills
	ln -s ~/.agents/skills/* ~/.claude/skills/

On Linux, install Stow with `sudo apt install stow`.

Stow links each file into `$HOME`. It never overwrites a file: if one is
in the way, it stops and names it. Move the file and run `stow` again.

Claude Code reads skills from `~/.claude/skills`, so the last line links
them there.

## Linux

The old Linux desktop configs (Hyprland, Sway, i3, Waybar, kitty, fuzzel,
grsync) live at the tag `linux`:

	git checkout linux -- .config/hypr
