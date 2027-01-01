. hotbox-use-shell.sh
. hotbox-use-state.sh

if [ ! -d $HOTBOX_STATE/npm-shared-cache ] ; then
    heading "Creating npm shared cache"
    echo_on
    mkdir -p $HOTBOX_STATE/npm-shared-cache
    echo_off
fi
