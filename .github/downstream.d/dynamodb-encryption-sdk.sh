#!/bin/bash -ex

case "${1}" in
    install)
        # seal: pinned to the last aws-dynamodb-encryption-python commit before the 41.0.4 release (2023-09-19); its
        # HEAD is three years newer and no longer supports this cryptography release.
        git init -q aws-dynamodb-encryption-python && git -C aws-dynamodb-encryption-python fetch -q --depth=1 https://github.com/awslabs/aws-dynamodb-encryption-python 9b7b1af44943c49bc5a4e21644e291f354d75c93 && git -C aws-dynamodb-encryption-python checkout -q FETCH_HEAD
        cd aws-dynamodb-encryption-python
        git rev-parse HEAD
        pip install -e .
        pip install -r test/upstream-requirements-py311.txt
        ;;
    run)
        cd aws-dynamodb-encryption-python
        pytest -n auto test/ -m "local and not slow and not veryslow and not nope"
        ;;
    *)
        exit 1
        ;;
esac
