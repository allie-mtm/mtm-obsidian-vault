# Obsidian system & command logger — lives in the vault so it syncs to all my Macs.
# Each Mac's ~/.zshrc sources this file. To set up a new Mac, add this line to ~/.zshrc:
#   source "$HOME/Desktop/MTM Trailers/_Meta/obsidian-logger.zsh"

export OBSIDIAN_CMDLOG="$HOME/Desktop/MTM Trailers/_Meta/System & Command Log.md"

logcmd() {
  # Usage: logcmd "<command>" "<why / context>"
  local cmd="$1" why="$2"
  if [[ -z "$cmd" ]]; then
    print -u2 'usage: logcmd "<command>" "<why/context>"'
    return 1
  fi
  if [[ ! -f "$OBSIDIAN_CMDLOG" ]]; then
    print -u2 "logcmd: log file not found: $OBSIDIAN_CMDLOG"
    return 1
  fi
  local ts machine dir
  ts="$(date '+%Y-%m-%d %H:%M')"
  machine="$(scutil --get ComputerName 2>/dev/null || hostname -s)"
  dir="${PWD/#$HOME/~}"
  {
    printf '\n## %s — %s\n' "$ts" "$machine"
    printf '**Where:** `%s`  \n' "$dir"
    printf '**Why:** %s\n\n' "${why:-_(no note added)_}"
    printf '```\n%s\n```\n' "$cmd"
  } >> "$OBSIDIAN_CMDLOG"
  print "📓 logged to Obsidian: $cmd"
}

logthat() {
  # Logs the command you JUST ran, plus a note.  Usage: logthat "<why / context>"
  local cmd
  cmd="$(fc -ln -1 | sed 's/^[[:space:]]*//')"
  logcmd "$cmd" "$1"
}
