#!/bin/bash

haystack=$(tmux capture-pane -t 0 -p -J -E - -S -)
needle=("deployment.apps/first-deployment image updated" "nginx=redis")

if echo $haystack | grep -q "${needle[0]}" && echo "$haystack" | grep -q "${needle[1]}"; then
  echo "✅ Image updated successfully"
else
  echo "❌ Image update failed"
fi