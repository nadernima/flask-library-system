variable "host_port" {
  description = "Host port mapped to the Flask container."
  type        = number
  default     = 5001
}

variable "secret_key" {
  description = "Flask secret key for the local Terraform deployment."
  type        = string
  default     = "devops-demo-secret"
  sensitive   = true
}
