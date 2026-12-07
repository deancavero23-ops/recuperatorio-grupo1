<#
  DEMO PASO A PASO - GRUPO 1
  Recuperatorio Practico - Programacion para Seguridad Informatica

  Esta demo hace lo mismo que Grupo1-Recuperatorio.ps1, pero muestra
  cada paso en pantalla y espera Enter entre paso y paso.

  Uso normal (interactivo):
      powershell -ExecutionPolicy Bypass -File .\Grupo1-Demo.ps1

  Uso automatico (sin esperar Enter, ideal para probar):
      powershell -ExecutionPolicy Bypass -File .\Grupo1-Demo.ps1 -Auto -Limite 2
#>

param(
    [int]$Limite = 0,
    [switch]$Auto
)

function Titulo($numero, $texto) {
    Write-Host ""
    Write-Host ("=" * 62) -ForegroundColor DarkCyan
    Write-Host "  PASO $numero : $texto" -ForegroundColor Cyan
    Write-Host ("=" * 62) -ForegroundColor DarkCyan
}

function Pausa {
    if ($Auto) {
        Start-Sleep -Milliseconds 1500
    } else {
        Read-Host "Presione Enter para continuar" | Out-Null
    }
}

Clear-Host
Write-Host ""
Write-Host "  DEMO - GRUPO 1 - RECUPERATORIO PRACTICO" -ForegroundColor Yellow
Write-Host "  Programacion para Seguridad Informatica" -ForegroundColor DarkGray
Write-Host ""

# ------------------------------------------------------------------
Titulo 1 "Obtener la lista de usuarios locales en una variable"
Write-Host "  Comando: `$usuarios = Get-LocalUser" -ForegroundColor Green
Write-Host ""
$usuarios = Get-LocalUser
$usuarios | Select-Object Name, Enabled | Format-Table -AutoSize
$cantidad = @($usuarios).Count
Write-Host "  Cantidad total de usuarios locales: $cantidad" -ForegroundColor White
Pausa

# ------------------------------------------------------------------
Titulo 2 "Pedir al usuario un numero entero como limite"
Write-Host "  Comando: Read-Host + conversion a [int]" -ForegroundColor Green
Write-Host ""
if ($Auto) {
    if ($Limite -gt 0) { $limite = $Limite } else { $limite = 2 }
    Write-Host "  Modo automatico: se usa el limite $limite" -ForegroundColor DarkGray
} else {
    $texto = Read-Host "  Ingrese un numero entero"
    $limite = [int]$texto
}
Write-Host "  Limite ingresado: $limite" -ForegroundColor White
Pausa

# ------------------------------------------------------------------
Titulo 3 "Evaluar las dos condiciones al mismo tiempo"
Write-Host "  Expresion: (`$cantidad -gt `$limite) -and (`$cantidad -lt 10)" -ForegroundColor Green
Write-Host ""
$mayor = $cantidad -gt $limite
$menor = $cantidad -lt 10
$condicion = $mayor -and $menor
Write-Host "    $cantidad -gt $limite   ->  $mayor"
Write-Host "    $cantidad -lt 10     ->  $menor"
Write-Host "    Resultado con -and   ->  $condicion" -ForegroundColor Yellow
Pausa

# ------------------------------------------------------------------
Titulo 4 "Mostrar el mensaje segun se cumpla o no"
Write-Host ""
if ($condicion) {
    Write-Host "  RESULTADO: La condicion SE CUMPLE." -ForegroundColor Green
    Write-Host "  La cantidad de usuarios ($cantidad) es mayor que $limite y ademas es menor que 10."
} else {
    Write-Host "  RESULTADO: La condicion NO se cumple." -ForegroundColor Red
    Write-Host "  No es verdad que $cantidad sea mayor que $limite y menor que 10 al mismo tiempo."
}
Pausa

# ------------------------------------------------------------------
Titulo 5 "Cerrar mostrando la version de PowerShell"
Write-Host "  Comando: `$PSVersionTable.PSVersion" -ForegroundColor Green
Write-Host ""
$PSVersionTable.PSVersion | Format-Table | Out-Host
Write-Host ""
Write-Host "  FIN DE LA DEMO" -ForegroundColor Yellow
Write-Host ""
