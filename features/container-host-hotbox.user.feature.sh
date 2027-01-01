. hotbox-use-shell.sh


user="$(hotbox-current-user)"


heading "Adding /host-hotbox to path"
cd $HOME
echo_on
rm -f .profile.d/??-container-host-hotbox.sh
echo 'PATH="/host-hotbox:$PATH"' >.profile.d/50-container-host-hotbox.sh
echo_off
