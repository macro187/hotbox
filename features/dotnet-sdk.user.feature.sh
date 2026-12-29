. hotbox-use-shell.sh


if ! which dotnet >/dev/null ; then
    case $(hotbox-current-distro) in

        alpine)
            echo_on
            doas apk add dotnet10-sdk
            echo_off
            ;;

        ubuntu)
            echo_on
            doas env DEBIAN_FRONTEND=noninteractive \
                apt install -y --no-install-recommends dotnet-sdk-10.0
            echo_off
            ;;

        *)
            die "Don't know how to install .NET SDK on $(hotbox-current-distro) os"
            ;;
    esac
fi


info "Shutting up dotnet welcome message"
echo_on
dotnet help 2>&1 >/dev/null
echo_off


info "Writing .profile.d/50-dotnet-roll-forward.sh"
echo_on
rm -f .profile.d/??-dotnet-roll-forward.sh
cat << 'EOF' >.profile.d/50-dotnet-roll-forward.sh
    # Always run on the latest installed .NET framework
    export DOTNET_ROLL_FORWARD="LatestMajor"
EOF
echo_off
