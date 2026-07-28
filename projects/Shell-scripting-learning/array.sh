#!/bin/bash

servers="server1 server2 server3"

for server in ${servers}; do
if [[ ${server} == "server2" ]];then
   server="${server}.devops.com"
fi

echo ${server}

done