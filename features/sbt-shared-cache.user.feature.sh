. hotbox-use-shell.sh
. hotbox-use-state.sh

echo_on
mkdir -p $HOTBOX_STATE/sbt-shared-cache
cd $HOME
rm -rf .sbt
ln -s $HOTBOX_STATE/sbt-shared-cache .sbt
echo_off
