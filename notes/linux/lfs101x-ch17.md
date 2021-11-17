# Must-Knows - Linux - LFS101x - Chapter 17: Printing
* Common UNIX Printing System (CUPS): Standard underlying printing software in Linux
* Config files
  * `cupsd.conf`: system-wide settings
  * `printers.conf`: printer-specific settiings
* *When a print command is executed...*
  * The scheduler creates a job file at `/var/spool/cups`
  * The scheduler records the activities at `/var/logs/cups`:
  * With the filters, the drivers and the backend, the task is sent to the printer
* Managing CUPS
  * `systemctls status cups`
  * `sudo systemctl [enable|disable] cups`
  * `sudo systemctl [start|stop|restart] cups`
  * Web interface: http://localhost:631
* Print from terminal
  * `lp -d Xerox_Phaser_3020 $HOME/file.txt`: Print "file.txt" to a specific printer
  * `program | lp`: Print stdout of program
  * `lpq -a`: Show queue status
  * `lpoptions -d {printer}`: Set default printer
  * `lpstat -p -d`: Get list of available printers and their status
  * `lpstat -a`: Check status of connected printers and their jobs
  * `lprm {job-id}`: Cancel print job
* PostScript: Standard page description language developed by Adobe in early 80s to enable transfer of data to printers
  * `enscript` is a tool to convert a text file to PostSCript
    * `enscript -p psfile.ps textfile.txt`: Converts textfile.txt to psfile.ps
  * `ps2pdf` and `pdf2ps` are part of GhostScript, available on virtually all Linux distros
* PDFs
  * For reading: `evince` and `okular`
  * For manipulating:
    * `qpdf --empty --pages 1.pdf 2.pdf -- 12.pdf`: Merge 1.pdf and 2.pdf in a new file called 12.pdf
    * `qpdf --empty --pages 1.pdf 1-2 -- new.pdf`: Print pages 1 and 2 from 1.pdf and save them in a new file called new.pdf
    * `pdftk 1.pdf 2.pdf cat output 12.pdf`: Merge 1.pdf and 2.pdf in a new file called 12.pdf
    * `pdftk public.pdf private.pdf user_pw PROMPT`: Encrypt PDF
    * `pdfinfo /usr/share/doc/readme.pdf`
    * `pdfmod` provides a GUI to manipulate PDFs