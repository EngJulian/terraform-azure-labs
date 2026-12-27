# 01 - Básico

Un grupo de recursos y una cuenta de almacenamiento, para aprender el ciclo de Terraform.

## Qué se practica
- Bloques `terraform`, `provider` y `resource`
- Referencias entre recursos y dependencia implícita
- `init`, `plan`, `apply`, `destroy`, `fmt` y `validate`
- Símbolos del plan: `+` crear, `~` cambiar, `-/+` reemplazar, `-` destruir

## Uso
    export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)
    terraform init
    terraform plan
    terraform apply
    terraform destroy

## Lo que aprendí
- Agregar etiquetas fue `~`: Azure permite cambiarlas en el sitio.
- Cambiar el nombre fue `-/+`: Azure no permite renombrar, así que destruye y crea.
- El orden de creación lo deduce Terraform de las referencias; al destruir, va al revés.
- Las claves salen como `(sensitive value)`, pero quedan en el estado en texto plano.