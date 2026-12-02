#!/bin/bash
docker exec reverse-proxy-container rm /etc/nginx/maintenance.flag
echo "Maintenance Mode Disabled!"