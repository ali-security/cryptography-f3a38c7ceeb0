#!/bin/bash -ex

case "${1}" in
    install)
        # seal: pinned to the last mitmproxy commit before the 41.0.4 release (2023-09-19); its
        # HEAD is three years newer and no longer supports this cryptography release.
        git init -q mitmproxy && git -C mitmproxy fetch -q --depth=1 https://github.com/mitmproxy/mitmproxy 37450173a12e4ecb098cc3255b44279fd282d3ad && git -C mitmproxy checkout -q FETCH_HEAD
        cd mitmproxy
        git rev-parse HEAD
        pip install -e ".[dev]"
        ;;
    run)
        cd mitmproxy
        pytest test
        ;;
    *)
        exit 1
        ;;
esac
