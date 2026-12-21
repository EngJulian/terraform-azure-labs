locals {
  nombre_base = "${var.prefijo}-${var.ambiente}"

  etiquetas = merge(
    {
      ambiente       = var.ambiente
      gestionado_por = "terraform"
    },
    var.etiquetas_extra
  )
}