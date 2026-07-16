#!/bin/bash
CROSS_COMPILER=/opt/cross_compiler/gcc-arm-none-eabi/bin
#JAVA_HOME=/opt/jdk
JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
JRE_HOME=$JAVA_HOME/jre
CLASSPATH=.:$JAVA_HOME/lib:$JRE_HOME/lib
OPT_BIN=/opt/applications/bin
GO_PATH=/usr/local/go/bin
LD_PATH=/usr/local/lib
ESP_PATH=/opt/esp/xtensa-lx106-elf/bin

LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$LD_PATH
PATH=$PATH:$ESP_PATH:$GO_PATH:$OPT_BIN:$JAVA_HOME/bin:$CROSS_COMPILER
export JAVA_HOME JRE_HOME CLASSPATH PATH LD_LIBRARY_PATH

alias esp8266_export='source /opt/esp/ESP8266_RTOS_SDK/export.sh'
alias esp32_export='source /opt/esp/esp-idf/export.sh'
alias idf='idf.py'
alias bypy='python3 -m bypy'

if [ -n "$DISPLAY" ]; then
  /usr/bin/xmodmap ~/.Xmodmap.conf
  alias keymap='/usr/bin/xmodmap ~/.Xmodmap.conf'
fi
