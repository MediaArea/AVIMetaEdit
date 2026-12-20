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

#-----------------------------------------------------------------------
# Create obs repository
mkdir "${release_directory}/obs"

cp "${release_directory}/../Project/OBS/avimetaedit.spec" "${release_directory}/obs/"
cp "${release_directory}/../Project/OBS/avimetaedit.changes" "${release_directory}/obs/"
cp "${release_directory}/../Project/OBS/avimetaedit.dsc" "${release_directory}/obs/"
cp "${release_directory}/../Project/OBS/PKGBUILD" "${release_directory}/obs/"

cp "${release_directory}/../debian/avimetaedit.dirs" "${release_directory}/obs/debian.avimetaedit.dirs"
cp "${release_directory}/../debian/avimetaedit.install" "${release_directory}/obs/debian.avimetaedit.install"
cp "${release_directory}/../debian/avimetaedit-gui.dirs" "${release_directory}/obs/debian.avimetaedit-gui.dirs"
cp "${release_directory}/../debian/avimetaedit-gui.install" "${release_directory}/obs/debian.avimetaedit-gui.install"
cp "${release_directory}/../debian/changelog" "${release_directory}/obs/debian.changelog"
cp "${release_directory}/../debian/compat" "${release_directory}/obs/debian.compat"
cp "${release_directory}/../debian/control" "${release_directory}/obs/debian.control"
cp "${release_directory}/../debian/copyright" "${release_directory}/obs/debian.copyright"
cp "${release_directory}/../debian/rules" "${release_directory}/obs/debian.rules"

cp "${release_directory}/source/avimetaedit_${version}.tar.xz" "${release_directory}/obs/"
