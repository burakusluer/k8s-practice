#!/bin/bash

haystack=$(tmux capture-pane -t 0 -p -J -S - -E -)
needle=("pod/first-pod created" "kubectl get pods" "first-pod   1/1     Running")

if echo "$haystack" | grep -q "${needle[0]}" && echo "$haystack" | grep -q "${needle[1]}" && echo "$haystack" | grep -q "${needle[2]}" && [[ -e "pod.yaml" ]]; then
  echo "✅ Pod creation successfully."
else
  echo "❌ Pod creation failed."
fi