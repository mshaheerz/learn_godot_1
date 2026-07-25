#!/bin/sh
printf '\033c\033]0;%s\a' godot_tutorial_1
base_path="$(dirname "$(realpath "$0")")"
"$base_path/godot_tutorial_1.x86_64" "$@"
