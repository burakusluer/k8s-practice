#!/bin/bash

haystack=$(kubectl get pods first-pod -o jsonpath='{.spec.containers[0].image}')
needle="nginx"

if  [[ "$haystack"=="$needle" ]];then
	echo "success"
else
	echo "fail"
fi
