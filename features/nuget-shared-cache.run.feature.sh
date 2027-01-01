. hotbox-use-shell.sh
. hotbox-use-state.sh

if ! [ -d $HOTBOX_STATE/nuget-shared-cache ] ; then
    heading "Creating nuget shared cache"
    echo_on
    mkdir -p $HOTBOX_STATE/nuget-shared-cache
    echo_off
fi
