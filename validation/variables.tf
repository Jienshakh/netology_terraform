# Переменная с одним IP-адресом
variable "single_ip" {
  type        = string
  description = "IP-адрес"
  default     = "192.168.0.1"

  validation {
    condition     = can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}$", var.single_ip))
    error_message = "IP-адрес должен быть в формате X.X.X.X, где X от 0 до 255"
  }

  validation {
    condition = alltrue([
      for octet in split(".", var.single_ip) : 
      try(tonumber(octet) >= 0 && tonumber(octet) <= 255, false)
    ])
    error_message = "Каждый октет IP-адреса должен быть в диапазоне 0-255"
  }
}

# Переменная со списком IP-адресов
variable "ip_list" {
  type        = list(string)
  description = "список IP-адресов"
  default     = ["192.168.0.1", "1.1.1.1", "127.0.0.1"]

  validation {
    condition = alltrue([
      for ip in var.ip_list : 
      can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}$", ip))
    ])
    error_message = "Все IP-адреса должны быть в формате X.X.X.X"
  }

  validation {
    condition = alltrue([
      for ip in var.ip_list : 
      alltrue([
        for octet in split(".", ip) :
        try(tonumber(octet) >= 0 && tonumber(octet) <= 255, false)
      ])
    ])
    error_message = "Все октеты всех IP-адресов должны быть в диапазоне 0-255"
  }
}
