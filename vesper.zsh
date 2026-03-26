# Vesper Transient Prompt
# Collapses the previous prompt to just the prompt character after each command.
# Source this file in your .zshrc AFTER starship init.
#
# Toggle: export VESPER_TRANSIENT=0 to disable, 1 to enable (default: 1)

# Default to enabled
: ${VESPER_TRANSIENT:=1}

# Store the last exit code for transient prompt coloring
__vesper_last_exit=0

# ANSI color codes matching the Vesper palette
__vesper_gold=$'\033[1;38;2;212;160;23m'
__vesper_crimson=$'\033[1;38;2;220;20;60m'
__vesper_reset=$'\033[0m'

# Use zle accept-line to rewrite the prompt BEFORE the command runs
__vesper_accept_line() {
    # Skip if transient prompt is disabled
    if [[ "$VESPER_TRANSIENT" != "1" ]]; then
        zle .accept-line
        return
    fi

    local symbol color

    # Determine color based on PREVIOUS command's exit status
    if [[ $__vesper_last_exit -eq 0 ]]; then
        symbol="⊕"
        color="$__vesper_gold"
    else
        symbol="⊗"
        color="$__vesper_crimson"
    fi

    # Get the current command buffer
    local cmd="$BUFFER"

    # Only collapse if there's actually a command (don't collapse empty enters)
    if [[ -n "$cmd" ]]; then
        # Move cursor to start of prompt (3 lines up: blank line from add_newline + instrument panel + input)
        print -n '\e[3A\e[0G\e[0J'

        # Write the collapsed transient prompt
        print -n " ${color}${symbol}${__vesper_reset} ${cmd}"
        print
    fi

    # Accept the line normally
    zle .accept-line
}

__vesper_precmd() {
    __vesper_last_exit=$?
}

zle -N accept-line __vesper_accept_line

precmd_functions+=(__vesper_precmd)
