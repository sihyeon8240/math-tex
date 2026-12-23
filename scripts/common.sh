#!/usr/bin/env bash
# Shared by the local TeX commands.
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
export PATH="$PATH:$HOME/.local/bin"
if ! command -v latexmk >/dev/null; then
  for bin in "$HOME"/.local/texlive/*/bin/*; do
    if [[ -x "$bin/latexmk" ]]; then
      PATH="$bin:$PATH"
    fi
  done
fi

# Accept a directory name or any file inside the book, including the active editor file.
book_dir() {
  local path name
  if [[ $1 == */* ]]; then
    path=$(realpath -e -- "$1") || return 1
    [[ $path == "$root/books/"* ]] || return 1
    name=${path#"$root/books/"}
    name=${name%%/*}
  else
    name=$1
  fi
  [[ $name =~ ^[a-zA-Z0-9][a-zA-Z0-9_-]*$ &&
    ! -L "$root/books/$name" && -f "$root/books/$name/book.tex" ]] || return 1
  printf '%s\n' "$root/books/$name"
}
