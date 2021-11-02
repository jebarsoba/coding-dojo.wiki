# Must-Knows - Linux - LFS101x - Chapter 13: Manipulating Text
* `cat` is the short for _concatenate_
  * `cat file1 file2 > newfile`: Combine file1 and file2 and save the output in newfile
  * `cat file >> existingfile`: Append file to the end of existingfile
  * `cat >> file`: Any subsequent lines are appended to file, until `CTRL + D`
  * `cat > file << EOF`: Create file with subsequent lines, until `EOF` is entered
* `tac` inverts the order of the lines
* For compressed files:
  * `zcat compressed-file.txt.gz` (or `bzcat`, `xzcat`...)
  * `zless compressed-file.txt.gz`
* `sed` is the short for _**s**tream **ed**itor_
  * `sed -e command <filename>`: Apply sed commands to file and send to stdout
  * `echo "I hate you" | sed s/hate/love`: Replace text from stdin and send to stdout
  * `sed s/pattern/replace-string/ file`: Replace first string occurrence in every line
    * `sed s:/sbin/nologin:/bin/bash:g /etc/passwd`: We can user ":" or anything as the separator if it's more convenient in a given scenario
  * `sed s/pattern/replace-string/g file`: Replace all string occurrences in every line
  * `sed -i s/pattern/replace-string/g file`: Same, but save changes
* `awk` are the last names of its authors: Alfred **A**ho, Peter **W**einberger and Brian **K**ernighan
  * `awk command <filename>`: Apply awk commands to file and send to stdout
  * `awk -F: '{ print $1 $7 }' /etc/passwd`: Print first and seventh field of every line (using colon as the field separator)
* `sort <filename>`: Sort lines alphabetically
* `cat file1 file2 | sort`: Combine file1 and file2, and sort the result
* `sort file1 | uniq`: Sort file1 and remove duplicate consecutive lines
* `paste file1 file2`: Combine lines from two files
* `join file1 file2`: Combine lines from two files, checking  first if they have fields in common
*  `split american-english dictionary`: Split the `american-english` file into equal-size segments named `dictionary{xx}`
* `grep [pattern] <filename>`: Print all matchiing lines (pattern can be a regex)
* `strings book1.xls`: Locate human-readable content embedded in binary files
* `cat city | tr a-z A-Z`: Translate all lower case characters to upper case
* `tr '{}' '()' < inputfile > outputfile`: Translate braces into parenthesis
* `tr -s '\n' ' ' < file.txt`: Join all lines in a file into a single line
* `ls -l | tee newfile`: List contents of dir and saves the output to a file too
* `wc testfile`: Print out the number of lines, words, and characters in testfile
* `ls -l | cut -d" " -f3`: Display 3rd column delimited by blank space

## Regular expressions
Search Patterns | Usage
--- | ---
a\|z | Match a or z
$ | Match end of line
^ | Match beginning of line
\* | Match preceding item 0 or more times

E.g. the quick brown fox jumped over the lazy dog:
* `l.*`: Matches lazy dog
* `..$`: Matches og