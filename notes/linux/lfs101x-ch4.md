# Must-Knows - Linux - LFS101x - Chapter 4: Graphical Interface
## X Window System
* Display Manager:
  * Keeps track of displays
  * Loads X Server, which provides graphical services to applications (aka X Clients)
  * Handles graphical logins
  * Starts desktop environment
  * Default in GNOME is gdm
* Insecure; Wayland is gradually replacing it

## Desktop environment
* Session manager: starts/maintains components of graphical sessions
* Window manager: controls placement and movement of windows
* Utiilties
* `startx` starts GUI from CLI

## Most populalr implementations
* GNOME: Default in most distributions, such as Ubuntu, CentOS and SLES
* KDE: Default in SUSE and openSUSE

Every distribution implements the File Manager graphical utility, called "Nautilus".