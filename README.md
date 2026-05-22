# Squid Proxy + New Relic Infrastructure Agent

Amazon Linux 2のEC2を2台構築し、New Relic InfrastructureエージェントのデータをSquidプロキシ経由で送信する構成。

## 構成図

```
[EC2 #2: New Relic Agent]
        |
        | HTTP CONNECT (port 3128)
        |
[EC2 #1: Squid Proxy]
        |
        | HTTPS (port 443)
        |
[New Relic エンドポイント]
(.newrelic.com / .nr-data.net)
```

## セキュリティグループ

| サーバー | インバウンド |
|---------|------------|
| Squid   | 22 (SSH), 3128 (Squid) ← エージェントSGからのみ |
| Agent   | 22 (SSH) |

## デプロイ手順

```bash
cd squid-newrelic/terraform

# tfvarsファイルを作成
cp terraform.tfvars.example terraform.tfvars
# terraform.tfvars を編集してライセンスキーを設定

terraform init
terraform plan
terraform apply
```

## 動作確認

### Squidサーバー上でログ確認
```bash
sudo tail -f /var/log/squid/access.log
```

### エージェントサーバー上でプロキシ経由の疎通確認
```bash
# Squid経由でNew Relicに接続できるか確認
curl -x http://<squid_private_ip>:3128 https://infra-api.newrelic.com/

# エージェントのログ確認
sudo tail -f /var/log/newrelic-infra/newrelic-infra.log

# エージェントのステータス確認
sudo systemctl status newrelic-infra
```

## 削除

```bash
terraform destroy
```
