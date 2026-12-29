#!/bin/bash
#
# Build script for synex-control package
#

set -e

PACKAGE_NAME="synex-control"
VERSION=$(dpkg-parsechangelog -S Version)

echo "========================================="
echo " Building ${PACKAGE_NAME} ${VERSION}"
echo "========================================="
echo ""

# Clean previous builds
echo "[1/4] Cleaning previous builds..."
rm -rf debian/.debhelper debian/synex-control debian/*.debhelper* debian/files
rm -f ../*.deb ../*.buildinfo ../*.changes ../*.dsc ../*.tar.gz
dpkg-buildpackage -tc || true

# Ensure correct permissions
echo "[2/4] Setting execution permissions..."
chmod +x src/bin/synex-control
chmod +x src/synex-control
chmod +x src/modules/synex-control-*

# Build package
echo "[3/4] Building Debian package..."
dpkg-buildpackage -b -us -uc

# Show result
echo ""
echo "[4/4] Build completed!"
echo ""

if [ -f "../${PACKAGE_NAME}_${VERSION}_all.deb" ]; then
    echo "Package created: ../${PACKAGE_NAME}_${VERSION}_all.deb"
    echo ""
    ls -lh ../*.deb
else
    echo "ERROR: Package file not found"
    exit 1
fi

echo ""
echo "To install: sudo dpkg -i ../${PACKAGE_NAME}_${VERSION}_all.deb"
echo ""
