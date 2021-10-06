# Must-Knows - Linux - LFS101x - Chapter 8: Finding Linux Documentation
## man
* `man` is the short for **man**ual pages
* `man -f ls` or `whatis ls`: List all pages on the topic
* `man -k compression` or `apropos compression`: List all pages that discuss the topic
* man is divided into chapters numbers 1 to 9
  * `man 7 socket`: Force man to display the page for socket within chapter 7

## GNU Info
* `info` is the GNU project's standard documentation format
* Node: sections/subsections in the docs
  * n: Go to next node
  * p: Go to previous node
  * u: Move one node up
  * /: Search (***works on man or vim too***)

## --help
* `man --help` or `man -h`: Display quick reference
* `help`: Show build-in commands, suchas `cd`

## Graphical help systems
* GNOME: `gnome-help` or `yelp`
  * `yelp man:cat`: Show the man page for cat, using the yelp browser
  * `yelp info:cat`: Same but for the info page
* KDE: `khelpcenter`

## Package documentation
* Package management system documentation can be found at `/usr/share/doc`

## Online resources
* [The Linux Command Line](http://linuxcommand.org/tlcl.php) book, by William Shotts