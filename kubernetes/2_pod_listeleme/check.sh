#!/bin/bash

haystack=$(tmux capture-pane -t 0 -p )
needle="kubectl get pods"

if echo "$haystack" | grep -q "$needle" ;then
	echo "success"
else
	echo "failed"
fi
