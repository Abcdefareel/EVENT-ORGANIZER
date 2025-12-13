#!/bin/bash

set -e

echo "=== MOVE TOMCAT (LINUX / WSL) ==="

# Framework directory = folder saat ini
FRAMEWORK_DIR="$(pwd)"

# Target dari argumen user
TARGET_DIR="$1"

# Validasi argumen
if [ -z "$TARGET_DIR" ]; then
    echo "❌ Target directory belum ditentukan"
    echo "📌 Contoh:"
    echo "   ./mover.sh /opt"
    echo "   ./mover.sh /home/user"
    exit 1
fi

# Resolve path
TARGET_DIR="$(realpath "$TARGET_DIR")"

echo "Framework dir : $FRAMEWORK_DIR"
echo "Target tomcat : $TARGET_DIR"
echo

# Validasi target
if [ ! -d "$TARGET_DIR" ]; then
    echo "❌ Target directory tidak ditemukan"
    exit 1
fi

# Move tomcat-11
if [ -d "tomcat-11" ]; then
    echo "➡️  Memindahkan tomcat-11"
    mv tomcat-11 "$TARGET_DIR/"
else
    echo "ℹ️  tomcat-11 tidak ditemukan"
fi

# Move tomcat-9
if [ -d "tomcat-9" ]; then
    echo "➡️  Memindahkan tomcat-9"
    mv tomcat-9 "$TARGET_DIR/"
else
    echo "ℹ️  tomcat-9 tidak ditemukan"
fi

echo
echo "✅ SELESAI"
echo "📦 Isi target:"
ls -d "$TARGET_DIR"/tomcat-* 2>/dev/null || echo "Tidak ada tomcat di target"
