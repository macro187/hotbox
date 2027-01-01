. hotbox-use-shell.sh
. hotbox-use-state.sh

echo_on
mkdir -p $HOTBOX_STATE/npm-shared-cache
cd $HOME
rm -rf .npm
ln -s $HOTBOX_STATE/npm-shared-cache .npm
echo_off
