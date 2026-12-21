#!/usr/bin/env bash

set -e

VER=16.0-0
BASESET_ZIP=openttd-baseset.zip
BASESET_ARCHIVE=${BASESET_ZIP}.xz
ARCH=$1
ANDROID_DATA_FULLPATH=$(realpath ./AndroidData/)

# Base graphics, sound and music sets
# They are large and rarely change, so they get their own archive with a
# manifest. The app skips unpacking this archive when the manifest files are
# already in its data directory.
[ -e ${ANDROID_DATA_FULLPATH}/${BASESET_ARCHIVE} ] && [ -n "$NO_REBUILD_DATA" ] || {
	pushd ./data/baseset
		cp ../../data-plat-indp/opengfx*.tar .
		cp ../../data-plat-indp/opensfx*.tar .
		cp -r ../../data-plat-indp/openmsx*/ .
	popd

	rm -f ${ANDROID_DATA_FULLPATH}/${BASESET_ARCHIVE} ${ANDROID_DATA_FULLPATH}/${BASESET_ZIP} ${ANDROID_DATA_FULLPATH}/${BASESET_ARCHIVE}.files
	pushd ./data
		zip -0 -r ${ANDROID_DATA_FULLPATH}/${BASESET_ZIP} baseset/
	popd
	xz -8 ${ANDROID_DATA_FULLPATH}/${BASESET_ZIP}

	pushd ./data/baseset
		for f in opengfx*.tar opensfx*.tar openmsx*; do
			printf 'baseset/%s\n' "$f"
		done > ${ANDROID_DATA_FULLPATH}/${BASESET_ARCHIVE}.files
	popd
}

# Game data (languages, graphics files, scripts), without the base sets
# This archive is small, so unpacking it after a game update is quick.
[ -e ${ANDROID_DATA_FULLPATH}/openttd-data-$VER.zip.xz ] && [ -n "$NO_REBUILD_DATA" ] || {
	pushd ./data
		rm -f ${ANDROID_DATA_FULLPATH}/openttd-data-$VER.zip.xz ${ANDROID_DATA_FULLPATH}/openttd-data-$VER.zip
		zip -0 -r ${ANDROID_DATA_FULLPATH}/openttd-data-$VER.zip ./ -x 'baseset/*'
	popd
	xz -8 ${ANDROID_DATA_FULLPATH}/openttd-data-$VER.zip
}

# Timidity
[ -e ${ANDROID_DATA_FULLPATH}/timidity.zip.xz ] && [ -n "$NO_REBUILD_DATA" ] || {
	pushd ../../timidity/samples/
	rm -f ${ANDROID_DATA_FULLPATH}/timidity.zip.xz ${ANDROID_DATA_FULLPATH}/timidity.zip
	cp ./timidity.zip ${ANDROID_DATA_FULLPATH}/timidity.zip && xz -8 ${ANDROID_DATA_FULLPATH}/timidity.zip
	popd
}

# Fonts
[ -e ${ANDROID_DATA_FULLPATH}/openttd-fonts.zip.xz ] && [ -n "$NO_REBUILD_DATA" ] || {
	pushd ../../freetype/
	rm -f ${ANDROID_DATA_FULLPATH}/openttd-fonts.zip.xz ${ANDROID_DATA_FULLPATH}/openttd-fonts.zip
	zip -0 -r ${ANDROID_DATA_FULLPATH}/openttd-fonts.zip ./fonts/ && xz -8 ${ANDROID_DATA_FULLPATH}/openttd-fonts.zip
	popd
}
