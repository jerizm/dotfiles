[[ -r ${0:A:h}/worktree-aliases/worktree.sh ]] && source ${0:A:h}/worktree-aliases/worktree.sh

# Check out an existing branch (local, or origin/<branch>) in a new worktree and cd into it.
#   wtco feat/new-parser  → $WT_DIR/feat-new-parser
wtco() {
  [ -z "${1:-}" ] && { echo "Usage: wtco <branch>"; return 1; }
  local dir="${WT_DIR:-..}/${1//\//-}"
  git worktree add "$dir" "$1" && cd "$dir"
}
