[ "${__hotbox_use_sources:-}" ] && return 0 || __hotbox_use_sources=1

. hotbox-use-txn.sh

HOTBOX_SOURCES="$(hotbox-sources-init)"
export HOTBOX_SOURCES
