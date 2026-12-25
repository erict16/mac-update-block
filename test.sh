#!/bin/bash
set -eu
cd "$(dirname "$0")"
source ./mac-update-block
sw_vers() { echo "$os"; }
defaults() {
    if [ "$stored" = absent ]; then echo "does not exist" >&2; return 1; fi
    echo "$stored"
}
sudo() {
    case "$*" in
        "defaults write $domain CatalogURL -string $legacy") stored=$legacy ;;
        "defaults delete $domain CatalogURL") stored=absent ;;
        *) exit 99 ;;
    esac
}
reject() {
    local rc=0
    (main "$@") 2>/dev/null || rc=$?
    [ "$rc" = 1 ]
}
os=26.0
stored=$legacy
main status
reject block
main restore
[ "$stored" = absent ]
main restore
os=10.15.7
stored=other
reject block
reject restore
stored=absent
main block
[ "$stored" = "$legacy" ]
main block
main restore
[ "$stored" = absent ]
reject unknown
echo 'Tests passed'
