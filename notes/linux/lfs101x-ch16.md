# Must-Knows - Linux - LFS101x - Chapter 16: More on Bash Shell Scripting
* String manipulation
  * `${#hi}`: Length of string
  * `${string:0:n}`: Extract first n chars
  * `${string#*.}`: Extract all chars after a dot
* Case statement
```bash
case expression in
   pattern1) execute commands;;
   pattern2) execute commands;;
   pattern3) execute commands;;
   pattern4) execute commands;;
   * )       execute some default commands or nothing ;;
esac
```
* Looping constructs
  * `for` loop
  ```bash
  for variable-name in list
  do
      execute one iteration for each item in the list until the list is finished
  done
  ```
  * `while` loop
  ```bash
  while condition is true
  do
      Commands for execution
      ----
  done
  ```
  * `until loop
  ```bash
  until condition is false
  do
      Commands for execution
      ----
  done
  ```
* Debugging
  * `bash -x ./script_file` or...
  * `set -x` to turn on debugging and `set +x` to turn it off
* `mktemp`
  * `TEMP=$(mktemp /tmp/tempfile.XXXXXXXX)`: Create a tmp file with a name only known by the current script
  * `TEMPDIR=$(mktemp -d /tmp/tempdir.XXXXXXXX)`: Create a tmp dir with a name only known by the current script
* Discard errors to bit bucket: `find / -name gcc 2> /dev/null`
> _The /dev/null special file is called Bit bucket or Black hole_
* `$RANDOM` env var generates random numbers; It's based on the FIPS140 algorithm