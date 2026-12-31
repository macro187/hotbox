. hotbox-use-shell.sh


heading "Passing HOTBOX_HOST_DOCKER_GID into container"
docker_gid="$(getent group docker | cut -d: -f3 || checkpipe)"
[ "$docker_gid" ] || die "docker group not found on host"
echo --env HOTBOX_HOST_DOCKER_GID=$docker_gid


heading "Mounting /var/run/docker.sock into container"
[ -S /var/run/docker.sock ] || die "dockerd /var/run/docker.sock not found"
echo --volume /var/run/docker.sock:/var/run/docker.sock
