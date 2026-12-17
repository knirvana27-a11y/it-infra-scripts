# สคริปต์ตรวจสุขภาพระบบเครือข่ายและ NAS (Company IT)
$checks = @(
    @{ Name = "Main Gateway Router"; IP = "192.168.1.1";   Port = 80   },
    @{ Name = "Secondary Access Point";  IP = "192.168.1.2"; Port = 80   },
    @{ Name = "NAS SMB File Share"; IP = "192.168.1.10"; Port = 445  },
    @{ Name = "NAS Reverse Proxy";  IP = "192.168.1.10"; Port = 80   },
    @{ Name = "NAS Uptime Kuma";    IP = "192.168.1.10"; Port = 3001 },
    @{ Name = "NAS n8n Automation"; IP = "192.168.1.10"; Port = 5678 },
    @{ Name = "NAS Beszel Hub";     IP = "192.168.1.10"; Port = 8090 },
    @{ Name = "Internet (1.1.1.1)"; IP = "1.1.1.1";       Port = 53   }
)

$results = foreach ($item in $checks) {
    $ok = (Test-NetConnection $item.IP -Port $item.Port -WarningAction SilentlyContinue).TcpTestSucceeded
    [PSCustomObject]@{
        Time   = (Get-Date -Format "yyyy-MM-dd HH:mm:ss")
        Device = $item.Name
        IP     = $item.IP
        Port   = $item.Port
        Status = if ($ok) { "ONLINE" } else { "DOWN" }
    }
}

# 1. โชว์เป็นตารางบนหน้าจอ
$results | Format-Table -AutoSize

# 2. ส่งออกเป็นไฟล์ CSV เปิดใน Excel ได้เลย
$csvPath = "C:\IT-Scripts\HealthCheck_$(Get-Date -Format 'yyyy-MM-dd').csv"
$results | Export-Csv -Path $csvPath -NoTypeInformation -Encoding UTF8
Write-Host "บันทึกรายงานแล้วที่: $csvPath" -ForegroundColor Cyan