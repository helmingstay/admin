#!/bin/sh
# 1-minute load average, for the zellij status bar (the container sees carya's load).
awk '{printf "load %s", $1}' /proc/loadavg
