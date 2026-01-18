#!/bin/sh

# Writes $writestr to $writefile.

# Check inputs
writefile="$1"
writestr="$2"

if [ -z "$writefile" ]; then
    echo "Arg #1 was not defined"
    exit 1
fi

if [ -z "$writestr" ]; then
    echo "Arg #2 was not defined"
    exit 1
fi

# Write file, creating dir if needed.
dir=$(dirname "$writefile")
mkdir -p "$dir" 
if [ $? -ne 0 ]; then
    echo "Unable to create file parent directory of $dir"
    exit 1
fi

echo "$writestr" > "$writefile"
if [ $? -ne 0 ]; then
    echo "Unable to write string to file  file $writefile"
    exit 1
fi