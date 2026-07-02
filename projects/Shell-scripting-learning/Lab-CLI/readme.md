## added below task in the script

 1. we've added the ${project} variable equals to a command line argument with positional parameter of 1, let’s have the script use this variable. Execute the script and try to pass https://github.com/kodekloudhub/solar-system-9.git as the first command line argument to the script and modify the script in a way so that you need not to hard code https://github.com/kodekloudhub/solar-system-9.git value within the script.

 2. fix a potential issue in our Project.
Try running the script twice while passing https://github.com/kodekloudhub/solar-system-9.git as the first command line argument.
it must show an error during second run (or probably at first run), to fix the issue, let’s use a technique that checks if a directory already exists. We will check if the ${project_dir} directory is already present before trying a git clone.

3. make the command line argument ${2} to work.
This version of the script will be able to count the files on different branches of the same repo.
git checkout command needs to be executed from within the repo. So to make this work, follow below steps:
Update the clone_project function to add below commands after the clone command
