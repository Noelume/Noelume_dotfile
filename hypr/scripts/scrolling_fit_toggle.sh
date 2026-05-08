#!/usr/bin/env bash

curr_workspace="$(hyprctl activeworkspace -j | jq -r ".id")"
state_file="${XDG_RUNTIME_DIR:-/tmp}/hypr-scrolling-fit-${curr_workspace}"

if [[ -f "${state_file}" ]]; then
  rm -f "${state_file}"
  hyprctl dispatch layoutmsg "colresize 0.5"
else
  touch "${state_file}"
  hyprctl dispatch layoutmsg "fit active"
fi
