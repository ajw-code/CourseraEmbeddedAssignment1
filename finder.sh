#!/bin/sh
filesdir=$1
searchstr=$2

number_of_files=0
number_of_matching_lines=0

if [ -z "$filesdir" ] || [ -z "$searchstr" ] ; then
    echo "ERROR: Invalid number of arguments."
    echo "Total number of arguments should be 2."
    echo "The order of the arguments should be: "
    echo "     1) File Directory Path."
    echo "     2) File to be searched for."
    exit 1
fi

#if [  ! ls "$filesdir" > /dev/null 2>&1 ]; then
if [ ! -n "$( ls "${filesdir}" )" ]; then
   echo "Files Directory not found!"
  exit 1
fi

number_of_files="$(ls "${filesdir}" | wc -l)"

number_of_matching_lines="$(grep -r "${searchstr}" "${filesdir}" | wc -l)"


#echo "Number of files is: ${number_of_files}"
#echo "Number of matching lines: ${number_of_matching_lines}"
echo "The number of files are ${number_of_files} and the number of matching lines are ${number_of_matching_lines}."


exit 0
