#!/bin/sh
printf '\033c\033]0;%s\a' Cheater's Inn
base_path="$(dirname "$(realpath "$0")")"
"$base_path/Cheater'sInn.x86_64" "$@"
