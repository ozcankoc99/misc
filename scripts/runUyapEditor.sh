#!/bin/bash

# Source SDKMAN initialization
source "$HOME/.sdkman/bin/sdkman-init.sh"

# Now sdk command will work
sdk use java 8.0.482-zulu
APP_ROOT="/Volumes/extCommon/apps/uyap/Uyap Doküman Editörü.app"

ARGS="-splash:$APP_ROOT/Contents/Java/dokuman_editor_splash_screen_animated.gif -Xms512M -Xmx4096M -Dsun.java2d.dpiaware=false -Dsun.java2d.uiScale=1"
PROGRAM="$APP_ROOT/Contents/MacOS/JavaAppLauncher"
CLASS_PATH="$PROGRAM:$APP_ROOT/Contents/Java/editor_laf.jar:$APP_ROOT/Contents/Java/editor_lib.jar:$APP_ROOT/Contents/Java/editor_lib2.jar:$APP_ROOT/Contents/Java/editor_utility.jar:$APP_ROOT/Contents/Java/jai_hvl.jar:$APP_ROOT/Contents/Java/jdom.jar:$APP_ROOT/Contents/Java/updater.jar"
java -version

# $PROGRAM $ARGS
java -cp "$PROGRAM:$APP_ROOT/Contents/Java/editor_laf.jar:$APP_ROOT/Contents/Java/editor_lib.jar:$APP_ROOT/Contents/Java/editor_lib2.jar:$APP_ROOT/Contents/Java/editor_utility.jar:$APP_ROOT/Contents/Java/jai_hvl.jar:$APP_ROOT/Contents/Java/jdom.jar:$APP_ROOT/Contents/Java/updater.jar" \
    tr.com.havelsan.uyap.system.editor.common.WPAppManager \
    getNewWPInstance \
    EDITOR_TYPE_DOCUMENT