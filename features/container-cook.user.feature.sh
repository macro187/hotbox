. hotbox-use-shell.sh


user="$(hotbox-current-user)"


heading "Adding /cook to path"
cd $HOME
echo_on
rm -f .profile.d/??-container-cook.sh
echo 'PATH="/cook:$PATH"' >.profile.d/50-container-cook.sh
echo_off
