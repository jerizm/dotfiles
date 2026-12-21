export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$ANDROID_HOME/cmdline-tools/tools/bin/:$PATH
export PATH=$ANDROID_HOME/emulator/:$PATH
export PATH=$ANDROID_HOME/platform-tools/:$PATH
# JDK 21: Gradle 8.14 does not run on the newest JDK (27), and GrowthBook test classes need 21.
jdk21=$(/usr/libexec/java_home -F -v 21 2>/dev/null) && export JAVA_HOME=$jdk21
unset jdk21
