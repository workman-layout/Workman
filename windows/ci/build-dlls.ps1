# The Workman Keyboard Layout created by OJ Bucao. <https://workmanlayout.org>
#
# Builds the keyboard DLLs from the .klc sources with kbdutool, the command line compiler
# inside Microsoft Keyboard Layout Creator (MSKLC). MSKLC is downloaded from Microsoft,
# checked against a pinned hash and unpacked without installing it.
#
#   ./windows/ci/build-dlls.ps1 -OutDir out     writes out/<name>/<arch>/<name>.dll

param([Parameter(Mandatory)][string]$OutDir)
$ErrorActionPreference = 'Stop'

$url = 'https://download.microsoft.com/download/6/f/5/6f5ce43a-e892-4fd1-b9a6-1a0cbb64e6e2/MSKLC.exe'
$sha256 = 'CD12A6B08066133DC4AD71BDCACCF1492E3D9A1DE93CF84B7B2824309F0D7255'

$tools = Join-Path ([IO.Path]::GetTempPath()) 'msklc'
New-Item $tools -ItemType Directory -Force | Out-Null
Invoke-WebRequest $url -OutFile "$tools\MSKLC.exe"
$actual = (Get-FileHash "$tools\MSKLC.exe" -Algorithm SHA256).Hash
if ($actual -ne $sha256) { throw "MSKLC.exe hash is $actual, expected $sha256" }

# MSKLC.exe is a 7z archive holding MSKLC.msi. "msiexec /a" only unpacks the files.
7z x -y "-o$tools\sfx" "$tools\MSKLC.exe" | Out-Null
$msi = "$tools\sfx\MSKLC\MSKLC.msi"
$unpack = Start-Process msiexec -ArgumentList '/a', "`"$msi`"", '/qn', "TARGETDIR=`"$tools\files`"" -Wait -PassThru
if ($unpack.ExitCode -ne 0) { throw "msiexec failed with exit code $($unpack.ExitCode)" }
$kbdutool = (Get-ChildItem "$tools\files" -Recurse -Filter kbdutool.exe | Select-Object -First 1).FullName
if (-not $kbdutool) { throw 'kbdutool.exe not found in the unpacked files' }

# Machine type from the PE header, to prove each DLL was built for the right processor.
function Get-Machine($path) {
    $bytes = [IO.File]::ReadAllBytes($path)
    [BitConverter]::ToUInt16($bytes, [BitConverter]::ToInt32($bytes, 0x3c) + 4)
}

$layouts = [ordered]@{ 'wm-us' = 'workman-us'; 'wm-p-us' = 'workman-p-us'; 'wm-uk' = 'workman-uk'; 'wm-p-uk' = 'workman-p-uk' }
$arches = [ordered]@{
    amd64 = @{ Flag = '-m'; Machine = 0x8664 }
    i386  = @{ Flag = '-x'; Machine = 0x014c }
    wow64 = @{ Flag = '-o'; Machine = 0x014c }
    ia64  = @{ Flag = '-i'; Machine = 0x0200 }
}

$failed = $false
foreach ($name in $layouts.Keys) {
    $klc = (Resolve-Path "windows/installer/$($layouts[$name])/$name.klc").Path
    foreach ($arch in $arches.Keys) {
        $dir = Join-Path $OutDir "$name/$arch"
        New-Item $dir -ItemType Directory -Force | Out-Null
        Push-Location $dir
        $log = & $kbdutool -u -w $arches[$arch].Flag $klc 2>&1
        Pop-Location
        $dll = Join-Path $dir "$name.dll"
        if (-not (Test-Path $dll)) {
            Write-Host "FAIL: $name $arch was not built"; $log | Write-Host; $failed = $true; continue
        }
        $machine = Get-Machine (Resolve-Path $dll).Path
        if ($machine -ne $arches[$arch].Machine) {
            Write-Host ("FAIL: $name $arch has machine type 0x{0:x4}" -f $machine); $failed = $true; continue
        }
        Write-Host "ok:   $name $arch built ($((Get-Item $dll).Length) bytes)"
    }
}
if ($failed) { exit 1 }
