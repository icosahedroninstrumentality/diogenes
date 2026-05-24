#!/usr/bin/env sh
nodemon -w source -e "*" -x '(./build.sh && ./run.sh) || exit 0'