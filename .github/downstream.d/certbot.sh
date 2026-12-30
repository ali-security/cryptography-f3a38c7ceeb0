#!/bin/bash -ex

case "${1}" in
    install)
        # seal: pinned to the last certbot commit before the 41.0.4 release (2023-09-19); its
        # HEAD is three years newer and no longer supports this cryptography release.
        git init -q certbot && git -C certbot fetch -q --depth=1 https://github.com/certbot/certbot 23f9dfc655f2492e2d6f2dd00db92eac70e5b804 && git -C certbot checkout -q FETCH_HEAD
        cd certbot
        git rev-parse HEAD
        tools/pip_install.py -e ./acme[test]
        tools/pip_install.py -e ./certbot[test]
        pip install -U pyopenssl
        ;;
    run)
        cd certbot
        # Ignore some warnings for now since they're now automatically promoted
        # to errors. We can probably remove this when acme gets split into
        # its own repo
        pytest -Wignore certbot
        pytest acme
        ;;
    *)
        exit 1
        ;;
esac
