[ ! "${__hotbox_spec:-}" ] || return 0 ; __hotbox_spec=1


. hotbox-use-shell.sh


include() {
    echo include:$1
}


baseimage() {
    echo baseimage:$1
}


shell() {
    echo shell:$1
}


shellarg() {
    echo shellarg:$1
}


feature() {
    echo feature:$1
}
