# Grupo 1 - Recuperatorio Practico
# Modulo: Programacion para Seguridad Informatica
# Docente: Lic. Carlos Pacheco

# Paso 1: obtener la lista de usuarios locales y guardarla en una variable
$usuarios = Get-LocalUser

# Mostrar la lista y la cantidad (referencia)
Write-Host "=== Usuarios locales del sistema ==="
$usuarios | Select-Object Name, Enabled | Format-Table -AutoSize
$cantidad = @($usuarios).Count
Write-Host "Cantidad total de usuarios locales: $cantidad"
Write-Host ""

# Paso 2: pedir al usuario un numero entero como cantidad limite de referencia
$limiteTexto = Read-Host "Ingrese un numero entero como cantidad limite de referencia"
$limite = [int]$limiteTexto

# Paso 3: evaluar simultaneamente si la cantidad total de usuarios es mayor al numero ingresado
# y menor a 10 (operadores -gt y -lt con -and)
$condicion = ($cantidad -gt $limite) -and ($cantidad -lt 10)
Write-Host ""
Write-Host "Evaluacion: ($cantidad -gt $limite) -and ($cantidad -lt 10) = $condicion"

# Paso 4: estructura condicional para mostrar mensaje segun se cumpla o no
if ($condicion) {
    Write-Host "RESULTADO: La condicion SE CUMPLE."
    Write-Host "La cantidad de usuarios ($cantidad) es mayor que $limite y ademas es menor que 10."
} else {
    Write-Host "RESULTADO: La condicion NO se cumple."
    Write-Host "No es verdad que $cantidad sea mayor que $limite y menor que 10 al mismo tiempo."
}

# Paso 5: cerrar mostrando la version de PowerShell del entorno actual
Write-Host ""
Write-Host "Version de PowerShell del entorno actual:"
$PSVersionTable.PSVersion
