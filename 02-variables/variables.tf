variable "prefijo" {
  type        = string
  description = "Prefijo para los nombres de los recursos"
  default     = "lab"
}

variable "ambiente" {
  type        = string
  description = "Ambiente: dev, qa o prod"

  validation {
    condition     = contains(["dev", "qa", "prod"], var.ambiente)
    error_message = "ambiente debe ser dev, qa o prod."
  }
}

variable "ubicacion" {
  type        = string
  description = "Región de Azure"
  default     = "eastus"
}

variable "etiquetas_extra" {
  type        = map(string)
  description = "Etiquetas adicionales para todos los recursos"
  default     = {}
}