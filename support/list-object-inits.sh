#!/usr/bin/env bash

source $HOME/scripts/nas/sherpa/support/environment.sourced || exit

a=$support_path/$objects_file

[[ ! -e $a ]] && ./build-objects.sh

grep '.Init()' "$a" | sort
