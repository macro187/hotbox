. hotbox-use-shell.sh
. hotbox-use-state.sh

if [ ! -d $HOTBOX_STATE/sbt-shared-cache ] ; then
    heading "Creating sbt shared cache"
    echo_on
    mkdir -p $HOTBOX_STATE/sbt-shared-cache
    echo_off
fi
