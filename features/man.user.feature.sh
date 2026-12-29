. hotbox-use-shell.sh


case $(hotbox-current-distro) in

    alpine)
        echo_on
        doas apk add mandoc mandoc-doc man-pages man-pages-posix
        echo_off
        ;;

    ubuntu)
        echo_on
        doas env DEBIAN_FRONTEND=noninteractive apt install -y --no-install-recommends man manpages-posix
        echo_off
        ;;

    *)
        echo "Don't know how to set up man pages on $(hotbox-current-distro) os"
        ;;
esac
