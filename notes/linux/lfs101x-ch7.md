# Must-Knows - Linux - LFS101x - Chapter 7: Command Line Operations
> _"graphical user interfaces make easy tasks easier, while command line interfaces make difficult tasks possible"_

* Terminal emulator: simulates a standalone terminal within a window on the desktop
  * GNOME has __gnome-terminal__
  * KDE has __konsole__
* pipe symbol (|) is used to have one program take as input the output of another
* Shell input lines have 3 basic elements:
  * Command
  * Options: Modifies what the command may do; e.g. -p or --print
  * Arguments: Represents what the command operates on
* sudo: Allows users to run program using the security privileges of another user, generally root
  * Setup:
    * `su`
    * `echo "student ALL=(ALL) ALL" > /etc/sudoers.d/student`
    * `chmod 440 /etc/sudoers.d/student`
* VTs (Virtual Terminals):
   * Console sessions that use the entire display and keyboard
   * There can be multiple active terminals, but only one remains visible at a time
   * _Control + Option + Fn key_ switches VTs
* Turn on/off GUI:
  * `sudo systemctl stop gcm` or `sudo telinit 3`
  * `sudo systemctl start gcm` or `sudo telinit 5`
* SSH stands for "Secure SHell"

### Basic operations
* Rebooting / shutting down:
  * `halt`: `shutdown -h`
  * `reboot`: `shutdown -r`
  * `shutdown -h 10:00 "Shutting down for schedule maintenance"` will notify all users first
* Locating apps:
  * `which diff`
  * `whereis diff`
* Accessing directories:
  * `pwd` stands for "Print Working Directory"
  * `echo $HOME`: Prints home path (default location for terminal)
  * `pushd /tmp`: Changees to tmp, pushing it into the directory stack
  * `popd` or `cd -`: Changes to previous, popping it from the directory stack
  * `dirs`: Prints directory stack
  * `cd ~` or `cd` or `cd $HOME`: Changes to home
* Exploring the fs:
  * `tree` / `tree -d` (suppresses listing file names)
* Links:
  * `ln file1 file2` creates hard link between the two files
  * `ln file1 file2 -s` creates symbolic link between the two files (_takes no extra space_)
  * `ls -li` prints out __inode__ number (_unique quantity for each file object_)

### Working with files
* `tac`: Opposite of `cat`
* `less`: _less is more_
  * /: Pattern search forward
  * ?: Pattern search backwards
* `tail`: Prints last 10 lines
* `head`: Opposite of `tail`
* `touch`: Resets file's timestamp to current time
  * `-t 12091600` : Sets specific timestamp (MMDDYYYY)
* `rm -i`: Removes a file _interactively_
* __$PS1__ env var: String displayed as prompt

### Standard file streams
* Standard input: stdin (0), e.g. keybooard
* Standard output: stdout (1), e.g. terminal
* Standard error: stderr (2), e.g. log file

### File descriptors
* Represent open files
* Numbers starting at 0
* Standard streams take the first 3

### I/O redirection
* Change command input source, from __stdin__ to file:
  * `do_something < input-file`
* Change command output, from __stdout__ to file:
  * `do_something > output-file`
  * `do_something 1> output-file`
* Change command output, from __stderr__ to file:
  * `do_something 2> error-file`
* Change command output from __stdout__ and __stderr__ to file:
  * `do_something > all-output-file 2>&1`
  * `do_something >& all-output-file`

### Pipes
"Pipe" the output of one command into another, as its input, through a __pipeline__:
*  `command1 | command2 | command3`
* _command2 and command3 do not have to wait until command1 is fully done; They can begin working with the partial results they receive_

> _UNIX / Linux philosophy is to have many simple and short programs cooperate together to produce complex results, rather than have one complex program with many options_; Pipelines are a key ingredient of this philosophy

### Searching for files
* `locate`: Performs a search on the filesystem database
  * *Database is automatically updated once a day by the `updatedb` utitlity*
  * `locate Myfile.doc`: Locates Myfile.doc
    * _As filesystem might have changed since the database was updated, run updatedb manually first_
* `find`: Recurses down the filesystem tree from any particular directory and locates files that match specified conditions
  * `find /usr -name gcc`: Searches for files and directories named gcc
  * `find /usr -type d -name gcc`: Searches only for directories named gcc
  * `find -name "*.swp" -exec rm {} ’;’`: Finds and removes all files that end with .swp
  * `find / -ctime 3`: Searches for files created 3 days ago (+3 for greater than / -3 for less than)
      * ctime: inode metadata last changed
      * atime: last accessed
      * mtime: last modified
  * `find / -size +10M -exec command {} ’;’`: Searches for files greater than 10 MB and runs a command on those
  * `find . -type d -name node_modules -prune -exec rm -rf {} ';'`: Remove all node_modules directories recursively

### Wildcards
* `?`: Any single character
  * `ls g????`: Lists files starting with g and containing five letters
* `*`: Any string of characters
* `[set]`: Any character in the set of characters, e.g. [adf]
  * `ls g[a-n]???`: Lists files having five letter names starting with g and second character between a-n
* `[!set]`: Any character NOT in the set of characters, e.g. [adf]
  * `ls g[!a-m]???`: Lists files with five letter names starting with g and not having second character between a-m

### Package management
Operation | rpm | deb
--- | --- | ---
Install package | rpm -i foo.rpm | dpkg --install foo.deb
Install package, dependencies | dnf install foo | apt-get install foo
Remove package | rpm -e foo.rpm	| dpkg --remove foo.deb
Remove package, dependencies | dnf remove foo | apt-get autoremove foo
Update package | rpm -U foo.rpm	| dpkg --install foo.deb
Update package, dependencies | dnf update foo	| apt-get install foo
Update entire system | dnf update | apt-get dist-upgrade
Show all installed packages | rpm -qa or dnf list installed | dpkg --list
Get information on package | rpm -qil foo | dpkg --listfiles foo
Show packages named foo | dnf list "foo" | apt-cache search foo
Show all available packages | dnf list | apt-cache dumpavail foo
What package is file part of? | rpm -qf file | dpkg --search file