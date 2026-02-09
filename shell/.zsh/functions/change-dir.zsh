function _get_cache_age() {
    local cache_file=$1
    local cache_mod_time=$(stat -f "%m" "$cache_file" 2>/dev/null || echo 0)
    local current_time=$(date +%s)
    echo $(( current_time - cache_mod_time ))
}

function _format_expiry_time() {
    local seconds=$1
    printf '%dh %dm' $(($seconds/3600)) $(($seconds%3600/60))
}

function change-current-directory() {
    local cache_dir="${XDG_CACHE_HOME:-$HOME/.cache}/luishau/zsh"
    local cache_file="$cache_dir/change-currrent-directory.txt"
    local cache_expiry=86400  # 24 hours in seconds
    mkdir -p "$cache_dir"
    local cache_age=$(_get_cache_age "$cache_file")
    local expires_in=$(( cache_expiry - cache_age ))
    local _options
    if [[ -f "$cache_file" ]] && [[ "$expires_in" -gt 0 ]]; then
        local friendly_time=$(_format_expiry_time "$expires_in")
        echo "[INFO] using cache [expires in $friendly_time] (ctrl-r to invalidate cache)"
        _options=$(cat "$cache_file")
    else
        echo '[INFO] cache is stale'
        _options=$(fd \
            --type directory \
            --no-ignore \
            --hidden \
            --exclude '{plugged,.config,.local,.venv*,node_modules,.terraform,.cache}' \
            '^\.git$' /Users/luishau/Workspace
        )
        echo "$_options" > "$cache_file"
    fi
    local selected=$( \
        echo "$_options" | \
        sed -E 's#/\.git##g' | \
        fzf --bind "ctrl-r:execute(rm $cache_file)+abort"
    )
    [[ -n "$selected" ]] && cd "$selected"
    zle accept-line
}

zle -N change-current-directory
bindkey -M emacs '^G' change-current-directory
