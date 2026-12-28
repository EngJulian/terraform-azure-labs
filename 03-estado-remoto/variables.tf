variable "ubicacion" {
  type        = string
  description = "Región de Azure donde se crean los recursos"
  default     = "eastus"
}

variable "ambiente" {
  type        = string
  description = "Ambiente: dev, qa o prod"

  validation {
    condition     = contains(["dev", "qa", "prod"], var.ambiente)
    error_message = "ambiente debe ser dev, qa o prod."
  }
}