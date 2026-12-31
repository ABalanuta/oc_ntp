#!/bin/sh
set -e
# dpkg also runs this during upgrades and before a purge, while our /etc/ntp.conf is still in place.
case "$1" in
purge|abort-install)
	if [ ! -e /etc/ntp.conf ]; then
		dpkg-divert --package oc-ntp --remove --rename --divert /etc/ntp.conf.distrib /etc/ntp.conf
		systemctl restart ntp.service || true
	fi
	;;
esac
