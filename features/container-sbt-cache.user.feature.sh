. hotbox-use-shell.sh
. hotbox-use-state.sh

heading "Linking sbt cache to hotbox state"
echo_on
cd $HOME
rm -rf .sbt
mkdir -p $HOTBOX_STATE/sbt-cache
ln -s $HOTBOX_STATE/sbt-cache .sbt
echo_off
