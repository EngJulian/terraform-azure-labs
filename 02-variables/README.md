# 02 - Variables, locals, data sources y outputs

El mismo código sirve para dev, qa y prod cambiando solo el archivo de valores.

## Qué se practica
- Variables con tipo, valor por defecto y validación
- Locals para no repetir cálculos (nombres y etiquetas)
- Data source para leer lo que ya existe sin crearlo
- Outputs, incluido uno sensible
- Un archivo .tfvars por ambiente

## Uso
    cp dev.tfvars.example dev.tfvars
    export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)
    terraform init
    terraform plan -var-file=dev.tfvars
    terraform apply -var-file=dev.tfvars
    terraform destroy -var-file=dev.tfvars

## Lo que aprendí
- `sensitive = true` oculta el valor en pantalla, pero el estado lo guarda en texto plano.
- Con un solo estado, cambiar a prod.tfvars propone destruir dev y crear prod.