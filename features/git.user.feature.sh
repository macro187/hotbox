. hotbox-use-shell.sh


if ! which git >/dev/null ; then
    case $(hotbox-current-distro) in

        alpine)
            echo_on
            doas apk add git git-doc
            echo_off
            ;;

        ubuntu)
            echo_on
            doas env DEBIAN_FRONTEND=noninteractive apt install -y git
            echo_off
            ;;

        void)
            echo_on
            doas xbps-install -y git
            echo_off
            ;;

        *)
            die "Don't know how to install git on $(hotbox-current-distro) os"
            ;;
    esac
fi


cd $HOME


#
# Make sure there's a .gitconfig
#
if ! [ -f .gitconfig ] ; then
    info "No .gitconfig found, creating"
    touch .gitconfig
fi


#
# Use totally insecure "store" credential store on Linux
#
if [ "$(uname)" = "Linux" ] ; then
    info "On Linux, using INSECURE store credential helper"
    echo_on
    git config --global credential.helper store
    echo_off
fi
