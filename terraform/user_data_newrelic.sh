#!/bin/bash
set -euo pipefail

# ログ出力先
exec > >(tee /var/log/user-data.log | logger -t user-data) 2>&1

echo "=== New Relic Infrastructure Agent Setup Start ==="

NEWRELIC_LICENSE_KEY="${newrelic_license_key}"
SQUID_HOST="${squid_host}"
SQUID_PORT="${squid_port}"
PROXY_URL="http://$${SQUID_HOST}:$${SQUID_PORT}"

# パッケージ更新
yum update -y

# New Relic Infrastructureエージェントのリポジトリ追加
curl -o /etc/yum.repos.d/newrelic-infra.repo \
  https://download.newrelic.com/infrastructure_agent/linux/yum/el/7/x86_64/newrelic-infra.repo

# エージェントインストール
yum install -y newrelic-infra

# New Relic Infrastructureエージェント設定
# プロキシ経由でデータを送信する設定
cat > /etc/newrelic-infra.yml << EOF
# New Relic ライセンスキー
license_key: $${NEWRELIC_LICENSE_KEY}

# Squidプロキシ経由でNew Relicにデータ送信
proxy: $${PROXY_URL}

# ログ設定
log_file: /var/log/newrelic-infra/newrelic-infra.log
log_level: info

# ホスト表示名
display_name: newrelic-agent-server
EOF

# エージェント起動・自動起動設定
systemctl enable newrelic-infra
systemctl start newrelic-infra

echo "=== New Relic Infrastructure Agent Setup Complete ==="
echo "Proxy configured: $${PROXY_URL}"
echo "Agent status:"
systemctl status newrelic-infra --no-pager
