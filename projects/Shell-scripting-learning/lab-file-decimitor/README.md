Now, we will use a technique that involves assigning a File Descriptor number to a file in our file system. Please read these instructions carefully, as we are providing a guide to edit a file named abc.txt under /home/bob/kodekloud directory with the original content abc, but the result should be abcd.


Step 1 - Assign file descriptor number to the file:

In this step, you should use the exec command, followed by the file descriptor number you want to assign to the file, followed by the characters <> (no spaces between file descriptor number and the lesser than and greater than symbols), followed by the file name (using the relative or absolute path)


Hint: Please complete this command using your actual filename and a file descriptor you select:


exec 8<> /home/bob/kodekloud/abc.txt



Step 2 - Read the positional value that you want to edit

Once you have assigned a file descriptor number, for example, a 8, you should be able to start referencing your filename using this number. In this example, we will use a read -n command, which should be followed by the positional value from which we want to edit the file.


Example:

In abc.txt file the existing content i.e abc can be expressed as below.


a -> position 0
b -> position 1
c -> position 2



Therefore, if we want to add the character d at position three, we do this:


read -n 3 <& 8



Where 3 is the position, and 8 is the file descriptor number. Notice the & symbol used after the redirection command, which is used as a way to find the address for a file descriptor number.


Step 3 - Redirect a character to the position we just opened in Step 2

We will use an echo command to re-direct a character to file descriptor #8.

This character will be re-directed to the position #3 that we read in step 2.


echo "d" >& 8



Step 4 - Close the file descriptor number relationship with the file.


exec 8>&-



Step 5 - Check the contents of /home/bob/kodekloud/abc.txt
If all the previous steps were successfully ran, the /home/bob/kodekloud/abc.txt file should have a d character appended at the third position in the file:


cat /home/bob/kodekloud/abc.txt



Output should be:


abcd