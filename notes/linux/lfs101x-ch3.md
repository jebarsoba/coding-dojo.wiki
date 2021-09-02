# Must-Knows - Linux - LFS101x - Chapter 3: Linux Basics and System Startup
## Boot process
> Procedure for initializing the system, from power on until the UI is fully operational

[[/images/linux-boot-process.png]]

Boot steps:
### 1. BIOS (Basic Input/Output System)
Initializes the hardware and tests the main memory (POST, Power On Selft Test). _After it, the remainder is controlled by the OS_.

### 2. Boot loader
Boot loader stages:
1. MBR (first-stage boot loader): Examines the partition table and finds a bootable partition; Then, it searches for the second-stage boot loader, like GRUB, and loads it into RAM
2. GRUB (second-stage boot loader): A splash screen is displayed; After choosing the OS, loads its kernel + initramfs into RAM and passes the control to it

Common second-stage boot loaders:
- GRUB (Grand Unified Boot Loader)
- ISOLINUX (booting from removable media)

During boot, the kernel configures all the hardware, such as processors, I/O subsystems and storage devices.

### 2.a. initramfs (Initial RAM disk)
Contains programs that take care of:
- Mount root fs
- __udev__ program
  - Locate devices
  - Locate device drivers
  - Check for errors in root fs
- __mount__ program
  - Tell the OS that the fs is ready
  - Associate a particular point in the fs hierarchy (mount point)

### 2.b. init (/sbin/init)
- Start other processes to get the system running
- Fire the text-mode login prompt to finally get a _Command Shell_; __bash__ (GNU Bourne Again Shell) is the default one

#### init implementations:
- __SysVinit__ (System V): Startup was diveded into a series of sequential stages; Deprecated, as it did not take advantage of multi-cores; _Containers require fast startup times_
- __systemd__: leverages parallelization, which allows multiple services to be initiated simultaneously

> /sbin/init now points to /lib/systemd/systemd, and systemd takes over.

systemctl command is used for most of the systemd tasks:
- Start/stop/restart a service: `sudo systemctl start|stop|restart httpd.service`
- Enable/disable a service from startup: `sudo systemctl enable|disable httpd.service`

## Filesystem
- Partition: physically contiguous section of a disk
- Filesystem: Method for storing/finding files in a partition

> File structure follows the standard layout FHS (Filesystem Hierarchy Standard), maintained by the Linux foundation.

[[/images/dirtree.jpeg]]