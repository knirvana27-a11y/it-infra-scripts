# สคริปต์เก็บสเปกเครื่องอัตโนมัติ (IT Asset Inventory)
$cs   = Get-CimInstance Win32_ComputerSystem
$bios = Get-CimInstance Win32_BIOS
$cpu  = Get-CimInstance Win32_Processor | Select-Object -First 1
$os   = Get-CimInstance Win32_OperatingSystem
$disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
$nic  = Get-CimInstance Win32_NetworkAdapterConfiguration -Filter "IPEnabled=True" | Where-Object { $_.DefaultIPGateway } | Select-Object -First 1

$info = [PSCustomObject]@{
    Date        = (Get-Date -Format "yyyy-MM-dd HH:mm")
    PC_Name     = $cs.Name
    User        = $cs.UserName
    Brand_Model = "$($cs.Manufacturer) $($cs.Model)"
    SerialNo    = $bios.SerialNumber
    CPU         = $cpu.Name.Trim()
    RAM_GB      = [math]::Round($cs.TotalPhysicalMemory / 1GB, 0)
    DiskC_Total = [math]::Round($disk.Size / 1GB, 0)
    DiskC_Free  = [math]::Round($disk.FreeSpace / 1GB, 0)
    Windows     = $os.Caption
    IP          = $nic.IPAddress[0]
    MAC         = $nic.MACAddress
}

# แสดงบนหน้าจอเป็นรายการอ่านง่าย
$info | Format-List

# เซฟต่อท้ายลงไฟล์ Excel (ใช้ -Append เพื่อรันหลายเครื่องแล้วรวมในไฟล์เดียว!)
$outFile = "C:\IT-Scripts\AssetInventory.csv"
$info | Export-Csv -Path $outFile -NoTypeInformation -Encoding UTF8 -Append
Write-Host "บันทึกข้อมูลเครื่องนี้ลง $outFile เรียบร้อย!" -ForegroundColor Green