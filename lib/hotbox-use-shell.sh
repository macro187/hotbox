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
