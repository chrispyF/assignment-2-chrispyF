#!/bin/sh

filesdir="$1"
searchstr="$2"

if [ -z "$filesdir" ]; then
    echo "Arg #1 was not defined"
    exit 1
fi

if [ ! -d "$filesdir" ]; then
    echo "Arg #1 filesdir is not a valid directory no the machine"
    exit 1
fi

if [ -z "$searchstr" ]; then
    echo "Arg #2 was not defined"
    exit 1
fi

cd "$filesdir" || exit 1
files_in_dir=$(ls -l | grep -v total | wc -l)
matches=$(grep -r "$searchstr" . | wc -l)
echo "The number of files are ${files_in_dir} and the number of matching lines are ${matches}"