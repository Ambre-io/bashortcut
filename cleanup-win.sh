#! /bin/bash

cat <<EOT

# # # # # # # # # # # # # # # # # # # # # #
#       CLEANUP WINDOWS BASHORTCUT          #
# # # # # # # # # # # # # # # # # # # # # #

EOT

[[ ! "${OSTYPE}" =~ ^(msys|cygwin) ]] && echo "This script is for Git Bash on Windows, use cleanup.sh on Linux." && exit 1

read -p "Are you sure to clean BASHORTCUT (y/n)? " -r REPLY
[[ ! ${REPLY} =~ ^[Yy]$ ]] && exit 0

for file in "${HOME}/.bashrc" "${HOME}/.bash_profile" "${HOME}/.bash_login" "${HOME}/.profile"; do
    grep -qs '^#@@$' "${file}" || continue

    # Without the end marker, sed would delete everything up to the end of the file
    if ! grep -q '^#@@@$' "${file}"; then
        echo "=> skipped: ${file} (end marker #@@@ is missing, edit it by hand)"
        continue
    fi

    content=$(sed '/^#@@$/,/^#@@@$/d' "${file}") || exit 1
    if [ -z "${content}" ]; then
        rm -f "${file}"
        echo "=> removed: ${file} (nothing else in it)"
    else
        cp -p "${file}" "${file}.bsht.bak" || exit 1
        printf '%s\n' "${content}" > "${file}"
        echo "=> cleaned: ${file} (backup: ${file}.bsht.bak)"
    fi
done

echo "Done! Open a new Git Bash terminal."
