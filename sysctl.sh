#!/bin/sh

cat << 'EOF' | sudo tee /etc/sysctl.d/99-custom.conf
vm.swappiness = 10
vm.dirty_background_bytes = 33554432
vm.dirty_bytes = 268435456
net.core.somaxconn = 4096
net.ipv4.tcp_max_syn_backlog = 4096
EOF

sudo sysctl --system