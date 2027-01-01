. hotbox-use-shell.sh


user="$(hotbox-current-user)"


heading "Adding /host-cook to path"
cd $HOME
echo_on
rm -f .profile.d/??-container-host-cook.sh
echo 'PATH="/host-cook:$PATH"' >.profile.d/50-container-host-cook.sh
echo_off
