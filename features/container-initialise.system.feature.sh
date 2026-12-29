. hotbox-use-shell.sh


case $(hotbox-current-distro) in

    alpine)
        ;;

    ubuntu)
        info "Unminimizing Ubuntu"
        echo_on
        env DEBIAN_FRONTEND=noninteractive apt update
        env DEBIAN_FRONTEND=noninteractive apt install -y --no-install-recommends unminimize
        yes | unminimize || checkpipe
        echo_off
        ;;

    void)
        echo_on
        echo 'repository=https://repo-default.voidlinux.org/current' >/etc/xbps.d/00-repository-main.conf
        xbps-install -S
        xbps-install -uy xbps
        xbps-install -S
        xbps-install -uy
        echo_off
        ;;

esac
