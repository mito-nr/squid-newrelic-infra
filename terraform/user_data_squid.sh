#!/bin/bash
set -euo pipefail

# ログ出力先
exec > >(tee /var/log/user-data.log | logger -t user-data) 2>&1

echo "=== Squid Proxy Server Setup Start ==="

# パッケージ更新とSquidインストール
yum update -y
yum install -y squid

# Squid設定
cat > /etc/squid/squid.conf << 'EOF'
# ネットワークACL
acl localnet src 10.0.0.0/8

# New Relicエンドポイントへのアクセスを許可
acl newrelic_endpoints dstdomain .newrelic.com
acl newrelic_endpoints dstdomain .nr-data.net
acl newrelic_endpoints dstdomain .newrelicone.com

# HTTPSポート
acl SSL_ports port 443
acl CONNECT method CONNECT

# ローカルネットワークからNew Relicへのアクセスのみ許可
http_access allow localnet newrelic_endpoints
http_access allow localnet CONNECT newrelic_endpoints

# その他のアクセスを拒否
http_access deny all

# Squidリスニングポート
http_port 3128

# キャッシュ無効化 (プロキシのみ使用)
cache deny all

# ログ設定
access_log /var/log/squid/access.log squid
cache_log /var/log/squid/cache.log

# DNS設定
dns_nameservers 169.254.169.253

# タイムアウト設定
connect_timeout 30 seconds
read_timeout 300 seconds
EOF

# Squid起動・自動起動設定
systemctl enable squid
systemctl start squid

echo "=== Squid Proxy Server Setup Complete ==="
echo "Squid is listening on port 3128"
