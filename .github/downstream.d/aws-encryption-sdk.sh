#!/bin/bash -ex

case "${1}" in
    install)
        # seal: pinned to the last aws-encryption-sdk-python commit before the 41.0.4 release (2023-09-19); its
        # HEAD is three years newer and no longer supports this cryptography release.
        git init -q aws-encryption-sdk-python && git -C aws-encryption-sdk-python fetch -q --depth=1 https://github.com/awslabs/aws-encryption-sdk-python 3ba8019681ed95c41bb9448f0c3897d1aecc7559 && git -C aws-encryption-sdk-python checkout -q FETCH_HEAD
        cd aws-encryption-sdk-python
        git rev-parse HEAD
        pip install -e .
        pip install -r test/upstream-requirements-py311.txt
        ;;
    run)
        cd aws-encryption-sdk-python
        pytest -m local test/
        ;;
    *)
        exit 1
        ;;
esac
