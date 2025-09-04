# run-vc-dx-klite.ps1
[CmdletBinding()]
param()

$tmp = "$env:TEMP"
$log = @{ VC = $false; DX = $false; KL = $false }

Write-Host "[*] Instalando Visual C++, DirectX y K-Lite..." -ForegroundColor Cyan

# 1. Visual C++ AIO
try {
    $vc = "$tmp\VisualCppRedist_AIO_x86_x64.exe"
    Invoke-WebRequest -Uri "https://github.com/abbodi1406/vcredist/releases/latest/download/VisualCppRedist_AIO_x86_x64.exe" -OutFile $vc -UseBasicParsing
    Unblock-File $vc
    Start-Process $vc -Args "/ai" -Wait
    $log.VC = $true
    Remove-Item $vc -Force -ErrorAction SilentlyContinue
} catch { Write-Warning "VC++: $($_.Exception.Message)" }

# 2. DirectX Jun 2010
try {
    $dxSetup = "$tmp\dx_redist.exe"
    $dxPath  = "$tmp\dx"
    Invoke-WebRequest -Uri "https://download.microsoft.com/download/1/7/1/1718CCC4-6315-4D8E-9543-8E28A4E98ED7/directx_Jun2010_redist.exe" -OutFile $dxSetup -UseBasicParsing
    Unblock-File $dxSetup
    Start-Process $dxSetup -Args "/Q","/T:$dxPath","/C" -Wait
    Start-Process "$dxPath\DXSETUP.exe" -Args "/silent" -Wait
    $log.DX = $true
    Remove-Item $dxPath, $dxSetup -Recurse -Force -ErrorAction SilentlyContinue
} catch { Write-Warning "DirectX: $($_.Exception.Message)" }

# 3. K-Lite Codec Pack Full
try {
    $kl = "$tmp\K-Lite_Full.exe"
    Invoke-WebRequest -Uri "https://files3.codecguide.com/K-Lite_Codec_Pack_1845_Full.exe" -OutFile $kl -UseBasicParsing
    Unblock-File $kl
    Start-Process $kl -Args "/verysilent", "/norestart" -Wait
    $log.KL = $true
    Remove-Item $kl -Force -ErrorAction SilentlyContinue
} catch { Write-Warning "K-Lite: $($_.Exception.Message)" }

# Resumen
Write-Host "`n[+] Resumen:" -ForegroundColor Green
Write-Host "  Visual C++ : $($log.VC)" -ForegroundColor $(if($log.VC){'Green'}else{'Red'})
Write-Host "  DirectX    : $($log.DX)" -ForegroundColor $(if($log.DX){'Green'}else{'Red'})
Write-Host "  K-Lite     : $($log.KL)" -ForegroundColor $(if($log.KL){'Green'}else{'Red'})