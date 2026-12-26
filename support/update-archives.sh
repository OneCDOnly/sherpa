#!/usr/bin/env bash

source $HOME/scripts/nas/sherpa/support/environment.sourced || exit

./check-syntax.sh || exit
./check-whitespace.sh || exit
./build-all.sh || exit
./commit.sh 'update: management archives' nocheck || exit
