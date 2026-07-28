#!/usr/bin/env bash
set -e


# Add your guard clause here
if [[ $# -ne 1 || ! -s "${1}" ]]; then
   echo "Please pass just one command line argument as a file that exists and is non-empty"
   exit 155
fi

# Pass a command line argument ${1} to below command
/usr/local/bin/filereader ${1}

echo "Shouldn't reach this line"

exit 0