#!/bin/bash

haystack=$(tmux capture-pane -t 0 -p)
needle=("first-pod:")

if  echo "$haystack" | grep -q "$needle" ;then
	echo "success"
else
	echo "fail"
fi
