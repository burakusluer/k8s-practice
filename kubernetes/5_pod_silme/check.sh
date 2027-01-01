#!/bin/bash

haystack=$(tmux capture-pane -t 0 -p -S - -E -)
needle="pod \"first-pod\" deleted from default namespace"
if echo  "$haystack" | grep -q "$needle"; then
  echo "success"
else
  echo "failure"
fi