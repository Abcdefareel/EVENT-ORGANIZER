#!/bin/bash

set -e

echo "=== RESTRUCTURE FRAMEWORK (LINUX / WSL) ==="

# Folder saat ini = FRAMEWORK-JAVA
FRAMEWORK_DIR="$(pwd)"
PARENT_DIR="$(dirname "$FRAMEWORK_DIR")"

echo "Framework dir : $FRAMEWORK_DIR"
echo "Parent dir    : $PARENT_DIR"
echo

# 1. Keluarkan isi my-project
if [ -d "my-project" ]; then
    echo "➡️  Memindahkan isi my-project ke FRAMEWORK-JAVA"
    shopt -s dotglob
    mv my-project/* .
    shopt -u dotglob
    rmdir my-project
else
    echo "ℹ️  my-project tidak ditemukan"
fi

# 2. Pindahkan tomcat ke parent directory
if [ -d "tomcat-11" ]; then
    echo "➡️  Memindahkan tomcat-11 ke parent"
    mv tomcat-11 "$PARENT_DIR/"
else
    echo "ℹ️  tomcat-11 tidak ditemukan"
fi

if [ -d "tomcat-9" ]; then
    echo "➡️  Memindahkan tomcat-9 ke parent"
    mv tomcat-9 "$PARENT_DIR/"
else
    echo "ℹ️  tomcat-9 tidak ditemukan"
fi

echo
echo "✅ SELESAI"
echo "📦 Struktur parent:"
ls -d "$PARENT_DIR"/tomcat-* 2>/dev/null || echo "Tidak ada tomcat di parent"
