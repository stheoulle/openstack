#!/bin/bash
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y mariadb-server
systemctl enable --now mariadb
sed -i "s/^bind-address.*/bind-address = 0.0.0.0/" /etc/mysql/mariadb.conf.d/50-server.cnf || true
systemctl restart mariadb || true
