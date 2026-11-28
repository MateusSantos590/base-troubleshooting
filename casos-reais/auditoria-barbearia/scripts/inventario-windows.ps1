<#
.SYNOPSIS
  Coleta de inventário e postura de segurança de um computador Windows. SOMENTE LEITURA.
.DESCRIPTION
  Não altera nenhuma configuração. Rode como administrador para ter todos os dados.
  Uso:  Set-ExecutionPolicy -Scope Process Bypass ; .\inventario-windows.ps1
  Saída: arquivo .txt na pasta atual. Revise e remova dados identificáveis antes de publicar.
.NOTES
  Uso autorizado apenas em equipamentos do cliente, com termo assinado.
#>
$ErrorActionPreference = "SilentlyContinue"
$saida = Join-Path (Get-Location) ("inventario-{0}-{1:yyyyMMdd-HHmm}.txt" -f $env:COMPUTERNAME, (Get-Date))
function Secao($t){ "`n===== $t =====" }

& {
  Secao "SISTEMA"
  $os = Get-CimInstance Win32_OperatingSystem
  $cs = Get-CimInstance Win32_ComputerSystem
  [pscustomobject]@{
    Sistema      = $os.Caption
    Versao       = $os.Version
    Build        = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion').DisplayVersion
    Instalado_em = $os.InstallDate
    Fabricante   = $cs.Manufacturer
    Modelo       = $cs.Model
    RAM_GB       = [math]::Round($cs.TotalPhysicalMemory/1GB,1)
  } | Format-List

  Secao "COMPATIBILIDADE WINDOWS 11 (TPM / Secure Boot)"
  Get-Tpm | Select-Object TpmPresent, TpmReady, ManufacturerVersion | Format-List
  try { "SecureBoot: " + (Confirm-SecureBootUEFI) } catch { "SecureBoot: não suportado ou BIOS legado" }
  Get-CimInstance Win32_Processor | Select-Object Name | Format-List

  Secao "DISCO E CRIPTOGRAFIA"
  Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID, @{n='Tamanho_GB';e={[math]::Round($_.Size/1GB)}}, @{n='Livre_GB';e={[math]::Round($_.FreeSpace/1GB)}} | Format-Table -AutoSize
  Get-BitLockerVolume | Select-Object MountPoint, ProtectionStatus, VolumeStatus | Format-Table -AutoSize

  Secao "ANTIVÍRUS (Microsoft Defender)"
  Get-MpComputerStatus | Select-Object AMServiceEnabled, AntivirusEnabled, RealTimeProtectionEnabled,
    AntivirusSignatureLastUpdated, QuickScanEndTime, IsTamperProtected | Format-List
  "Políticas que desativam o Defender (deve estar vazio):"
  Get-ItemProperty 'HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender' | Format-List
  "Outros antivírus registrados:"
  Get-CimInstance -Namespace root/SecurityCenter2 -ClassName AntivirusProduct | Select-Object displayName, productState | Format-Table -AutoSize

  Secao "FIREWALL"
  Get-NetFirewallProfile | Select-Object Name, Enabled | Format-Table -AutoSize

  Secao "ATUALIZAÇÕES (últimas 10)"
  Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 10 HotFixID, Description, InstalledOn | Format-Table -AutoSize

  Secao "CONTAS LOCAIS"
  Get-LocalUser | Select-Object Name, Enabled, PasswordRequired, PasswordLastSet, LastLogon | Format-Table -AutoSize
  "Membros do grupo Administradores:"
  Get-LocalGroupMember -SID S-1-5-32-544 | Select-Object Name, PrincipalSource | Format-Table -AutoSize

  Secao "BACKUP"
  "Histórico de Arquivos (fhsvc): " + (Get-Service fhsvc).Status
  "OneDrive em execução: " + [bool](Get-Process OneDrive)
  "Pontos de restauração:"
  Get-ComputerRestorePoint | Select-Object -Last 3 CreationTime, Description | Format-Table -AutoSize

  Secao "PROGRAMAS INSTALADOS"
  $chaves = 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
  Get-ItemProperty $chaves | Where-Object DisplayName | Sort-Object DisplayName |
    Select-Object DisplayName, DisplayVersion, Publisher, InstallDate | Format-Table -AutoSize

  Secao "INICIALIZAÇÃO AUTOMÁTICA"
  Get-CimInstance Win32_StartupCommand | Select-Object Name, Command, Location | Format-Table -AutoSize -Wrap

  Secao "COMPARTILHAMENTOS"
  Get-SmbShare | Where-Object Name -notmatch '\$$' | Select-Object Name, Path | Format-Table -AutoSize

  Secao "REDE"
  Get-NetIPConfiguration | Select-Object InterfaceAlias, @{n='IPv4';e={$_.IPv4Address.IPAddress}}, @{n='Gateway';e={$_.IPv4DefaultGateway.NextHop}}, @{n='DNS';e={$_.DNSServer.ServerAddresses -join ', '}} | Format-Table -AutoSize
} *>&1 | Out-File -FilePath $saida -Encoding utf8

Write-Host "Inventário salvo em: $saida" -ForegroundColor Green
Write-Host "Lembrete: o arquivo contém dados identificáveis. Guarde em evidencias/ e NÃO publique sem revisar." -ForegroundColor Yellow
