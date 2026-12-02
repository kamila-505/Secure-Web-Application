#!/bin/bash
docker exec reverse-proxy-container touch /etc/nginx/maintenance.flag
echo "Maintenance Mode Enabled!"