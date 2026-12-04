# GitHub-hosted Windows runners can put RUNNER_TEMP on ReFS. Only the
# archive, build inputs and copied reports may rely on that location.
function Select-TestVolumes($Disks) {
    $Disks | Where-Object {
        $_.DriveType -eq 3 -and $_.FileSystem -eq 'NTFS' -and $_.DeviceID -match '^[A-Z]:$'
    } | Sort-Object FreeSpace -Descending
}

function Initialize-TestVolumes {
    param([switch]$UseVirtualSecondVolume)
    $disks = @(Get-CimInstance Win32_LogicalDisk)
    $disks | Format-Table DeviceID, DriveType, FileSystem, FreeSpace | Out-Host
    $volumes = @(Select-TestVolumes $disks)
    if (!$volumes.Count) { throw 'A local fixed NTFS volume is required for the primary test root' }
    $name = 'md-' + [guid]::NewGuid().ToString('N').Substring(0, 12)
    $primary = Join-Path ($volumes[0].DeviceID + '\') $name
    New-Item -ItemType Directory -Path $primary -ErrorAction Stop | Out-Null
    "CI_PRIMARY_ROOT=$primary" >> $env:GITHUB_ENV

    if ($UseVirtualSecondVolume -or $volumes.Count -lt 2) {
        # Back the new disk with the verified NTFS volume. Record ownership
        # before attachment so a later setup failure still runs cleanup.
        $letter = 90..68 | ForEach-Object { [string][char]$_ } |
            Where-Object { $disks.DeviceID -notcontains ($_ + ':') -and !(Test-Path ($_ + ':\')) } |
            Select-Object -First 1
        if (!$letter) { throw 'No unused drive letter for the second NTFS volume' }
        $vhd = Join-Path $primary 'second.vhdx'
        if (Test-Path -LiteralPath $vhd) { throw 'Refuse to reuse an existing virtual disk' }
        $script = Join-Path $primary 'create.txt'
        @(
            "create vdisk file=""$vhd"" maximum=512 type=expandable"
            "select vdisk file=""$vhd"""
            'attach vdisk'
            'create partition primary'
            'format fs=ntfs quick label=DESIGN_TEST'
            "assign letter=$letter"
            'exit'
        ) | Set-Content -Encoding ascii -LiteralPath $script
        "CI_OWNED_TEST_VHD=$vhd" >> $env:GITHUB_ENV
        diskpart /s $script | Out-Host
        if ($LASTEXITCODE -ne 0) { throw 'Creating the second NTFS volume failed' }
        $mounted = Get-CimInstance Win32_LogicalDisk | Where-Object DeviceID -eq ($letter + ':')
        $second = Select-TestVolumes $mounted
    } else {
        $second = $volumes[1]
    }
    if (!$second -or $second.DeviceID -eq $volumes[0].DeviceID) {
        throw 'Two distinct fixed NTFS volumes are required'
    }
    $firstId = (Get-Volume -DriveLetter ($volumes[0].DeviceID[0])).UniqueId
    $secondId = (Get-Volume -DriveLetter ($second.DeviceID[0])).UniqueId
    if (!$firstId -or !$secondId -or $firstId -eq $secondId) {
        throw 'The selected drives must have distinct volume identities'
    }
    $secondary = Join-Path ($second.DeviceID + '\') $name
    New-Item -ItemType Directory -Path $secondary -ErrorAction Stop | Out-Null
    Write-Host "NTFS test roots: $primary and $secondary"
    "MECH_DESIGN_WINDOWS_SECOND_NTFS_ROOT=$secondary" >> $env:GITHUB_ENV
    "TEMP=$primary" >> $env:GITHUB_ENV
    "TMP=$primary" >> $env:GITHUB_ENV
    "TMPDIR=$primary" >> $env:GITHUB_ENV
}

function Dismount-TestVolume {
    $vhd = $env:CI_OWNED_TEST_VHD
    $expected = Join-Path $env:CI_PRIMARY_ROOT 'second.vhdx'
    if ($vhd -ne $expected) { throw 'Owned virtual disk path mismatch' }
    if (!(Test-Path -LiteralPath $vhd -PathType Leaf)) { return }
    $script = Join-Path $env:CI_PRIMARY_ROOT 'detach.txt'
    @("select vdisk file=""$vhd""", 'detach vdisk', 'exit') |
        Set-Content -Encoding ascii -LiteralPath $script
    diskpart /s $script | Out-Host
    if ($LASTEXITCODE -ne 0) { throw 'Owned virtual disk detach failed' }
}
