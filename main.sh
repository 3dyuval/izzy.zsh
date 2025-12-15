#!/bin/zsh
_init() {
  if ! command -v gum &>/dev/null; then
    echo "Please install gum"
    exit 1
  fi

  if ! command -v claude &>/dev/null; then
    echo "Cannot find claude"
    exit 1
  fi
}

# STEP_CHOICES: {CMD}
# Given the complexity of the subject , give the user 2 or more choices as as arrany
# usage: CARD=$(gum choose --height 15 {{A,K,Q,J},{10..2}}" "{♠,♥,♣,♦})
_choice() {
  claude -p "STEP_CHOICES: \"${1}\" "
}

_izzy() {
  local CMD="$1"
  if gum confirm "Choose $CMD?"; then #

    # STEP_CHOICES

    gum spin -- sleep 5
    local choices
    choices=("${(@f)$(_choice)}")  # (@f) splits by newlines (zsh)
    local choice
    choice=$(gum choose "${choices}")

    if [[ -n ${choice} ]]; then
      echo "${choice} is a good choice. Next step is still in progress."
    fi

  fi
  return 0
}

_init
_izzy "$@"
