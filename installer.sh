#!/usr/bin/env bash

system=$(source /etc/os-release; echo "$ID")

ignored_scripts=(
	blesh
)

dry_run=false

is_ignored() {
    local script="$1"

    for ignored in "${ignored_scripts[@]}"; do
        [[ "$script" == "$ignored" ]] && return 0
    done

    return 1
}

run_script() {
    local script="$1"
    local action="$2"
    local path

    if [ -f "bin/system/$script.sh" ]; then
        path="bin/system/$script.sh"
    elif [ -f "bin/config/$script.sh" ]; then
        path="bin/config/$script.sh"
    else
        echo "[ERROR] $script not found" >&2
        return 1
    fi

    if [ "$dry_run" = true ]; then
        echo "[DRY RUN] [${action^^}] $path"
        return 0
    fi

    echo "[${action^^}] $path"
    source "$path" "$action" || return 1
}

run_configs() {
    local action="$1"
    local script name

    for script in bin/config/*.sh; do
        [ -f "$script" ] || continue

        name="${script##*/}"
        name="${name%.sh}"

        if is_ignored "$name"; then
            echo "[SKIP] $script (ignored)"
            continue
        fi

        if [ "$dry_run" = true ]; then
            echo "[DRY RUN] [${action^^}] $script"
            continue
        fi

        echo "[${action^^}] $script"
        source "$script" "$action" || return 1
    done
}

cleanup() {
    local path="$HOME/.local"

    [ -d "$path" ] || return 0

    if [ "$dry_run" = true ]; then
        find "$path" -type d -empty -print
    else
        find "$path" -type d -empty -print -delete
    fi
}

run_action() {
    local action="$1"

    run_script "$system" "$action" || return 1
    run_configs "$action" || return 1

    if [ "$action" = "uninstall" ]; then
        cleanup || return 1
    fi
}

args=()

for arg in "$@"; do
    if [ "$arg" = "--dry-run" ]; then
        dry_run=true
    else
        args+=("$arg")
    fi
done

set -- "${args[@]}"

if [ "$#" -gt 0 ]; then
    if [[ "$1" != "install" && "$1" != "init" && "$1" != "uninstall" ]]; then
        for script in "$@"; do
            run_script "$script" install || exit 1
        done

        for script in "$@"; do
            run_script "$script" init || exit 1
        done

    elif [ "$#" -gt 1 ]; then
        action="$1"

        for script in "${@:2}"; do
            run_script "$script" "$action" || exit 1
        done

        if [ "$action" = "uninstall" ]; then
            cleanup || exit 1
        fi

    else
        run_action "$1" || exit 1
    fi

else
    run_action install || exit 1
    run_action init || exit 1
fi

if [ "$dry_run" = true ]; then
    echo "[DRY RUN] [INIT] reloading $SHELL"
else
    echo "[INIT] reloading $SHELL"
    exec "$SHELL"
fi
