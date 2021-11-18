# Must-Knows - Linux - LFS101x - Chapter 12: User Environment
## Shell config files
* Login:
  * `/etc`: Global
  * `/home`: User (overrides global); Read in this order:
    * `.bash_profile`
    * `.bash_login`
    * `.profile`
* Other (not login) shells: `~/.bashrc`

## Users and groups
* All users are assigned with a __uid__ (Unique User ID)
  * 0 is root
  * 1 - 99 is reserved for predefined accounts
  * 100 - 999 is reserved for system accounts and groups
  * Normal users > 1000
* Groups are collections of accounts with shared permissions
  * `/etc/group` contains the list of groups and their members
  * Every user belongs to a default or primary group

## Environment variables
> _By default, env vars created within a script are only available to the current shell; Use `export` to allow child processes to see it_
> _If any child process modifies the value of an exported var, the parent will not see these changes (as vars are actually copied)_
* `set`, `env` or `export`: Show current env vars
* __To add a new env var for good:__
  1. Edit ~/.bashrc and add line `export VARIABLE=value`
  1. Alternatives:  
    a. `source ~/.bashrc`  
    b. `. ~/.bashrc`  
    c. Start new shell and type `bash`
* Directories in `PATH` env var are separated by colons (:)
* `SHELL` env var points to the user's default command shell (usually bash)
* `PS1` env var controls the _prompt statement_:
  * `\u`: User name
  * `\h`: Host name
  * `\w`: Current working dir
  * `\d`: Date

## History
* Commands history is stored in `~/.bash_history`
* Env vars:
  * `HISTFILE`: Location of history file
  * `HISTFILESIZE`: Maximum number of lines
* `!!`: Execute previous command
* `CTRL + R`: Reverse search commands history
* `!n`: Execute nth command
* `!string`: Execute command from history matching `string`

## File permissions
* Permissions are 3 (__rwx__):
  * read (r)
  * write (w)
  * execute (x)
* These permissions affect 3 groups of users (__ugo__):
  * user/owner (u)
  * group (g)
  * others (o)
* `chmod uo+x,g-w somefile`: Give the owner and other permissions to execute, and remove write from group
* Permission bits shorthand:
  * 4: read
  * 2: write
  * 1: execute
  * So:
    * 7: read/write/execute
    * 6: read/write
    * 5: read/execute
    * 3: write/execute
* `chmod 151 somefile`: Give user and other permissions to execute, and read and execute to group
* `chown root file2`: Change owner of file2 to root
* `chgrp root file2`: Change group of file2 to root

## Commands
* `whoami` or `id`: Get current user
* `who -a`: List users (detailed)
* `alias`: Show existing aliases
* `alias ..='cd ..'`: Create alias
* `unalias ..`: Delete alias
* `sudo useradd bjmoose`:
* Add user "bjmoose"
  * Set home dir to `/home/bjmoose`
    * Copy files from `/etc/skel`
* Set default shell to `/bin/bash`
* `sudo userdel bjmoose -r`: Delete user "bjmoose" and remove its home dir
* `sudo /usr/sbin/groupadd anewgroup`: Add new group "anewgroup"
* `sudo /usr/sbin/groupdel anewgroup`: Remove group "anewgroup"
* `groups bjmoose`: Show group for user "bjmoose"
* `sudo /usr/sbin/usermod -a -G anewgroup bjmoose`: Add "bjmoose" to "anewgroup"
  * With `-G` we have to provide the full list of groups _(this is also how we can remove someone from a group)_
* `su`: Open a new shell as root, to run a series of commands with elevated privileges

## Terminal shortcuts
* `CTRL + L`: Clear screen
* `CTRL + D`: Exit shell
* `CTRL + A`: Go to beginning of line
* `CTRL + E`: Go to end of line
* `CTRL + W`: Delete word before cursor
* `CTRL + U`: Delete from beginning of line to cursor