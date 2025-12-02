#!/bin/bash
apt-get update
apt-get install -y apache2
systemctl enable --now apache2
echo "App server 2" > /var/www/html/index.html
