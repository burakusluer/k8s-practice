#!/bin/bash

haystack=$(tmux capture-pane -t 0 -p -J -S - -E -)
needle=("deployment.apps/first-deployment created" "first-deployment   2/2     2            2" "deployment.apps/first-deployment scaled")

if echo "$haystack" | grep -q "${needle[0]}" && echo "$haystack" | grep -q "${needle[1]}" && echo "$haystack" | grep -q "${needle[2]}"; then
  echo "✅ Deployment creation successfully."
else
  echo "❌ Deployment creation failed."
fi