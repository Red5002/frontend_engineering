#!/usr/bin/env bash

shopt -s extglob

if [[ $# -ne 1 ]]; then
    printf 'Usage: %s "Project Name"\n' "$0" >&2
    printf 'Exactly one project name is required.\n' >&2
    exit 1
fi



name=$1

project_name="${name%"${name##*[![:space:]]}"}"
project_name="${project_name#"${project_name%%[![:space:]]*}"}"

if [[ -z $project_name ]]; then
    printf '%s\n' "no whitespaces as project name" >&2
    exit 1
fi

modified_name="${project_name//+([[:space:]])/_}"

if [[ "$modified_name" == *"/"* || \
      "$modified_name" == "." || \
      "$modified_name" == ".." || \
      "$modified_name" == *[!a-zA-Z0-9_.-]* ]]; then

    printf 'Invalid project name: use a single directory name.\n' >&2
    exit 1
fi

project_path="$PWD/$modified_name"

if ! mkdir -- "$project_path"; then
    printf 'Could not create project directory\n' >&2
    exit 1
fi

if ! mkdir -- "$project_path/src" \
              "$project_path/tests" \
              "$project_path/docs"; then

    rmdir -- "$project_path/src" \
             "$project_path/tests" \
             "$project_path/docs" \
             "$project_path" 2>/dev/null || true

    printf 'Project initialization failed\n' >&2
    exit 1
fi

printf 'Project initialized successfully!\n'
printf 'Location: %s\n' "$project_path"

