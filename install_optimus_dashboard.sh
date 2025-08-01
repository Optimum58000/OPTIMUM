#!/bin/bash

echo "🚀 Installation Grafana & Prometheus immédiate..."
apt update && apt install -y apt-transport-https software-properties-common wget prometheus

wget -q -O - https://packages.grafana.com/gpg.key | apt-key add -
add-apt-repository "deb https://packages.grafana.com/oss/deb stable main"
apt update && apt install grafana -y

systemctl enable --now grafana-server
systemctl enable --now prometheus

echo "🔧 Configuration Prometheus immédiate..."
cat <<EOT >> /etc/prometheus/prometheus.yml
  - job_name: 'optimus'
    static_configs:
      - targets: ['localhost:9898']
EOT

systemctl restart prometheus

echo "✅ Installation terminée ! Grafana: http://$(hostname -I | awk '{print $1}'):3000 (admin/admin)"
echo "✅ Prometheus: http://$(hostname -I | awk '{print $1}'):9090"

