# Must-Knows - Linux - LFS101x - Chapter 14: Network Operations
* IP (Internet Protocol) address: Unique network identifier for a device
  * Types:
    * IPv4: Uses 32 bits for addresses => 4.3B
       > Limitation in the number of addresses is tackled through e.g. NAT (Network Address Translation), to share one IP among many localy connected devices
    * IPv6: Uses 128 bits => 3.4 x 10exp38
  * A 32-bit IPv4 address is divided into four 8-bit sections called *octets*
    * *The value of an octet can range from 0 to 255*
  * Addresses are divided into five classes: A, B, C, D and E
    * A: Octet 1 = Net ID; Octets 2, 3 and 4 = Host ID
    * B: Octet 1 and 2 = Net ID; Octets 3 and 4 = Host ID
    * C: Octet 1, 2 and 3 = Net ID; Octets 4 = Host ID
* DNS
  * `hostname`: View system's hostname (e.g. Jorges-MBP.fibertel.com.ar)
    > _**localhost** is a special type of hostname_
  * `/etc/hosts`: IP-hostname resolutions
  * `host linuxfoundation.org`: Display info about hostname, such as the IP
* Network config files
  * Debian: `/etc/network`
  * Red Hat and SUSE: `/etc/sysconfig/network`
> _Network interfaces are a connection channel between a device and a network_

## Network tools
* `ip addr show`: View IP address
* `ping -c 10 linuxfoundation.org`: Limit packets that ping sends to 10
* `traceroute linuxfoundation.org`: Print route taken by the packet to reach the network host
* `ethtool eth0`: Query network interfaces connected to eth0
* `netstat -r`: Display all active connections and routing tables
* `nmap -sP 10.0.2.15/24`: Display all open ports on a network
* `wget {uri}`: Download file (or web page)
* `curl {url}`: Read info about a URL
* `curl -o saved.html {uri}`: Save contents of file
> _FTP is intrinsically insecure, since credentials are transmited without encryption_
  * On the other hand,  `sftp` and `scp` rely on `ssh` for security
* `ssh -l someone some_system` or `ssh someone@some_system`: Login to a remote system as another user
* `ssh some_system my_command`:  Run command on remote system