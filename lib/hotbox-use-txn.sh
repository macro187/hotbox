[ "${__hotbox_use_txn:-}" ] && return 0 || __hotbox_use_txn=1

. hotbox-use-state.sh

HOTBOX_TXN="$(hotbox-txn-begin $$)"
export HOTBOX_TXN

if [ "$(basename "${HOTBOX_TXN:-}")" = "$(uname -n).$$" ] ; then
    trap "hotbox-txn-end $$ ; unset -v HOTBOX_TXN" EXIT
fi
