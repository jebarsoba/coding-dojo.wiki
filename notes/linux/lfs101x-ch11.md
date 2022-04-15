# Must-Knows - Linux - LFS101x - Chapter 11: Text Editors
## Creating files without a text editor
* `echo line two >> myfile`: Append line to existing file
* `cat << EOF > myfile`

## Editors
* Basic:
  * `nano` (terminal)
  * `gedit` (gnome) / `kwrite` (kde)
* Advanced
  > _`vi` vs `emacs`, holy war..._

## vi
* `vim` is __Vi IMproved__, and the alias is `vi` ("vee-eye")
* [Good online tutorial/practice here](https://www.openvim.com/)
* GUI available too: `gvim` (gnome) / `kvim` (kde)
* Modes:
  * Command (default)
  * Insert (`i`)
  * Line (`:`)
* Commands:
  > [_Full cheatsheet from this course here_](https://github.com/jebarsoba/coding-dojo/wiki/notes/linux/material/asset-v1_LinuxFoundationX+LFS101x+2T2021+type@asset+block@Commands_for_vi.pdf)
  * `:r file2`: Read in `file2` and insert in current position
  * `:w myfile`: Write out to `myfile`
  * `:x` or `:wq`: Exit and write out modified file
  * `0`: Move to beginning of line
  * `$`: Move to end of line
  * `w`: Move to beginning of next word
  * `:0`: Move to beginning of file
  * `:n`: Move to line `n`
  * `:$`: Move to end of file
  * `CTRL + F`: Move one page forward
  * `CTRL + B`: Move one page backwards
  * `/pattern`: Search for `pattern` forward
    * `n`: Move to next occurrence
    * `N`: Move to previous occurrence
  * `?pattern`: Search for `pattern` backwards
  * `a`: Append text after cursor
  * `A`: Append text at the end of current line
  * `i`: Insert text before cursor
  * `I`: Insert text at beginning of current line
  * `o`: Start new line below current line
  * `O`: Start new line above current line
  * `r`: Replace character at current position
  * `R`: Replace text starting at current position
  * `x`: Delete character at current position
  * `dw`: Delete word at current position
  * `dd`: Delete current line
  * `"1P`: Insert recently deleted line
  * `D`: Delete rest of current line
  * `u`: Undo previous operation
  * `yy`: Copy current line
  * `"cY`: Copy current line into `c` buffer
  * `"cp`: Paste contents of `c` buffer after current line
  * `P`: Paste
  * `:! wc %`: Run external _word count_ command on current file
  * `cw`: Replace word with input
  * `:%/the/THE/g`: Replace all occurrences of `the` with `THE`
  * `:sh`: Open a shell while leaving the file still open

## ecmacs
* Commands:
  > [_Full cheatsheet from this course here_](https://github.com/jebarsoba/coding-dojo/wiki/notes/linux/material/asset-v1_LinuxFoundationX+LFS101x+2T2021+type@asset+block@Commands_for_emacs)
  * `emacs myfile`
  * `CTRL-x CTRL-s`: Save current file
  * `CTRL-x CTRL-c`: Exit
  * `CTRL-s`: Search for pattern forward
  * `CTRL-r`: Search for pattern backwards
  * `CTRL-X-2`: Open another window at the same time
  * `CTRL-X-O`: Jump to the other window
  * `CTRL-X-F`: Put another file in the buffer