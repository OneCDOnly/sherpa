#!/usr/bin/env bash

source $HOME/scripts/nas/sherpa/support/environment.sourced || exit

./clean-source.sh
./check-whitespace.sh || exit
./check-syntax.sh || exit
./build-all.sh || exit
./commit.sh 'update: management archives' nocheck || exit
