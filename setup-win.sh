#! /bin/bash

cat <<EOT

# # # # # # # # # # # # # # # # # # # # # # # #
#      INSTALL BASHORTCUT ALIASES (WINDOWS)   #
# # # # # # # # # # # # # # # # # # # # # # # #

EOT

[[ ! "${OSTYPE}" =~ ^(msys|cygwin) ]] && echo "This script is for Git Bash on Windows, use setup.sh on Linux." && exit 1

SETUPPATH=$(cd -P -- "$(dirname -- "${0}")" && pwd -P)
BSHT_DIR="${SETUPPATH}/bsht"
[ ! -f "${BSHT_DIR}/aliases.sh" ] && echo "File ${BSHT_DIR}/aliases.sh DOES NOT exists." && exit 1

BASHRC="${HOME}/.bashrc"

# Git Bash opens login shells: bash reads only the first of these files that exists
LOGINRC="${HOME}/.bash_profile"
for file in "${HOME}/.bash_profile" "${HOME}/.bash_login" "${HOME}/.profile"; do
    [ -f "${file}" ] && LOGINRC="${file}" && break
done

read -p "Install the BSHT aliases in ${BASHRC} (y/n)? " -r REPLY
[[ ! ${REPLY} =~ ^[Yy]$ ]] && exit 0

# Append stdin to a file, after saving a copy of it
append() {
    if [ -s "${1}" ]; then
        cp -p "${1}" "${1}.bsht.bak" || exit 1
        echo "=> backup: ${1}.bsht.bak"
        echo >> "${1}"
    fi
    cat >> "${1}" || exit 1
    echo "=> updated: ${1}"
}

########################################
# .bashrc
########################################

if grep -qs '^#@@$' "${BASHRC}"; then
    echo "=> already installed in ${BASHRC} (run cleanup-win.sh first to reinstall)"
else
    # tr: the files may have been checked out with Windows line endings
    append "${BASHRC}" <<EOT
#@@
# BSHT aliases (Git Bash)
export HISTTIMEFORMAT="%d/%m/%y %T "
export BASHORTCUT_BSHT_DIR=$(printf '%q' "${BSHT_DIR}")
for bsht_file in aliases.sh aliases-win.sh; do
    if [ -f "\${BASHORTCUT_BSHT_DIR}/\${bsht_file}" ]; then
        . <(tr -d '\r' < "\${BASHORTCUT_BSHT_DIR}/\${bsht_file}")
    fi
done
unset bsht_file
#@@@
EOT
fi

########################################
# Login file
########################################

if grep -qs 'bashrc' "${LOGINRC}"; then
    echo "=> ${LOGINRC} already loads .bashrc"
else
    append "${LOGINRC}" <<'EOT'
#@@
[ -f ~/.bashrc ] && . ~/.bashrc
#@@@
EOT
fi

echo "Nice! Open a new Git Bash terminal."
