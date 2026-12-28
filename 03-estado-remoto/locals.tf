locals {
  nombre_base = "lab-${var.ambiente}"

  etiquetas = {
    ambiente       = var.ambiente
    responsable    = "julian"
    gestionado_por = "terraform"
  }
}