#!/usr/bin/env bash

source $HOME/scripts/nas/sherpa/support/environment.sourced || exit

a=$support_path/$management_source_file
b=$support_path/$management_file
manager_epoch=$(date +%s)
manager_version=$(ConvertSecondsToDatecode "$manager_epoch")
package_release_version=$(cd "$qpkgs_root_path"; gh release view --json name --jq '.name')

# report_qpkg_description_column_width=100
declare -i report_qpkg_description_column_width=0

while IFS= read -r line; do
	(( ${#line} > report_qpkg_description_column_width )) && report_qpkg_description_column_width=$(( ${#line} + 2 ))
done <<< $(grep --no-filename '^r_qpkg_description' $qpkgs_support_path/*.packages.source | sed 's|^r_qpkg_description+=(||;s|)$||' | sort | uniq)

SwapTags "$a" "$b"

if grep -q '<?\|?>' "$b"; then
	TextBrightRed "'$b' contains unswapped tags, can't continue"; echo

	exit 1
fi

Squeeze "$b" "$b"
[[ -e $b ]] && chmod 554 "$b"

exit 0
