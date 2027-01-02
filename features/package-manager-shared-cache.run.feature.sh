. hotbox-use-shell.sh
. hotbox-use-state.sh

for distro in alpine ubuntu void ; do
    if ! [ -d $HOTBOX_STATE/$distro-package-shared-cache ] ; then
        heading "Creating $distro package shared cache"
        echo_on
        mkdir -p $HOTBOX_STATE/$distro-package-shared-cache
        echo_off
    fi
done
