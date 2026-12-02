#!/usr/bin/bash

DIR_BASE=/opt/betterbird

if [ -z "$1" ]
then
	echo "Please specify file to install"
	exit 1
fi

NEW_FILE="$1"

if [ ! -f "${NEW_FILE}" ]
then
	echo "${NEW_FILE} is not a file"
	exit 1
fi

rm -Rf /opt/betterbird
tar xf ${NEW_FILE} -C /opt
