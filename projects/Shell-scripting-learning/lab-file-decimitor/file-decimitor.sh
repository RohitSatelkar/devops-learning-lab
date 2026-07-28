exec 8<> /home/bob/kodekloud/abc.txt
read -n 3 <& 8
echo "d" >& 8
exec 8>&-
cat kodekloud/abc.txt 
    