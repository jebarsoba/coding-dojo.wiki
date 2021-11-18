# Must-Knows - Linux - LFS101x - Chapter 18: Local Security Principles
* Linux has four types of accounts:
  * root
    > _When signed in as root, the prompt displays a `#` to warn you about the absolute power of this account_
  * System
  * Normal
  * Network
* `last` is used to check the last time each user logged in
* `SUID` is a special kind of file permission; It allows the user to run a program with the permissions of the file owner; _It's similar to the Windows "run as" feature_
* The `sudoers` file:
  * `/etc/sudoers` and `/etc/sudoers.d`
  * Format is `who where = (as_whom) what`
  * Should only be edited with `visudo`
* `sudo` commands and failures are logged in:
  * `/var/log/auth.log` for Debian
  * `/var/log/messages` for the other distros
  * `/var/log/secure`
* Process isolation
  * In Linux, one process normally cannot access the resources of another process
  * Additional security mechanisms:
    * **cgroups**: allows sysadmins to group processes and associate finite resources to each *cgroup*
    * **containers**: allows running multiple isolated Linux systems (*containers*) on a single system by relying on *cgroups*
    * **virtualizatiion**: hardware is emulated in a way that not only processes can be isolated, but entire systems are run simultaneously as isolated and insulated guests (virtual machines) on one physical host
* Passwords are stored enncrypted in `/etc/shadow`
  > Most Linux distros encrypt passwords with the SHA-512 algorithm, developed by the US National Security Agency (NSA)
    * `echo -n test | sha512sum` encodes the word "test" with SHA-512
* Password practices
  * _Password aging_, through `chage`
    * `sudo chage --list {{username}}`
    * `sudo chage -E 2014-31-12 {{username}}`
  * _PAM_ (Pluggable Authentication Modules)
  * _John The Ripper_