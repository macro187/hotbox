. hotbox-use-shell.sh


[ "${HOTBOX_USER:-}" ] || die "HOTBOX_USER not set"


case $(hotbox-current-distro) in

    alpine)
        echo_on
        apk add doas
        echo "permit nopass $HOTBOX_USER" >>/etc/doas.d/$HOTBOX_USER.conf
        echo_off
        ;;

    ubuntu)
        echo_on
        DEBIAN_FRONTEND=noninteractive apt install -y --no-install-recommends doas
        echo "permit nopass $HOTBOX_USER" >>/etc/doas.conf
        echo_off
        ;;

    void)
        echo_on
        xbps-install -y opendoas
        echo "permit nopass $HOTBOX_USER" >>/etc/doas.conf
        echo_off
        ;;

    *)
        die "Don't know how to set up doas on $(hotbox-current-distro) os"
        ;;
esac
