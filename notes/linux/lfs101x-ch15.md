# Must-Knows - Linux - LFS101x - Chapter 15: The Bash Shell and Basic Scripting
* `ls /etc/shells`: List available shells
  > _A shell is a command line interpreter which provides the user interface for terminal windows_
* `#!/bin/bash` indicates the full path of the script interpreter (bash in this case)
* Return values: Allow a process to monitor the **exit** state of another process
  * 0 = Success
  * <> 0 = Failure
  > _`echo $?` display the return value for the last cmd_
* `\` splits a command into multiple lines
* `;` chains commands, independently of the intermediate results
* `&&` chains commands, but aborts as soon as one of them fails
* `||` chains commands, but aborts as soon as one of them succeeds
* Parameters:
  * `$0`: Script name
  * `$1`: First parameter
  * `$*`: All parameters
  * `$#`: Number of parameters
  * `$()`: Substitutes the result of a command as a portion of another command; e.g. `docker rmi -f $(docker images -q)`
* `if` statement example
```bash
#!/bin/bash
#
# check for an argument, print a usage message if not supplied.
#
if [ $# -eq 0 ] ; then
      echo "Usage: $0 argument"
      exit 1
fi
echo $1
exit 0
```
* `elif` statement example
```bash
if [ sometest ] ; then
    echo Passed test1 
elif [ somothertest ] ; then
    echo Passed test2 
fi
```
* `[ -f {{file_path}}]` Checks if file exists
  * File conditionals
    * -e: exists
    * -d: is directory
    * -f: is regular file
    * -s: is not empty
    * r: is readable
    * w: is writable
    * x: is executable
* Operators
  * -eq
  * -ne
  * -gt
  * -lt
  * -ge
  * -le
* Arithmetic expressions: `let x=( 1 + 2 ); echo $x`
* String manipulation
  * `${#hi}`: Length of string
  * `${string:0:n}`: Extract first n chars
  * `${string#*.}`: Extract all chars after a dot