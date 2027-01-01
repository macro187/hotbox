. hotbox-use-shell.sh
. hotbox-use-state.sh

echo_on
mkdir -p $HOTBOX_STATE/nuget-shared-cache
cd $HOME
mkdir -p .nuget
cd .nuget
rm -rf packages
ln -s $HOTBOX_STATE/nuget-shared-cache packages
echo_off
