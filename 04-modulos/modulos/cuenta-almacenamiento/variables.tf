variable "nombre" {
  type        = string
  description = "Nombre de la cuenta (solo minúsculas y números, único en Azure)"
}

variable "grupo" {
  type        = string
  description = "Nombre del grupo de recursos"
}

variable "ubicacion" {
  type        = string
  description = "Región de Azure"
}

variable "replicacion" {
  type        = string
  description = "Tipo de replicación"
  default     = "LRS"
}

variable "etiquetas" {
  type        = map(string)
  description = "Etiquetas para la cuenta"
  default     = {}
}