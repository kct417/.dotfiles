#!/usr/bin/env bash

set -euo pipefail

PACKAGES=(
	"make"
	"stow"
)

SUBDOMAIN="ftp"
DOMAIN="gnu.org"

WORK_DIR="$(pwd)"
DOWNLOAD_ROOT="${WORK_DIR}/downloads"
SRC_ROOT="${WORK_DIR}/src"
BUILD_ROOT="${WORK_DIR}/build"
mkdir -p "$DOWNLOAD_ROOT" "$SRC_ROOT" "$BUILD_ROOT"

for PACKAGE in "${PACKAGES[@]}"; do
	BASE_URL="https://${SUBDOMAIN}.${DOMAIN}/${PACKAGE}"
	ARCHIVE="${PACKAGE}-latest.tar.gz"
	URL="${BASE_URL}/${ARCHIVE}"
	DOWNLOADED_FILE=""

	echo "[INFO] attempting to download ${ARCHIVE}..."
	if ! curl -fsSLO --output-dir "$DOWNLOAD_ROOT" "$URL"; then

		LATEST_ARCHIVE=$(curl -fsSL "${BASE_URL}/" |
			grep -oE "${PACKAGE}-[0-9]+(\.[0-9]+)*\.tar\.(gz|xz|bz2)" |
			sort -V |
			tail -n 1 || true)

		if [[ -z "$LATEST_ARCHIVE" ]]; then
			echo "[Error] failed to find any release for ${PACKAGE}" >&2
			continue
		fi

		echo "  -> Found ${LATEST_ARCHIVE}. Downloading..."
		curl -fsLO --output-dir "$DOWNLOAD_ROOT" "${BASE_URL}/${LATEST_ARCHIVE}"
		DOWNLOADED_FILE="${DOWNLOAD_ROOT}/$LATEST_ARCHIVE"
	else
		echo "  -> Downloaded ${ARCHIVE}"
		DOWNLOADED_FILE="${DOWNLOAD_ROOT}/$ARCHIVE"
	fi

	PKG_SRC="${SRC_ROOT}/${PACKAGE}"
	PKG_BUILD="${BUILD_ROOT}/${PACKAGE}"

	echo "  -> Extracting ${DOWNLOADED_FILE} into ${PKG_SRC}..."
	rm -rf "$PKG_SRC" "$PKG_BUILD"
	mkdir -p "$PKG_SRC" "$PKG_BUILD"
	tar -xf "$DOWNLOADED_FILE" -C "$PKG_SRC" --strip-components=1

	echo "  -> Building ${PACKAGE} in ${PKG_BUILD}..."
	(
		cd "$PKG_BUILD"
		mkdir -p bin
		"${PKG_SRC}/configure" --prefix="$HOME/.local"
		make -j"$(nproc)"
	)

	echo "  -> Finished building ${PACKAGE}"
done
