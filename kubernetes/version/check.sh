#!/bin/bash

haystack=$(tmux capture-pane -p -t 0)
needle="Client Version: v[0-9]+\.[0-9]+"
if echo "$haystack" | grep -Eq "$needle";then
	echo "Success"
else
	echo "Fail"
	exit 1
fi
