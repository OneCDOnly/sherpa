#!/usr/bin/env bash

source $HOME/scripts/nas/sherpa/support/environment.sourced || exit

git add "$docs_path" && git commit -S -m 'update: readme doc(s)' && git push
