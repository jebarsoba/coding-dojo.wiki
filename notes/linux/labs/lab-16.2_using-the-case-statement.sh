#!/bin/bash
if [ $# == 0 ]; then
  echo Missing arguments
fi

case $1 in
    1) echo January;;
    2) echo February;;
    3) echo March;;
    4) echo April;;
    5) echo May;;
    6) echo June;;
    7) echo July;;
    8) echo August;;
    9) echo September;;
    10) echo October;;
    11) echo November;;
    12) echo December;;
    *) echo "Invalid argument"; exit 1;
esac

exit 0