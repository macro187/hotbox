. hotbox-use-shell.sh
. hotbox-use-state.sh

distro="$(hotbox-current-distro)"
case $distro in

    alpine)
        echo_on
        mkdir -p $HOTBOX_STATE/alpine-package-shared-cache
        rm -rf /etc/apk/cache
        ln -s $HOTBOX_STATE/alpine-package-shared-cache /etc/apk/cache
        echo_off
        ;;

    ubuntu)
        echo_on
        mkdir -p $HOTBOX_STATE/ubuntu-package-shared-cache
        rm -rf /var/cache/apt
        ln -s $HOTBOX_STATE/ubuntu-package-shared-cache /var/cache/apt
        rm -f /etc/apt/apt.conf.d/docker-clean
        {
            echo 'APT::Keep-Downloaded-Packages "true";'
            echo 'Binary::apt::APT::Keep-Downloaded-Packages "true";'
        } >/etc/apt/apt.conf.d/hotbox-keep-packages
        echo_off
        ;;

    void)
        echo_on
        mkdir -p $HOTBOX_STATE/void-package-shared-cache
        rm -rf /var/cache/xbps
        ln -s $HOTBOX_STATE/void-package-shared-cache /var/cache/xbps
        echo_off
        ;;

    *)
        warn "Don't know how to cache packages on $distro os"
        ;;

esac
