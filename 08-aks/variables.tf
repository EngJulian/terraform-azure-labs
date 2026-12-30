variable "ubicacion" {
  type    = string
  default = "eastus"
}

variable "tamano_vm" {
  type        = string
  description = "Tamaño de la VM de los nodos"
  default     = "Standard_D2s_v4"  
}