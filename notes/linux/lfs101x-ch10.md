# Must-Knows - Linux - LFS101x - Chapter 10: File Operations
> _In Linux, "Everything is (treated as) a file"_

## mount / umount
* Mount point: Directory where the filesystem is grafted on
  * `sudo mount /dev/sda5 /home`: Mount device
    * _Edit `/etc/fstab` to make it available upon boot_
  * `sudo umount /home`: Unmount device
  * `mount` or `df -Th` or `cat /proc/mounts`: Display info about mounted filesystems
    > `du -cha --max-depth=1 /var | grep -E "M|G" | sort -h`: __*Find out what is taking up the space*__
* Fix "Read-only file system": `sudo mount -o remount,uid=1000,gid=1000,rw /dev/sdc1 /media/jorge/ELEMENTS` (more info at https://askubuntu.com/questions/333287/how-to-fix-external-hard-disk-read-only)

## NFS (Network Filesystem)
* Server
    * `sudo systemctl start nfs`: Start the NFS server
        * `/etc/exports`: Directories and permissions to be shared
        * `exportfs -av`: Notify Linux about directories to be remotely mounted
        * `sudo systemctl enable nfs`: Start NFS upon boot
* Client
    * `sudo mount servername:/projects /mnt/nfs/projects`: Mount remote filesystem
        * Or change `/etc/fstab` with `servername:/projects /mnt/nfs/projects nfs defaults 0 0`

## Filesystem Hierarchy Standard (FHS)
* `/home`: Every user has a home directory
* `/bin`, `/usr/bin`: Essential commands for all users, such as cat
* `/sbin`, `/usr/sbin`: Essential commands for sysadmins, such as ip
* `/proc`:
    > _Aka __Pseudo-filesystem__, as it contains virtual files that only exist in memory_
    * Constantly changing kernel data, such as `cpuinfo` and `meminfo`
    * One directory per running process (`/proc/<Process-ID-#>`)
* `/dev`: Entries created by __udev__ to manage device nodes; e.g. `/dev/sda1`, for the first partition on the first disk
* `/var`: Files expected to change as the system is running, such as `/var/tmp` and `/var/logs`
* `/etc`: System configuration files, such as `/etc/resolv.conf` (DNS)
* `/boot`: Essential files to boot the system,  such as `/boot/initramfs` and `/boot/grub`
* `/lib`, `/lib64`, `/usr/lib`, `/usr/lib64`: Libraries shared by programs in `/bin` and `/sbin`
* `/media`, `/run`, `/mnt`: Removable media mount points
* `/urs`: Non-essential programs (theretically); i.e. Not needed to boot the system

## Compare
* `diff -c <filename1> <filename2>`: Show differences with 3 lines of context
* `diff3 <myfile> <commonfile> <yourfile>`: Compare 3 files at once, using the `<commonfile>` as the reference for the others
* `diff -Nur <originalfile> <newfile> > <patchfile>`: Produce a __patch file__ containing the _deltas_ required to update `<originalfile>` to `<newfile>`
* `diff -qr /usr/src/linux-4.9 /usr/src/linux-4.10:`: Compare directory trees, mentioning which files are different, new or deleted
* `patch -p1 < patchfile`: Patch the entire directory tree
* `patch <originalfile> <patchfile>`: Patch individual file
  
## File types
* `file *`: Show info about all files in the current dir

## Back-up
* `rsync` vs `cp`
  * `rsync` is more efficient than `cp`, because:
    * Checks if the file already exists
    * Copies only the parts of the file that have changed
  * `rsync` can copy files from/to remote locations (`cp` cannot)
* `dd if=./group of=./GROUP conv=ucase`: Copy file `group` in new file `GROUP`, converting all its contents to upper case
  > `dd` is __Disk-to-Disk Copying__, but is aka _Disk Distroyer_; Because it will delete everything that previously existed on the second disk

## Compression
> _As compression factors go up, CPU time does as well_
* `gzip` / `gunzip`
* `bzip2` / `bunzip2`: Produces smaller files than `gzip`
    * _Becoming deprecated_
* `xz`:  Produces smaller files than `bzip2`
    * `xz foo`: Compress `foo` and remove it if succeeds
    * `xz -d`: Decompress
* `zip` / `unzip`: Legacy (for working with Windows files)
* `tar`: Group and compress
  * Historically stood for _tape archive_
  * Archive file is called __tarball__
  * `tar xvf mydir.tar`: Extract all
  * `tar zcvf mydir.tar.gz mydir`: Archive and compress with gzip
  * `tar jcvf mydir.tar.bzip2 mydir`: Archive and compress with bzip2
  * `tar Jcvf mydir.tar.xz mydir`: Archive and compress with xz