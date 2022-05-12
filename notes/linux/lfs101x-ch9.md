# Must-Knows - Linux - LFS101x - Chapter 9: Processes
* Process:
  * **Instance of one or more related tasks** (threads)
  * Use systems resources, such as memory, CPU and devices
    > The kernel is responsible for allocating a proper share of these resources to the processes
* Process types:
  * Interactive (e.g. bash)
  * Batch (e.g. updatedb): Scheduled from, and then disconnected from, the terminal
  * Daemons (e.g. httpd): Usually launched during startup, an then wait for a request to arrive
  * Threads (firefox): Lightweight processes that run under the umbrella of a main process, sharing memory and other resources
  * Kernel threads (migration): Kernel tasks, such as moving a thread from one CPU to another
* Process states:
  * Running: Either currently executing instructions on a CPU, or sitting in a __run queue__, waiting to be granted a share of time
    * Processes have a __nice value__ (or niceness), which determines the priority; The lower the nice value, the higher the priority (-20 to -19)
      > _A process with a high nice value allows other processes to be executed firts_
        * `renice +5 3077`: Increases the priority of PID 3077 by 5 nice values
          *  `gnome-system-monitor` can be use to manage the priorities from the GUI
    * A _real time priority_ can be assigned to time-sensitive tasks
  * Sleeping: Sitting on a __wait queue__, waiting for something to happen before they can resume
  > **Scheduler**: Critical kernel function that constantly shifts processes on and off the CPU, sharing time accordingly
* IDs:
  * Process and Thread:
    * PID (Proccess ID): Unique process ID number
    * PPID (Parent Process ID): Process that started this process
    * TID (Thread ID):
      * Single-threaded processes: Same as PID
      * Multi-threaded processes: Each thread shares the same PID, but has a unique TID
  * User and Group IDs:
    * RUID: Identifies the user who started the process
    * EUID: Determines the access rights of the user
    * GUID: Identifies the group that started the process
    * EGID: Determines the access rights of the group
* Load average: CPU usage in a given period of time
  * Viewed with `w`, `top` or `uptime`
  * Three numbers: Last minute, last 5 minutes and last 15 minutes
    > _Load average = 1 indicates a fully subscribed but not overloaded system_

    > _Load average > 1 means that there were more processes needing CPU than the CPU available_  
    
    > _High peaks in the 5 and 15 mins load averages may be cause for concern_
* Jobs:
  * Command launched from a terminal
  * Processing types:
    * Foreground: When one is running, the others have to wait
    * Background: Executed at lower priority, but allows execution of interactive tasks; e.g. `updatedb &`
      * `CTRL + Z`: Suspends a foreground job
      * `bg`: Sends job to background
      * `fg`: Brings job to foreground
      * `jobs -l`: Displays jobs running in background
* `ps` shows physical vs swap memory
  > _Once the physical memory is exhausted, the system starts using swap space (temporary storage hard drive space); Accessing disk is much slower, so it will affect performance_
    * If swap space is used often, you can add more
    * But, consider adding more physical memory instead
* Commands:
  * `kill -SIGKILL <pid>` or `kill -9 <pid>`: Terminate a process
  * `ps -u` or `ps aux`: Show running processes for a specific username
  * `ps -ef`: Show all running processes in full detail
  * `ps -eLf`: Show all running processes in full detail, one line per thread
  * `ps axo pid,cpu,memory`: Specify which attributes to show, _BSD-style_ (options withoud dashes)
  * `pstree`: Show all running processes in the form of a tree
  * `top`: Show all running processes, updated every 2 secs
    * Third line: How the CPU is divided between...
      * us (users)
      * sy (kernel)
      * ni (lower priority jobs)
      * id (idle mode, _should be low if load average is high_)
      * wa (jobs waiting for I/O)
      * hi, si (hardware vs software interrupts)
      * st (steal time, used by virtual machines)
    * For each process:
      * VIRT: Virtual mem
      * RES: Physical mem
      * SHR: Shared mem
  * `at now +2 days`: Schedule future processes
  * `atq`: Check scheduled jobs
  * `atrm ID`: Remove scheduled job
  * `cron`:
    * Scheduling utility program
    * `/etc/crontab` (**crontable**): **CRON** expressions
      * e.g. `* * * * * /usr/local/bin/execute/this/script.sh`, will schedule a job to execute `script.sh` every minute of every hour of every day of the month, and every month and every day in the week.
        * MIN, Minutes, 0 to 59
        * HOUR, Hour field, 0 to 23
        * DOM, Day of Month, 1-31
        * MON, Month field, 1-12
        * DOW, Day Of Week, 0-6 (0 = Sunday)
        * CMD, Command, Any command to be executed
      * `crontab {file}`: Schedule CRON expression from {file}
      * `crontab -l`: List crontabs
      * `crontab -r`: Delete all existing crontabs
  * `sleep NUMBER[SUFFIX]`, where SUFFIX is s (default), m h or d