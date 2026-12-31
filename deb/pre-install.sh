#!/bin/sh
set -e
# Keep ntp's own config as /etc/ntp.conf.distrib
dpkg-divert --package oc-ntp --add --rename --divert /etc/ntp.conf.distrib /etc/ntp.conf
