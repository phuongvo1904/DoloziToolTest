Clear-Host

function Show-Menu {
    Write-Host "=============================" -ForegroundColor Cyan
    Write-Host "      TOOL CƠ BẢN"
    Write-Host "============================="
    Write-Host "1. Xem thông tin hệ thống"
    Write-Host "2. Xóa file tạm"
    Write-Host "3. Thoát"
}

function System-Info {
    Write-Host "`nThông tin hệ thống:`n" -ForegroundColor Yellow
    Get-ComputerInfo | Select-Object OSName, OSVersion, CsUserName
}

function Clean-Temp {
    Write-Host "`nĐang xóa file tạm..." -ForegroundColor Yellow
    Remove-Item "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "Đã xóa xong!" -ForegroundColor Green
}

do {
    Show-Menu
    $choice = Read-Host "Chọn chức năng"

    switch ($choice) {
        "1" { System-Info }
        "2" { Clean-Temp }
        "3" { Write-Host "Thoát..." }
        default { Write-Host "Lựa chọn không hợp lệ!" -ForegroundColor Red }
    }

    Pause
    Clear-Host

} while ($choice -ne "3")