#!/bin/bash

# Git Bash (Windows) replacements for the Linux-only aliases, loaded after aliases.sh

alias k="taskkill //F //IM"  # k node.exe (kills every process with this name)
alias psg="ps -efW | grep -i"  # -W: include Windows processes
alias n="netstat -ano"
alias ng="netstat -ano | grep"
function np() { netstat -ano | grep -E ":${1}[[:space:]]" ; }  # last column: PID
alias i="ipconfig"
alias p="python"
alias a="source venv/Scripts/activate"
