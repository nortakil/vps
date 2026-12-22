#!/bin/bash
# Allow changing password via Railway Environment Variables
if [ ! -z "$RDP_USER" ] && [ ! -z "$RDP_PASS" ]; then
    echo "$RDP_USER:$RDP_PASS" | chpasswd
fi

# Clean up any stale PID files
rm -f /var/run/xrdp/xrdp.pid /var/run/xrdp/xrdp-sesman.pid

# Start dbus and xrdp services in foreground
service dbus start
/usr/sbin/xrdp-sesman
exec /usr/sbin/xrdp --nodaemon
