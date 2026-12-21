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
# already in its data directory. Only the big set files go here; the other
# files in data/baseset stay with the small game data archive.
[ -e ${ANDROID_DATA_FULLPATH}/${BASESET_ARCHIVE} ] && [ -n "$NO_REBUILD_DATA" ] || {
	STAGE=$(mktemp -d)
	mkdir -p ${STAGE}/baseset
	cp ./data-plat-indp/opengfx*.tar ${STAGE}/baseset/
	cp ./data-plat-indp/opensfx*.tar ${STAGE}/baseset/
	cp -r ./data-plat-indp/openmsx*/ ${STAGE}/baseset/

	rm -f ${ANDROID_DATA_FULLPATH}/${BASESET_ARCHIVE} ${ANDROID_DATA_FULLPATH}/${BASESET_ZIP} ${ANDROID_DATA_FULLPATH}/${BASESET_ARCHIVE}.files
	pushd ${STAGE}
		zip -0 -r ${ANDROID_DATA_FULLPATH}/${BASESET_ZIP} baseset/
	popd
	xz -8 ${ANDROID_DATA_FULLPATH}/${BASESET_ZIP}

	pushd ${STAGE}/baseset
		for f in opengfx*.tar opensfx*.tar openmsx*; do
			printf 'baseset/%s\n' "$f"
		done > ${ANDROID_DATA_FULLPATH}/${BASESET_ARCHIVE}.files
	popd
	rm -rf ${STAGE}
}

# Game data (languages, graphics files, scripts, the rest of the base set dir)
# This archive is small, so unpacking it after a game update is quick.
[ -e ${ANDROID_DATA_FULLPATH}/openttd-data-$VER.zip.xz ] && [ -n "$NO_REBUILD_DATA" ] || {
	pushd ./data
		rm -f ${ANDROID_DATA_FULLPATH}/openttd-data-$VER.zip.xz ${ANDROID_DATA_FULLPATH}/openttd-data-$VER.zip
		zip -0 -r ${ANDROID_DATA_FULLPATH}/openttd-data-$VER.zip ./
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
