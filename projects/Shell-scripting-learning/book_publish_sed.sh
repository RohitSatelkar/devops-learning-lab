#!/usr/bin/env bash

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

sed -i 's/pdf/txt/g' app.js

# Run the application
node app.js