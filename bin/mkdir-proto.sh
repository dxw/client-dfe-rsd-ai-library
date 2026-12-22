#!/usr/bin/env bash

# Exit immediately on unhandled errors, undefined variables, or pipe failures
set -euo pipefail

# Helper to expand a leading '~' to $HOME when typed at a prompt
expand_path() {
    local p="$1"
    printf '%s\n' "${p/#\~/$HOME}"
}

# 1. Locate client-dfe-rsd-ai-library root relative to this script (in ./bin)
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
lib_dir="$(cd "$script_dir/.." && pwd)"
github_src="$lib_dir/.github"

if [[ ! -d "$github_src" ]]; then
    echo "Error: Could not find '.github' folder at '$github_src'." >&2
    exit 1
fi

# 2. Prompt for the new project target directory
default_target="$HOME/Desktop/my-new-proto"
read -r -p "Enter target directory to create [$default_target]: " target_input
target_dir="$(expand_path "${target_input:-$default_target}")"

if [[ -e "$target_dir" ]]; then
    echo "Error: '$target_dir' already exists." >&2
    read -r -p "Continue and use this existing directory? [y/N]: " confirm
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        echo "Aborted."
        exit 0
    fi
else
    mkdir -p "$target_dir"
fi

# 3. Verify required commands exist before making changes
for cmd in git cp; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "Error: Required command '$cmd' is not installed or not in PATH." >&2
        exit 1
    fi
done

# 4. Initialize git and copy .github
cd "$target_dir"

if [[ -d ".git" ]]; then
    echo "Note: Git repository already initialized in '$target_dir', skipping 'git init'."
else
    git init
fi

echo "Copying '$github_src' into '$target_dir'..."
cp -r "$github_src" .

# 5. Open in VS Code (prefers `code` CLI, falls back to macOS `open -a`)
if command -v code >/dev/null 2>&1; then
    code .
elif [[ -d "/Applications/Visual Studio Code.app" ]] && command -v open >/dev/null 2>&1; then
    open -a "Visual Studio Code" "$target_dir"
else
    echo "Note: VS Code not found. Skipping launch."
    echo "Done! Your project is ready at: $target_dir"
fi
