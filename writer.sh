#!/bin/bash
writefile=$1
writestr=$2

if [ -z ${writefile} ] || [ -z ${writestr} ] ; then
  echo "Error! Invalid input! 2 arguments expected!"
  exit 1
fi

#touch "${writefile}"
install -D <(echo "${writestr}") "${writefile}"
echo "${writestr} > ${writefile}"
