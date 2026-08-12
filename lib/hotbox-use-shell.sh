[ "${__hotbox_use_shell:-}" ] && return 0 || __hotbox_use_shell=1


alias echo_on="set -x"
alias echo_off="{ set +x ; } 2>/dev/null"
trap "echo_off ; exit 1" INT

alias checkpipe="{ ec=\$? ; [ \$ec -eq 141 ] || (exit \$ec) ; }"

info() {
    echo "$@" >&2
}


warn() {
    info "Warning:" "$@"
}


die() {
    info
    info "Error:" "$@"
    exit 1
}


heading() {
    info
    info "==> $1"
}


current_user() {
    [ "${__current_user:-}" ] || __current_user="$(id -un)"
    echo $__current_user
}


current_uid() {
    [ "${__current_uid:-}" ] || __current_uid="$(id -u)"
    echo $__current_uid
}


current_gid() {
    [ "${__current_gid:-}" ] || __current_gid="$(id -g)"
    echo $__current_gid
}


current_distro() {
    if [ ! "${__current_distro:-}" ] ; then
        if grep -q '^NAME="Alpine Linux"' /etc/os-release ; then
            __current_distro="alpine"
        elif grep -q '^NAME="Ubuntu"' /etc/os-release ; then
            __current_distro="ubuntu"
        elif grep -q '^NAME="[Vv]oid"' /etc/os-release ; then
            __current_distro="void"
        else
            __current_distro="unknown"
        fi
    fi
    echo $__current_distro
}


function_exists() {
    [ "$1" ] || die "Expected <function_name>"
    type "$1" 2>/dev/null | grep -Fq function
}


reverse() {
    local result
    result=""
    for word in "$@" ; do
        result="$word $result"
    done
    echo "$result"
}
