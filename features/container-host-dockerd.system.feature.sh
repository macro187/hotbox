. hotbox-use-shell.sh


[ "${HOTBOX_USER:-}" ] || die "HOTBOX_USER not set"
[ "${HOTBOX_HOST_DOCKER_GID:-}" ] || die "HOTBOX_HOST_DOCKER_GID not set"


add_docker_group() {
    heading "Recreating host docker group in container"

    existing_group="$(getent group $HOTBOX_HOST_DOCKER_GID | cut -d: -f1 || checkpipe)"
    if [ "$existing_group" = "docker" ] ; then
        info "docker group already exists in container with GID $HOTBOX_HOST_DOCKER_GID, nothing to do"
        return 0
    fi

    if [ "$existing_group" ] ; then
        die "HOTBOX_HOST_DOCKER_GID $HOTBOX_HOST_DOCKER_GID already in use in container by group $existing_group"
    fi

    if which addgroup >/dev/null 2>&1 ; then
        echo_on
        addgroup --gid $HOTBOX_HOST_DOCKER_GID docker
        echo_off
    elif which groupadd >/dev/null 2>&1 ; then
        echo_on
        groupadd --gid $HOTBOX_HOST_DOCKER_GID docker
        echo_off
    else
        die "Neither addgroup nor groupadd are present"
    fi
}
add_docker_group


add_user_to_docker_group() {
    heading "Adding user to docker group"

    if which addgroup >/dev/null 2>&1 ; then
        echo_on
        addgroup $HOTBOX_USER docker
        echo_off
    elif which usermod >/dev/null 2>&1 ; then
        echo_on
        usermod -a -G docker $HOTBOX_USER
        echo_off
    else
        die "Neither addgroup nor usermod are present"
    fi
}
add_user_to_docker_group
