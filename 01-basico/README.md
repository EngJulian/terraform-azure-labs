# 01 - Básico

Primer contacto con Terraform: un grupo de recursos y una cuenta de almacenamiento.

## Qué se practica
- Bloques `terraform`, `provider` y `resource`
- Referencias entre recursos (orden implícito)
- `init`, `plan`, `apply`, `destroy`
- Símbolos del plan: `+` crear, `~` cambiar, `-/+` reemplazar, `-` destruir

## Uso
    export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)
    terraform init
    terraform plan
    terraform apply
    terraform destroy

## Qué se rompió y por qué
- Cambiar una etiqueta: `~` (cambio en el sitio).
- Cambiar el nombre de la cuenta de almacenamiento: `-/+` (forces replacement).