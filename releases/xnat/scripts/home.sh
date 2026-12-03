#!/bin/bash
shopt -s extglob
read -ra plugins <<< "$PLUGINS"
# Copy Tomcat folder
cp -r --preserve=mode,timestamps --update=none /usr/local/tomcat/* /TOMCAT
# Copy XNAT_HOME directory excluding the plugins folder
cp -r --preserve=mode,timestamps --update=none ${XNAT_HOME}/!(plugins) /XNAT_HOME
# Copy plugins that are configured in values.yml
for plugin in ${plugins[@]}; do
  cp -r --preserve=mode,timestamps --update=none ${XNAT_HOME}/plugins/${plugin}-* /XNAT_HOME_PLUGINS || true
done
