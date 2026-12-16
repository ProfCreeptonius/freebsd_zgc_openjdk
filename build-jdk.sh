#!/bin/sh
# Builds the configuration created by configure-jdk.sh.
gmake CONF=bsd-x86_64-server-release CONF_CHECK=auto "$@"
