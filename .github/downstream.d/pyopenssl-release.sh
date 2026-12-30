#!/bin/bash -ex

case "${1}" in
    install)
        # seal: the newest pyOpenSSL on PyPI at the 41.0.4 release (2023-09-19) was 23.2.0; the live
        # JSON API now reports a 2026 release that no longer supports cryptography 41.
        VERSION="23.2.0"
        git clone https://github.com/pyca/pyopenssl
        cd pyopenssl
        git checkout "$VERSION"
        pip install -e ".[test]"
        ;;
    run)
        cd pyopenssl
        pytest tests
        ;;
    *)
        exit 1
        ;;
esac
