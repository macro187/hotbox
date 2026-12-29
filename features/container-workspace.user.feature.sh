. hotbox-use-shell.sh


user="$(hotbox-current-user)"


echo_on
doas mkdir -p /workspace
doas chown $user:$user /workspace
doas chmod 755 /workspace
echo_off
