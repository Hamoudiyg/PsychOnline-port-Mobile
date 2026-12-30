#!/bin/bash
# ============================================================
# Psych Online — Android Build Setup
# ============================================================
set -e

echo "============================================================"
echo " Psych Online: Android Setup"
echo "============================================================"

# ---------- 1) التحقق من الأدوات ----------
if ! command -v haxe &> /dev/null; then
    echo "ERROR: Haxe not installed."
    exit 1
fi

if [ -z "$ANDROID_HOME" ]; then
    echo "ERROR: ANDROID_HOME not set."
    exit 1
fi

if [ -z "$JAVA_HOME" ]; then
    echo "ERROR: JAVA_HOME not set."
    exit 1
fi

NDK_DIR="${ANDROID_NDK_HOME:-$ANDROID_NDK_ROOT}"
if [ -z "$NDK_DIR" ]; then
    echo "ERROR: ANDROID_NDK_HOME / ANDROID_NDK_ROOT not set."
    exit 1
fi

echo "Java   : $(java -version 2>&1 | head -n1)"
echo "SDK    : $ANDROID_HOME"
echo "NDK    : $NDK_DIR"

# ---------- 2) التحقق من إصدارات ----------
NDK_VER=$(grep -E '^Pkg\.Revision' "$NDK_DIR/source.properties" 2>/dev/null | cut -d= -f2 | tr -d ' ')
echo "NDK rev: $NDK_VER"
if [[ "$NDK_VER" != 27* ]]; then
    echo "WARNING: Expected NDK r27.x, found $NDK_VER"
fi

if [ ! -d "$ANDROID_HOME/platforms/android-36" ]; then
    echo "WARNING: Android SDK platform 36 not found."
    echo "  Install: sdkmanager \"platforms;android-36\""
fi

# ---------- 3) تثبيت تبعيات Haxe عبر hmm ----------
if [ -f "hmm.json" ]; then
    echo "Installing Haxe dependencies via hmm..."
    haxelib install hmm --always 2>&1 | tail -n1
    haxelib run hmm install 2>&1 | tail -n5
else
    echo "WARNING: hmm.json not found; skipping haxelib install."
fi

# ---------- 4) تجهيز مجلد android ----------
mkdir -p android

# ---------- 5) تعطيل away3d على Android (اختياري، يقلل المخاطر) ----------
# إذا كنت لا تستخدم away3d فعلياً، أضف هذا السطر إلى Project.xml:
#   <haxelib name="away3d" unless="android" />
# (اتركه كما هو إن لم تكن متأكداً)

echo "============================================================"
echo " Setup complete. Run: haxelib run lime build android -final"
echo "============================================================"