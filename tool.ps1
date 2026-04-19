Clear-Host

function Show-Menu {
    Write-Host "=============================" -ForegroundColor Cyan
    Write-Host "      Ai Đẹp Trai Nhất Dolozi"
    Write-Host "============================="
    Write-Host "1. An"
    Write-Host "2. Phương"
    Write-Host "3. Thoát"
}

function System-Info {
    Write-Host "`Thằng An này tuổi lồn ní ơi`n"
}

function Clean-Temp {
    Write-Host "`n Phương đẹp nhất rồi éo bàn cãi được"
}

do {
    Show-Menu
    $choice = Read-Host "Chọn Người đẹp nhất"

    switch ($choice) {
        "1" { System-Info }
        "2" { Clean-Temp }
        "3" { Write-Host "Thoát..." }
        default { Write-Host "Lựa chọn không hợp lệ!" -ForegroundColor Red }
    }

    Pause
    Clear-Host

} while ($choice -ne "3")
