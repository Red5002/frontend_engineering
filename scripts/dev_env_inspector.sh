#!/bin/bash

project_name="$(basename "$PWD")"
directory="$PWD"
node_version="$(node -v)"

echo "======================================="
echo "DEVELOPMENT ENVIRONMENT REPORT"
echo "======================================="

echo "Project: ${project_name}"
echo "Directory: ${directory}"
if git_branch=$(git branch --show-current); then
   echo "Git branch: ${git_branch}"
else
    echo "Git branch: Not inside a git repository"  
fi

echo "Node version: ${node_version}"

: "${DATABASE_URL:?DATABASE_URL is required}"

echo "Configuration: DATABASE_URL is available"
