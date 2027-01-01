. hotbox-use-shell.sh


heading "Locating cook"

cook="$(which cook || true)"
cook="${cook%/*}"
if [ ! "$cook" ] ; then
    warn "cook not found on PATH, /host-cook will be unavailable in container"
    exit 0
fi

host_cook="$cook"
if hotbox-in-container ; then
    host_cook="$(hotbox-map-container-path $cook)"
    if [ ! "$host_cook" ] ; then
        warn "$cook not bind-mounted from host, /host-cook will be unavailable in container"
        exit 0
    fi
fi

info "Using cook $cook ($host_cook on host)"
echo --volume $host_cook:/host-cook
