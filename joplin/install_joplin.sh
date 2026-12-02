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

rm -Rf /opt/joplin
mkdir /opt/joplin

cp -v joplin.svg /opt/joplin/
cp -v "$1" /opt/joplin/

cp -v joplin.desktop /usr/share/applications/

APP_IMAGE=$(basename "$1")

cd /opt/joplin
chmod +x $APP_IMAGE

ln -sv $APP_IMAGE joplin

