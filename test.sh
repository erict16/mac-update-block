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
for os in 10.15.7 11.0 26.6.2; do
    stored=absent
    main status
    stored=other
    reject block
    reject restore
    stored=absent
    main block
    [ "$stored" = "$legacy" ]
    main block
    main restore
    [ "$stored" = absent ]
    main restore
done
reject unknown
echo 'Tests passed'
