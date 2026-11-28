<#
.SYNOPSIS
  Mede o Wi-Fi em um ponto da loja: sinal, canal, banda, redes vizinhas. SOMENTE LEITURA.
.EXAMPLE
  .\wifi-windows.ps1 -Ponto "Recepcao"
  .\wifi-windows.ps1 -Ponto "Fundo" -Fase depois
.NOTES
  Faça 3 testes de velocidade no mesmo ponto (fast.com ou Speedtest) e anote a média no CSV.
  A conversão de % para dBm é aproximada (fórmula usada pelo próprio Windows: dBm = %/2 - 100).
#>
param(
  [Parameter(Mandatory)][string]$Ponto,
  [ValidateSet("antes","depois")][string]$Fase = "antes"
)
$ts = Get-Date -Format "yyyy-MM-dd HH:mm"
$if = netsh wlan show interfaces | Out-String
function Campo($txt,$nome){ if($txt -match "(?m)^\s*$nome\s*:\s*(.+)$"){ $Matches[1].Trim() } }

$sinalPct = (Campo $if "(Sinal|Signal)") -replace '%',''
$dbm = if($sinalPct){ [int]([int]$sinalPct/2 - 100) } else { $null }

$r = [pscustomobject]@{
  data      = $ts
  fase      = $Fase
  ponto     = $Ponto
  sinal_pct = $sinalPct
  dbm_aprox = $dbm
  canal     = Campo $if "(Canal|Channel)"
  banda     = Campo $if "(Banda|Band)"
  radio     = Campo $if "(Tipo de rádio|Radio type)"
  auth      = Campo $if "(Autenticação|Authentication)"
  taxa_rx   = Campo $if "(Taxa de recepção \(Mbps\)|Receive rate \(Mbps\))"
}
$r | Format-List

# Redes vizinhas por canal (para escolher o canal menos ocupado). SSIDs NÃO são salvos.
$viz = netsh wlan show networks mode=bssid | Select-String -Pattern "(Canal|Channel)\s*:\s*(\d+)" |
  ForEach-Object { $_.Matches[0].Groups[2].Value } | Group-Object | Sort-Object { [int]$_.Name }
"Redes vizinhas por canal:"; $viz | Select-Object @{n='Canal';e={$_.Name}}, Count | Format-Table -AutoSize

$csv = Join-Path (Get-Location) "wifi-medicoes.csv"
$r | Export-Csv -Path $csv -Append -NoTypeInformation -Encoding utf8
Write-Host "Linha adicionada em $csv. Agora rode 3 testes de velocidade e anote a média." -ForegroundColor Green
