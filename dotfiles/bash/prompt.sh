# Minimal monochrome bash prompt with git branch
__monochrome_prompt() {
    local exit_code=$?
    local branch=""
    if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
        [ -n "$branch" ] && branch=" \[\033[38;5;244m\](${branch})\[\033[0m\]"
    fi

    local symbol="\[\033[97m\]\$\[\033[0m\]"
    if [ "$exit_code" -ne 0 ]; then
        symbol="\[\033[31m\]\$\[\033[0m\]"
    fi

    PS1="\[\033[1;97m\]\w\[\033[0m\]${branch} ${symbol} "
}

PROMPT_COMMAND="__monochrome_prompt"
