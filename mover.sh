#!/bin/bash

set -e

echo "=== SETUP JAVA FRAMEWORK STRUCTURE (LINUX/WSL) ==="

# Path
FRAMEWORK_DIR="$HOME/JAVA-FRAMEWORK"
TOMCAT_ROOT="/mnt/d"

# Validasi
if [ ! -d "$FRAMEWORK_DIR" ]; then
  echo "❌ Folder JAVA-FRAMEWORK tidak ditemukan"
  exit 1
fi

cd "$FRAMEWORK_DIR"

# Pindahkan Tomcat
[ -d "tomcat-11" ] && mv tomcat-11 "$TOMCAT_ROOT/"
[ -d "tomcat-9" ]  && mv tomcat-9  "$TOMCAT_ROOT/"

echo "✅ Tomcat dipindahkan ke D:\\"
echo "📂 Struktur akhir:"
ls -d "$TOMCAT_ROOT"/tomcat-* 2>/dev/null || true
