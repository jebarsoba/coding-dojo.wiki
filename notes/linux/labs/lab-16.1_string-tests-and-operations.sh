#!/bin/bash
string1=$1
string2=$2
length1=${#string1}
length2=${#string2}

# note if $str1 is empty, the test [ -z $str1 ] would fail
#                              but [[ -z $str1 ]] succeeds
#        i.e., with [[ ]] it works even without the quotes
if [ -z "$string1" ]; then
    echo First string is empty
fi

if [[ -n $string2 ]]; then
    echo Second string is not empty
fi

if [ $length1 -gt $length2 ]; then
    echo First string is greater than the second one
elif [ $length2 -gt $length1 ]; then
    echo Second string is greater than the first one
elif [ $length2 -eq $length1 ]; then
    echo First and second strings have the same length
fi

if [[ $string1 == $string2 ]]; then
    echo The provided strings match
else
    echo The provided strings does not match
fi
