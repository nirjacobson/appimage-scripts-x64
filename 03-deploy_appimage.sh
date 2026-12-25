#!/bin/bash

SYSTEM=$1
PROJECT=$2

if [[ -z $PROJECT ]]; then
	PROJECT=$1
	SYSTEM=
fi

if [[ -n $SYSTEM ]]; then
	./appimagetool-x86_64.AppImage -s deploy "~/GitHub/$PROJECT"/AppImage_x64/usr/share/applications/*.desktop
else
	./appimagetool-x86_64.AppImage deploy "~/GitHub/$PROJECT"/AppImage_x64/usr/share/applications/*.desktop
fi
