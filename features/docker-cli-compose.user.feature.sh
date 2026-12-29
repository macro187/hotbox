. hotbox-use-shell.sh


if ! docker compose version >/dev/null 2>&1 ; then
    case $(hotbox-current-distro) in

        alpine)
            echo_on
            doas apk add docker-cli-compose
            echo_off
            ;;

        ubuntu)
            echo_on
            doas env DEBIAN_FRONTEND=noninteractive \
                apt install -y --no-install-recommends docker-compose-v2
            echo_off
            ;;

        void)
            echo_on
            doas xbps-install -y docker-compose
            echo_off
            ;;

        *)
            die "Don't know how to install Docker Compose on $(hotbox-current-distro) os"
            ;;
    esac
fi

