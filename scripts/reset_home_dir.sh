#!/bin/bash

# Get the home directory of the current user
HOME_DIR="$HOME"

# Define the list of files and directories to exclude from deletion
EXCLUDES=(
    ".bash_logout"
    ".bashrc"
    ".profile"
    ".vscode"
    ".vscode-server"
    ".wget-hsts"
)

# Path to the template files (adjust as necessary)
TEMPLATE_DIR="/etc/skel"

# Import .bashrc, .profile, and .bash_logout from the template directory to the home directory
for file in ".bashrc" ".profile" ".bash_logout"; do
    if [ -f "$TEMPLATE_DIR/$file" ]; then
        echo "Importing $file from $TEMPLATE_DIR to $HOME_DIR"
        cp -f "$TEMPLATE_DIR/$file" "$HOME_DIR/"
    else
        echo "$file does not exist in $TEMPLATE_DIR"
    fi
done

# Convert the list to a format suitable for 'find' (e.g., -name ".bashrc" -o -name ".profile" ...)
EXCLUDES_FIND=$(printf ' -name %s -o' "${EXCLUDES[@]}" | sed 's/ -o$//')

# Find all files and directories in the home directory (non-recursive) that are not in the EXCLUDES list
FILES_TO_DELETE=$(find "$HOME_DIR" -mindepth 1 -maxdepth 1 ! \( $EXCLUDES_FIND \))

# Check if there are files to delete
if [ -z "$FILES_TO_DELETE" ]; then
    echo "No files or directories to delete."
else
    echo "Deleting the following files and directories (non-recursive):"
    echo "$FILES_TO_DELETE"

    # Delete the files and directories
    echo "$FILES_TO_DELETE" | xargs rm -rf
    echo "Deletion complete."
fi