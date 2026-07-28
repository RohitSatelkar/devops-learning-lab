#!/usr/bin/env bash

fixed_book="/usr/local/books/$(basename "${1}")"

line_number="${2}"

add_linebreak() {
    local -r input="${1}"
    local -r line_number="${2}"
    sed -i "${line_number}i\\
    " "${input}"
}

add_linebreak "${fixed_book}" "${line_number}"