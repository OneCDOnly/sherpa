#!/usr/bin/env bash

source $HOME/scripts/nas/sherpa/support/environment.sourced || exit

a=$support_path/$management_source_file
b=''

# shellcheck disable=SC2013
for b in $(grep '()$' "$a" | grep -v '=\|\$\|_(' | sed 's|()||g'); do
	case $b in
		IPKs:upgrade|IPKs:install|IPKs:downgrade|PIPs:install)		# called by constructing the function name with vars.
			continue
	esac

	if [[ $(grep -ow "$b" < "$a" | wc -l) -eq 1 ]]; then
		if [[ ${b:0:1} = '#' ]]; then
			echo "$b()"
		else
			TextBrightOrange "$b()"; echo
		fi
	fi
done

exit 0
