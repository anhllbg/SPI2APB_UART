# Chạy từ PowerShell. Chỉ sao chép mã nguồn sang TEMP để tránh lỗi đường dẫn OneDrive của Quartus II.
param([string]$QuartusBin = "$env:QUARTUS_ROOTDIR\bin64")
$ErrorActionPreference = 'Stop'
$quartus = Join-Path $QuartusBin 'quartus_sh.exe'
if (!(Test-Path -LiteralPath $quartus)) {
    throw 'Khong tim thay quartus_sh.exe. Truyen -QuartusBin voi duong dan thu muc bin64.'
}
$project = $PSScriptRoot
$rtl = (Resolve-Path -LiteralPath (Join-Path $project '..\src')).Path
$stage = Join-Path $env:TEMP ('DE2_SPI_UART_' + [guid]::NewGuid().ToString('N'))
$build = Join-Path $stage 'FPGA_DE2_115'
$src = Join-Path $stage 'src'
$out = Join-Path $project 'output_files'
$reports = Join-Path $project 'build_reports'
$log = Join-Path $stage 'compile.log'
New-Item -ItemType Directory -Path $build, $src, $out, $reports -Force | Out-Null

# Đọc danh sách RTL từ QSF để luôn biên dịch đúng các tệp đang được project sử dụng.
Copy-Item -Path "$project\*.qpf","$project\*.qsf","$project\*.sdc","$project\*.v" -Destination $build -Force
$hashes = foreach ($line in Get-Content -LiteralPath "$project\DE2_SPI_UART.qsf") {
    if ($line -match '^-?set_global_assignment -name VERILOG_FILE \.\./src/([A-Za-z0-9_]+\.v)$') {
        $file = $Matches[1]
        Copy-Item -LiteralPath (Join-Path $rtl $file) -Destination $src -Force
        $hash = (Get-FileHash -Algorithm SHA256 -LiteralPath (Join-Path $src $file)).Hash
        "$hash  $file"
    }
}
if (!$hashes) { throw 'QSF khong co tep RTL.' }

$oldPath = $env:PATH
$oldRoot = $env:QUARTUS_ROOTDIR
Push-Location -LiteralPath $build
try {
    $env:QUARTUS_ROOTDIR = Split-Path -Parent $QuartusBin
    $env:PATH = "$QuartusBin;$oldPath"
    & $quartus --flow compile DE2_SPI_UART > $log 2>&1
    $rc = $LASTEXITCODE
    Get-Content -LiteralPath $log -Tail 8
    if ($rc -ne 0) { throw "Quartus failed. See $log" }

    # Chỉ cập nhật file nạp và báo cáo khi Quartus đã biên dịch thành công.
    Copy-Item -LiteralPath "$build\output_files\DE2_SPI_UART.sof" -Destination $out -Force
    foreach ($suffix in 'pin','fit.summary','sta.summary') {
        Copy-Item -LiteralPath "$build\output_files\DE2_SPI_UART.$suffix" -Destination $reports -Force
    }
    Get-Content -LiteralPath $log | Set-Content -LiteralPath "$reports\quartus.log" -Encoding UTF8
    $hashes | Sort-Object | Set-Content -LiteralPath "$reports\rtl.sha256" -Encoding ASCII
    Write-Output "SOF: $out\DE2_SPI_UART.sof"
} finally {
    $env:PATH = $oldPath
    $env:QUARTUS_ROOTDIR = $oldRoot
    Pop-Location
}
