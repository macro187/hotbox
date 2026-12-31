. hotbox-use-shell.sh

user="$(hotbox-current-user)"

install_dockerd() {
    if [ -S /var/run/docker.sock ] ; then
        info "dockerd already running on /var/run/docker.sock, no need to install"
        return 0
    fi

    if which dockerd >/dev/null 2>&1 ; then
        info "dockerd command already present, no need to install"
        return 0
    fi

    case $(hotbox-current-distro) in

        alpine)
            echo_on
            doas apk add docker-engine docker-openrc
            echo_off
            if which rc-update >/dev/null 2>&1 ; then
                echo_on
                doas rc-update add docker default
                echo_off
            fi
            if which service >/dev/null 2>&1 ; then
                echo_on
                doas service docker start
                echo_off
            fi
            ;;

        void)
            echo_on
            doas xbps-install -y moby
            doas ln -s /etc/sv/docker /etc/runit/runsvdir/default
            echo_off
            ;;

        *)
            die "Don't know how to install Docker daemon on $(hotbox-current-distro) os"
            ;;
    esac
}
install_dockerd


add_user_to_docker_group() {
    heading "Adding user to docker group"

    if which addgroup >/dev/null 2>&1 ; then
        echo_on
        doas addgroup $user docker
        echo_off
    elif which usermod >/dev/null 2>&1 ; then
        echo_on
        doas usermod -a -G docker $user
        echo_off
    else
        die "Neither addgroup nor usermod are present"
    fi
}
add_user_to_docker_group
