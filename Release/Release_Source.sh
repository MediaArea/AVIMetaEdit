#!/bin/bash

##  Copyright (c) MediaArea.net SARL. All Rights Reserved.
 #
 #  Use of this source code is governed by a BSD-style license that can
 #  be found in the License.html file in the root of the source tree.
 ##

set -e # fail on any error

#-----------------------------------------------------------------------
# Setup
release_directory="$(realpath -- "$(dirname -- "${BASH_SOURCE[0]}")")"
version="$(<"${release_directory}/../Project/version.txt")"

temp_directory="$(mktemp -d)"
trap 'rm -rf -- "${temp_directory}"' EXIT

#-----------------------------------------------------------------------
# Source archives
pushd "${temp_directory}"
    cp -r "${release_directory}/.." avimetaedit

    # Remove what is not wanted
    rm -rf avimetaedit/.git*
    rm -rf avimetaedit/.cvs*
    rm -rf avimetaedit/Release/source
    rm -rf avimetaedit/Release/obs

    # Make source archives
    GZIP=-9 tar -cz --owner=root --group=root -f "avimetaedit_${version}.tar.gz" avimetaedit
    BZIP=-9 tar -cj --owner=root --group=root -f "avimetaedit_${version}.tar.bz2" avimetaedit
    XZ_OPT=-9e tar -cJ --owner=root --group=root -f "avimetaedit_${version}.tar.xz" avimetaedit
    7za a -t7z -mx=9 -bd "avimetaedit_${version}.7z" avimetaedit
popd

