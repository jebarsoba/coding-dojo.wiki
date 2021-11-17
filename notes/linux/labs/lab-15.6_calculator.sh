#!/bin/bash
add() {
    let result=($1 + $2)
}

subtract() {
    let result=($1 - $2)
}

multiply() {
    let result=($1 * $2)
}

divide() {
    let result=($1 / $2)
}

if [ $# -lt 3 ]; then
    echo $#
    echo "Error: Missing arguments"
    exit 1
fi

# In Bash, the && will run until a condition fails to evaluate.
# In other languages, I'd write the same logic but with || instead...
if [ $1 != a ] && [ $1 != s ] && [ $1 != m ] && [ $1 != d ]; then
    echo "Error: $1 should be a, s, m or d"
    exit 1
fi

if [ $1 == a ]; then
    add $2 $3
elif [ $1 == s ]; then
    subtract $2 $3
elif [ $1 == m ]; then
    multiply $2 $3
elif [[ $1 = d ]]; then
    divide $2 $3
else
    echo "Error: $1 should be a, s, m or d"
    exit 1
fi

echo $result
