variable "host_ip" {
  description = "Host IP address to reach Nginx"
  type        = string
  default     = "127.0.0.1"
}

variable "external_port" {
  description = "External port exposed to host"
  type        = number
  default     = 8080
}