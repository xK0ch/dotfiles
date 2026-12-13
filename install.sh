#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

to_lowercase() {
  printf '%s' "$1" | tr '[:upper:]' '[:lower:]'
}

install_file() {
  local src="$1"
  local dest="$2"

  if [[ ! -f "$src" ]]; then
    echo "  SKIP (source missing): $src"
    return
  fi

  mkdir -p "$(dirname "$dest")"
  cp "$src" "$dest"
  echo "  installed           $src"
  echo "                  ->  $dest"
}

replace_directory() {
  local src="$1"
  local dest="$2"

  if [[ ! -d "$src" ]]; then
    echo "  SKIP (source missing): $src"
    return
  fi

  rm -rf "$dest"
  mkdir -p "$dest"
  cp -R "$src/." "$dest/"
  echo "  replaced            $dest"
  echo "                  <-  $src/"
}

install_claude() {
  local claude_dir="$HOME/.claude"

  echo "==> Installing Claude config"
  install_file "claude/CLAUDE.md" "$claude_dir/CLAUDE.md"
  install_file "claude/settings.json" "$claude_dir/settings.json"
  install_file "claude/.ponytail-band" "$claude_dir/.ponytail-band"
  replace_directory "claude/skills" "$claude_dir/skills"
}

install_arch() {
  echo "==> Running Arch setup"
  bash arch/setup.sh
}

echo "Which components do you want to install?"
echo
echo "  1) claude  - Claude Code config (claude/CLAUDE.md, claude/settings.json, claude/.ponytail-band, claude/skills/)"
echo "  2) arch    - Arch Linux packages & services (arch/setup.sh)"
echo
read -r -p "Select (e.g. '1', '2', '1 2', or 'a' for all): " -a choices

want_claude=false
want_arch=false

if [[ -z "${choices[*]:-}" ]]; then
  echo "Nothing selected. Exiting."
  exit 0
fi

for choice in "${choices[@]}"; do
  case "$(to_lowercase "$choice")" in
    1|claude)  want_claude=true ;;
    2|arch)    want_arch=true ;;
    a|all)     want_claude=true; want_arch=true ;;
    *)         echo "  Ignoring unknown selection: $choice" ;;
  esac
done

if ! $want_claude && ! $want_arch; then
  echo "Nothing selected. Exiting."
  exit 0
fi

echo
if $want_claude; then install_claude; fi
if $want_arch; then install_arch; fi

echo
echo "Done."
