. hotbox-use-shell.sh


if [ -f $HOME/.git-credentials ] ; then
    echo --volume $HOME/.git-credentials:/home/$(hotbox-current-user)/.git-credentials
fi
