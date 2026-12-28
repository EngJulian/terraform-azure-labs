output "cuentas" {
  value = { for clave, cuenta in module.cuentas : clave => cuenta.nombre }
}