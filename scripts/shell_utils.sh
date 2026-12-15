#!/usr/bin/env bash

# ==========================================
# Frontend Engineering - Bash Utility Toolkit
# Description: Reusable development utilities
# ==========================================

if [[ ${FRONTEND_UTILS_LOADED+x} ]]; then
    return 0
fi
FRONTEND_UTILS_LOADED=1

mkcd_pro() {

    if [[ $# -ne 1 ]]; then
       printf '%s\n' "Exactly one directory argument is required" >&2
       return 1
    fi

    local target="$1"

    if ! mkdir -p -- "$target"; then
       printf '%s\n' "failed to create directory $target" >&2
       return 1
    fi

    if ! cd -- "$target"; then
       printf '%s\n' "failed to change directory to $target verify directory name" >&2
       return 1
    fi
}

require_command() {
    if [[ $# -ne 1 ]]; then
      printf '%s\n' "Exactly one argument is required" >&2
      return 1
    fi

    local arg="$1"

    if ! type -P "$arg" >/dev/null; then
      printf '%s\n' "$arg cannot be found in PATH" >&2
      return 1
    fi
}

git_info() {
    local git_branch
    local working_tree_status
    local latest_commit

    if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        printf '%s\n' "Not inside a Git repository" >&2
        return 1
    fi


    if ! git_branch=$(git branch --show-current); then
        printf '%s\n' "Failed to retrieve git branches">&2
        return 1
    fi

    if [[ -z $git_branch ]]; then
        git_branch="Detached HEAD"
    fi

    if ! working_tree_status=$(git status --short); then
        printf '%s\n' "Failed to working tree status">&2
        return 1
    fi

    if [[ -z $working_tree_status ]]; then
        working_tree_status="Clean"
    fi

    if git rev-parse --verify HEAD >/dev/null 2>&1; then
        if ! latest_commit=$(git log -1 --oneline); then
            printf '%s\n' "Unable to retrieve latest commit" >&2
            return 1
        fi
    elif git symbolic-ref -q HEAD >/dev/null 2>&1; then
        latest_commit="No commits yet"
    else
        printf '%s\n' "Unable to resolve HEAD" >&2
        return 1
    fi

    printf 'Git Branch: %s\n' "$git_branch"
    printf 'Working Tree Status: %s\n' "$working_tree_status"
    printf 'Latest Commit: %s\n' "$latest_commit"
}
