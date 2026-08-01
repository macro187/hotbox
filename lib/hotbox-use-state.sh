[ "${__hotbox_use_state:-}" ] && return 0 || __hotbox_use_state=1

HOTBOX_STATE="$(hotbox-state-init)"
export HOTBOX_STATE

