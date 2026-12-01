# Android / Cordova toolchain (M-Drive app — see documents/SETUP_GUIDE.md)

# JDK 17 — required by cordova-android 12.0.1.
# JAVA_HOME only; $JAVA_HOME/bin is deliberately NOT prepended to PATH so the
# machine default `java` stays JDK 21 for everything else.
set -gx JAVA_HOME /Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home

set -gx ANDROID_HOME $HOME/Library/Android/sdk
set -gx ANDROID_SDK_ROOT $ANDROID_HOME

fish_add_path -g $ANDROID_HOME/platform-tools
fish_add_path -g $ANDROID_HOME/emulator
fish_add_path -g $ANDROID_HOME/cmdline-tools/latest/bin
fish_add_path -g $ANDROID_HOME/build-tools/33.0.2
fish_add_path -g $HOME/Library/Android/gradle/gradle-8.7/bin
