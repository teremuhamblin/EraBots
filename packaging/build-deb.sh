#!/usr/bin/env bash
set -euo pipefail
mkdir -p build/erabots/DEBIAN build/erabots/usr/bin dist
cat > build/erabots/DEBIAN/control <<EOF
Package: erabots
Version: 2.3.0
Section: utils
Priority: optional
Architecture: all
Maintainer: teremuhamblin
Description: EraBots Multi-Bot Framework
EOF
cp -r core modules main.py build/erabots/usr/bin/ 2>/dev/null || true
chmod 0755 build/erabots build/erabots/DEBIAN; chmod g-s build/erabots build/erabots/DEBIAN; dpkg-deb --build build/erabots dist/erabots_2.3.0_all.deb
