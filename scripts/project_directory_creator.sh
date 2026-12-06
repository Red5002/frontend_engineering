#!/bin/bash

shopt -s extglob

if [[ $# -eq 0 ]]; then
   printf 'missing argument\n' >&2
   exit 1
fi

if [[ $# -gt 1 ]]; then
    printf 'multiple arguments detected please enter just one\n' >&2
    exit 1
fi

project_name="$1"




name="${project_name%"${project_name##*[![:space:]]}"}"
name="${name#"${name%%[![:space:]]*}"}"

if [[ -z "$name" ]]; then
    printf 'Invalid name\n' >&2
    exit 1
fi

modified_name="${name//+([[:space:]])/_}"


if [[ "$modified_name" == *"/"* || \
      "$modified_name" == "." || \
      "$modified_name" == ".." || \
      "$modified_name" == *[!a-zA-Z0-9_.-]* ]]; then

    printf 'Invalid project name: use a single directory name.\n' >&2
    exit 1
fi

if [[ -L "$modified_name" ]]; then
    printf 'This name already exists as a symbolic link\n' >&2
    exit 1
fi

if [[ -d "$modified_name" ]]; then
    printf 'Directory already exists\n' >&2
    exit 1
fi

if [[ -e "$modified_name" ]]; then
    printf 'File name already exists\n' >&2
    exit 1
fi

if  mkdir -- "$modified_name"; then
    printf 'Successfully created %s\n' "${modified_name}"
    exit 0
else
    printf 'Failed to create directory\n' >&2
    exit 1

fi