#-----------------------------------------------------------------------
# Unix CLI archives
pushd "${temp_directory}"
    cp -r "${release_directory}/.." AVIMetaEdit_CLI_GNU_FromSource

    # Script preparation
    mv AVIMetaEdit_CLI_GNU_FromSource/Project/GNU/CLI/AddThisToRoot_CLI_compile.sh AVIMetaEdit_CLI_GNU_FromSource/CLI_Compile.sh
    chmod +x AVIMetaEdit_CLI_GNU_FromSource/CLI_Compile.sh
    chmod +x AVIMetaEdit_CLI_GNU_FromSource/Project/GNU/CLI/autogen.sh
    chmod +x AVIMetaEdit_CLI_GNU_FromSource/Project/Mac/BR_extension_CLI.sh
    chmod +x AVIMetaEdit_CLI_GNU_FromSource/Project/Mac/mkdmg.sh

    # Autotools
    pushd AVIMetaEdit_CLI_GNU_FromSource/Project/GNU/CLI
        ./autogen.sh
    popd

    # Remove what is not wanted
    rm -rf AVIMetaEdit_CLI_GNU_FromSource/.git*
    rm -rf AVIMetaEdit_CLI_GNU_FromSource/.cvs*
    rm -rf AVIMetaEdit_CLI_GNU_FromSource/Release/source
    rm -rf AVIMetaEdit_CLI_GNU_FromSource/Release/obs
    rm -f AVIMetaEdit_CLI_GNU_FromSource/History_GUI.txt
    rm -rf AVIMetaEdit_CLI_GNU_FromSource/debian
    rm -rf AVIMetaEdit_CLI_GNU_FromSource/Project/GNU/GUI
    rm -rf AVIMetaEdit_CLI_GNU_FromSource/Project/MSVC2015
    rm -rf AVIMetaEdit_CLI_GNU_FromSource/Project/MSVC2017
    rm -rf AVIMetaEdit_CLI_GNU_FromSource/Project/MSVC2022
    rm -rf AVIMetaEdit_CLI_GNU_FromSource/Project/OBS
    rm -rf AVIMetaEdit_CLI_GNU_FromSource/Project/QtCreator
    rm -f AVIMetaEdit_CLI_GNU_FromSource/Project/Mac/*_GUI.sh
    rm -rf AVIMetaEdit_CLI_GNU_FromSource/Source/GUI
    rm -rf AVIMetaEdit_CLI_GNU_FromSource/Source/Install

    # Make source archives
    GZIP=-9 tar -cz --owner=root --group=root -f "AVIMetaEdit_CLI_${version}_GNU_FromSource.tar.gz" AVIMetaEdit_CLI_GNU_FromSource
    BZIP=-9 tar -cj --owner=root --group=root -f "AVIMetaEdit_CLI_${version}_GNU_FromSource.tar.bz2" AVIMetaEdit_CLI_GNU_FromSource
    XZ_OPT=-9e tar -cJ --owner=root --group=root -f "AVIMetaEdit_CLI_${version}_GNU_FromSource.tar.xz" AVIMetaEdit_CLI_GNU_FromSource
popd

#-----------------------------------------------------------------------
# Unix GUI archives
pushd "${temp_directory}"
    cp -r "${release_directory}/.." AVIMetaEdit_GUI_GNU_FromSource

    # Script preparation
    mv AVIMetaEdit_GUI_GNU_FromSource/Project/QtCreator/AddThisToRoot_GUI_compile.sh AVIMetaEdit_GUI_GNU_FromSource/GUI_Compile.sh
    chmod +x AVIMetaEdit_GUI_GNU_FromSource/GUI_Compile.sh
    chmod +x AVIMetaEdit_GUI_GNU_FromSource/Project/QtCreator/prepare
    chmod +x AVIMetaEdit_GUI_GNU_FromSource/Project/Mac/BR_extension_GUI.sh
    chmod +x AVIMetaEdit_GUI_GNU_FromSource/Project/Mac/mkdmg.sh

    # Remove what is not wanted
    rm -rf AVIMetaEdit_GUI_GNU_FromSource/.git*
    rm -rf AVIMetaEdit_GUI_GNU_FromSource/.cvs*
    rm -rf AVIMetaEdit_GUI_GNU_FromSource/Release/source
    rm -rf AVIMetaEdit_GUI_GNU_FromSource/Release/obs
    rm -f AVIMetaEdit_GUI_GNU_FromSource/History_CLI.txt
    rm -rf AVIMetaEdit_GUI_GNU_FromSource/debian
    rm -rf AVIMetaEdit_GUI_GNU_FromSource/Project/GNU/CLI
    rm -rf AVIMetaEdit_GUI_GNU_FromSource/Project/MSVC2015
    rm -rf AVIMetaEdit_GUI_GNU_FromSource/Project/MSVC2017
    rm -rf AVIMetaEdit_GUI_GNU_FromSource/Project/MSVC2022
    rm -rf AVIMetaEdit_GUI_GNU_FromSource/Project/OBS
    rm -f AVIMetaEdit_GUI_GNU_FromSource/Project/Mac/*_CLI.sh
    rm -rf AVIMetaEdit_GUI_GNU_FromSource/Source/CLI
    rm -rf AVIMetaEdit_GUI_GNU_FromSource/Source/Install

    # Make source archives
    GZIP=-9 tar -cz --owner=root --group=root -f "AVIMetaEdit_GUI_${version}_GNU_FromSource.tar.gz" AVIMetaEdit_GUI_GNU_FromSource
    BZIP=-9 tar -cj --owner=root --group=root -f "AVIMetaEdit_GUI_${version}_GNU_FromSource.tar.bz2" AVIMetaEdit_GUI_GNU_FromSource
    XZ_OPT=-9e tar -cJ --owner=root --group=root -f "AVIMetaEdit_GUI_${version}_GNU_FromSource.tar.xz" AVIMetaEdit_GUI_GNU_FromSource
popd

#-----------------------------------------------------------------------
# Copy the source packages to the source directory
mkdir -p "${release_directory}/source"
cp "${temp_directory}/avimetaedit_${version}.tar.gz" "${release_directory}/source"
cp "${temp_directory}/avimetaedit_${version}.tar.bz2" "${release_directory}/source"
cp "${temp_directory}/avimetaedit_${version}.tar.xz" "${release_directory}/source"
cp "${temp_directory}/avimetaedit_${version}.7z" "${release_directory}/source"
cp "${temp_directory}/AVIMetaEdit_CLI_${version}_GNU_FromSource.tar.gz" "${release_directory}/source"
cp "${temp_directory}/AVIMetaEdit_CLI_${version}_GNU_FromSource.tar.bz2" "${release_directory}/source"
cp "${temp_directory}/AVIMetaEdit_CLI_${version}_GNU_FromSource.tar.xz" "${release_directory}/source"
cp "${temp_directory}/AVIMetaEdit_GUI_${version}_GNU_FromSource.tar.gz" "${release_directory}/source"
cp "${temp_directory}/AVIMetaEdit_GUI_${version}_GNU_FromSource.tar.bz2" "${release_directory}/source"
cp "${temp_directory}/AVIMetaEdit_GUI_${version}_GNU_FromSource.tar.xz" "${release_directory}/source"
