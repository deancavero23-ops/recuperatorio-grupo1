RECUPERATORIO PRACTICO - PROGRAMACION PARA SEGURIDAD INFORMATICA
Docente: Lic. Carlos Pacheco
Grupo: 1

URL del repositorio online:
https://github.com/deancavero23-ops/recuperatorio-grupo1
Demo online: https://deancavero23-ops.github.io/recuperatorio-grupo1/

Codigo (PowerShell):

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


Pasos realizados:
1. Se uso Get-LocalUser para obtener la lista de usuarios locales y se guardo en la variable $usuarios.
2. Se pidio al usuario un numero entero como limite de referencia con Read-Host y se convirtio a [int].
3. Se evaluo simultaneamente: ($cantidad -gt $limite) -and ($cantidad -lt 10).
4. Se uso una estructura if/else para mostrar un mensaje segun se cumpla o no la condicion.
5. Se mostro la version de PowerShell con $PSVersionTable.PSVersion al final.

Nota: reemplaza TU-USUARIO por tu usuario real de GitHub antes de subirlo a la plataforma.

Como crear el repositorio (5 pasos):
1. Entra a https://github.com y toca "New repository".
2. Nombre: recuperatorio-grupo1. Marca "Public" y "Create repository".
3. Toca "Add file" > "Upload files" y sube Grupo1-Recuperatorio.ps1.
4. Copia la direccion del repositorio que aparece en el navegador.
5. Pega esa direccion arriba, en "URL del repositorio online", y presentalo.

DEMO PASO A PASO:
Para mostrar el funcionamiento en clase:
    powershell -ExecutionPolicy Bypass -File .\Grupo1-Demo.ps1
La demo muestra cada paso y espera Enter.
Para una prueba automatica:
    powershell -ExecutionPolicy Bypass -File .\Grupo1-Demo.ps1 -Auto -Limite 2
