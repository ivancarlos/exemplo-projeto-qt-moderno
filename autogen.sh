#!/usr/bin/env bash

## ENV --------------------------------
V=6.10.0
QT=${HOME}/.config/env/qt/${V}/gcc_64
## ------------------------------------

## TOOLS ------------------------------
QMAKE=${QT}/bin/qmake
## ------------------------------------

PKG_CONFIG_PATH=/usr/lib/x86_64-linux-gnu/pkgconfig \
    ${QMAKE} gui.pro

exit 0
