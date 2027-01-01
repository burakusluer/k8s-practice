#!/bin/bash

haystack=$(tmux capture-pane -t 0 -p -S - -E -)
needle=("pod/cache created" "spec.containers{cache}: Pulling image \"redis\"" "pod \"cache\" deleted from default namespace")

if echo  "$haystack" | grep -q "${needle[0]}" && echo  "$haystack" | grep -q "${needle[1]}" && echo  "$haystack" | grep -q "${needle[2]}"; then
  echo "success"
else
  echo "failure"
fi