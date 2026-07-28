#!/usr/bin/env bash

##app.js need to chame the value for below 25 number line 
##         <body style="background-color: #000000; color: #FFFFFF;">
##           <h1>${fileName}</h1

# Check if exactly one command line argument is passed
if [[ $# -ne 1 ]]; then
    echo "Error: Git project not specified or too many arguments"
    exit 1
fi

project=${1}
project_dir="$(basename "${project}" .git)"

clone_project() {
    if [[ ! -d "${project_dir}" ]]; then
        git clone ${1}
    fi
}

clone_project "${project}"

# Change to the project directory
cd "${project_dir}"

# Install the project dependencies
npm install

# Replace all occurrences of pdf string with txt string
sed -i 's/pdf/txt/g' app.js

# Replace the occurrence of the #000000 color with #FFFFFF
sed -i '25s/000000/FFFFFF/' app.js

# Replace just the second occurrence of the #FFFFFF color with #000000 to complete the swap.
sed -i '25s/FFFFFF/000000/2' app.js

# Run the application
node app.js