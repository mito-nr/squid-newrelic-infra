variable "aws_region" {
  description = "AWSリージョン"
  type        = string
  default     = "ap-northeast-1"
}

variable "project_name" {
  description = "リソース名のプレフィックス"
  type        = string
  default     = "squid-newrelic"
}

variable "vpc_cidr" {
  description = "VPCのCIDRブロック"
  type        = string
  default     = "10.0.0.0/16"
}

variable "instance_type" {
  description = "EC2インスタンスタイプ"
  type        = string
  default     = "t3.micro"
}

variable "key_pair_name" {
  description = "SSH接続用のEC2キーペア名 (空の場合はSSM Session Managerを使用)"
  type        = string
  default     = ""
}

variable "allowed_ssh_cidr" {
  description = "SSH接続を許可するCIDR"
  type        = string
  default     = "0.0.0.0/0"
}

variable "newrelic_license_key" {
  description = "New Relicライセンスキー"
  type        = string
  sensitive   = true
}
