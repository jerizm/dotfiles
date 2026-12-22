# fnm
FNM_PATH="/Users/jerry/.fnm"
if [ -d "$FNM_PATH" ]; then
    export PATH="/Users/jerry/.fnm:$PATH"
    export PATH="/Users/jerry/.npm-global/bin:$PATH"
    eval "$(fnm env --use-on-cd --shell zsh)"
    export NODE_ENV=development
    # usage: get-old-packages-from <node-version>
    get-old-packages-from () { fnm exec --using=$1 npm list -g | grep "├──\|└──" | awk '{gsub(/@[0-9.]+/, "", $2); print $2}' | tr '\n' ' ' | sed 's/ $//' }
    fnm-reinstall-packages-from () { npm install -g $(get-old-packages-from $1) }

    # here, not in auto-update.zsh: that loads first, before fnm puts npx on PATH
    _precondition_skills () { whence npx >/dev/null }
    _upgrade_skills () { timeout 300 npx -y skills update -g -y </dev/null }
    _update_check ~/.skills-update ${UPDATE_SKILLS_SECONDS:-43200} /tmp/.skills-update.lock _precondition_skills _upgrade_skills
fi
