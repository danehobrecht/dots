# Reinstall packages

`pkglist.txt` holds official repository packages and `pkglist-aur.txt` holds AUR packages, both
explicitly installed. They were saved from the laptop on 2026-12-15.

    sudo pacman -S --needed - < pkglist.txt
    yay -S --needed - < pkglist-aur.txt
