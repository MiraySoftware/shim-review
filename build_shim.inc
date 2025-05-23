#!/bin/bash

CERT=MiraySoftwareAG2023.DER.cer
SBAT=sbat.miray.csv
SHIM_DBX=shim_miray.dbx

function getSource() {

# Get shim from a tar file
RELEASEPATH="https://github.com/rhboot/shim/releases/download/16.0/shim-16.1.tar.bz2"
#curl -L $RELEASEPATH | tar -xj || exit 1
tar -xjf shim-16.1.tar.bz2 || exit 1
mv shim-16.1 $1


# Get shim from a repository
#BRANCH=main
#BRANCH=miray-15.4-1
REPOSITORY="https://github.com/rhboot/shim.git"
#REPOSITORY="https://github.com/MiraySoftware/shim.git"
#git clone --recursive -b $BRANCH $REPOSITORY $1

patch -d $1 -p1 < shim-patches/0001-Disable-Command-line-handling.patch || exit 1
patch -d $1 -p1 < shim-patches/0002-Don-t-try-to-load-fallback-or-mokmanager.patch || exit 1
patch -d $1 -p1 < shim-patches/0003-adjust-default-path.patch || exit 1
 
}
