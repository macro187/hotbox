. hotbox-use-shell.sh


if ! which javac >/dev/null ; then
    case $(hotbox-current-distro) in

        alpine)
            echo_on
            doas apk add openjdk17@edgecommunity
            echo_off
            ;;

        *)
            die "Don't know how to install JDK on $(hotbox-current-distro) os"
            ;;
    esac
fi
