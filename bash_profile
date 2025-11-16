#!/bin/bash
# Basic bash profile for macOS
# This file is sourced for login shells

export PATH="/opt/homebrew/bin:$PATH"

# Source .bashrc if it exists (for non-login interactive shells compatibility)
if [ -f ~/.bashrc ]; then
    source ~/.bashrc
fi

# Source .bash_config if it exists (your custom configuration)
if [ -f ~/.bash_config ]; then
    source ~/.bash_config
fi

# Source .bash_local if it exists (your custom configuration)
if [ -f ~/.bash_local ]; then
    source ~/.bash_local
fi

# Basic shell options
set -o vi  # Use vi mode (comment out if you prefer emacs mode)

# History configuration
export HISTSIZE=10000
export HISTFILESIZE=20000
export HISTCONTROL=ignoreboth:erasedups
shopt -s histappend  # Append to history file instead of overwriting


# Check for interactive shell
if [ -n "$PS1" ]; then
    # Only run in interactive shells
    
    # Update window size after each command
    shopt -s checkwinsize
fi

