# Must-Knows - Linux - LFS101x - Chapter 5: System Configuration from the Graphical Interface
* NTP (Network Time Protocol): Protocol for setting the local time by consulting Internet servers; Distros always come with a working NTP setup
* DHCP (Dynamic Host Configuration Protocol): Network Manager relies on it to automatically set the network settings

## Package management
### Debian (dpkg / APT)
* dpkg:
  * __Low Level package manager__
  * Unpack individual packages and get the software installed correctly
* APT (Advanced Package Tool):
  * __High-level package manager__
  * Download and install packages, and satisfy their dependencies, calling the Low Level package manager as needed
* Software manager (graphical package manager):
  * Ubuntu -> Ubuntu Software Center

### Red Hat (RPM / Yum)
* RPM: Low Level package manager
* High-level package manager:
  * RHEL / CentOS / Fedora -> Yum or dnf
  * openSUSE -> zypper
* Software manager (graphical package manager):
  * openSUSE -> YaST (Yet another Setup Tool)

[[/images/Package_Managers.png]]