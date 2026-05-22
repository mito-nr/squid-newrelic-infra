output "squid_public_ip" {
  description = "SquidサーバーのパブリックIP"
  value       = aws_instance.squid.public_ip
}

output "squid_private_ip" {
  description = "SquidサーバーのプライベートIP"
  value       = aws_instance.squid.private_ip
}

output "newrelic_agent_public_ip" {
  description = "New RelicエージェントサーバーのパブリックIP"
  value       = aws_instance.newrelic_agent.public_ip
}

output "newrelic_agent_private_ip" {
  description = "New RelicエージェントサーバーのプライベートIP"
  value       = aws_instance.newrelic_agent.private_ip
}

output "squid_instance_id" {
  description = "SquidサーバーのインスタンスID (SSM接続用)"
  value       = aws_instance.squid.id
}

output "newrelic_agent_instance_id" {
  description = "New RelicエージェントサーバーのインスタンスID (SSM接続用)"
  value       = aws_instance.newrelic_agent.id
}
