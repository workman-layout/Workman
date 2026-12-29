# The Workman Keyboard Layout created by OJ Bucao. <https://workmanlayout.org>
#
# Installs each amd64 keyboard DLL into the running Windows, asks Windows what every key
# types (ToUnicodeEx) and compares the answers with the .klc source. Both the DLL just built
# and the one committed to the repo are checked.
#
# It copies into System32 and writes to HKLM, so run it only on a throwaway machine such as
# a CI runner.
#
#   ./windows/ci/test-dlls.ps1 -BuiltDir out

param([Parameter(Mandatory)][string]$BuiltDir)
$ErrorActionPreference = 'Stop'

Add-Type @'
using System;
using System.Runtime.InteropServices;
using System.Text;
public static class Kbd {
    [DllImport("user32.dll", CharSet = CharSet.Unicode)]
    public static extern IntPtr LoadKeyboardLayoutW(string klid, uint flags);
    [DllImport("user32.dll")]
    public static extern uint MapVirtualKeyExW(uint code, uint mapType, IntPtr layout);
    [DllImport("user32.dll", CharSet = CharSet.Unicode)]
    public static extern int ToUnicodeEx(uint vk, uint scan, byte[] state, [Out] StringBuilder buffer,
                                         int size, uint flags, IntPtr layout);
}
'@

# A .klc column: "-1" is nothing, four hex digits are a code point, "@" marks a dead key.
function ConvertFrom-KlcColumn([string]$column) {
    if ($column -eq '-1') { return '' }
    if ($column.Length -gt 1) { $column = $column -replace '@$', '' }
    if ($column -match '^[0-9a-fA-F]{4}$') { return [string][char][Convert]::ToInt32($column, 16) }
    return $column
}

# Read-Klc <file> : the shift states the file declares, and for each scancode its columns.
function Read-Klc([string]$path) {
    $section = ''
    $states = @()
    $keys = [ordered]@{}
    foreach ($line in Get-Content $path) {
        $text = ($line -replace '\s*//.*$', '').Trim()
        if ($text -cmatch '^(SHIFTSTATE|LAYOUT|DEADKEY|KEYNAME|LIGATURE|ENDKBD)\b') { $section = $Matches[1]; continue }
        if ($section -eq 'SHIFTSTATE' -and $text -match '^\d+$') { $states += [int]$text }
        if ($section -eq 'LAYOUT') {
            $fields = $text -split '\s+'
            if ($fields[0] -match '^[0-9a-fA-F]{2}$') {
                $columns = @{}
                for ($i = 0; $i -lt $states.Count; $i++) { $columns[$states[$i]] = ConvertFrom-KlcColumn $fields[3 + $i] }
                $keys[$fields[0].ToLower()] = $columns
            }
        }
    }
    @{ States = $states; Keys = $keys }
}

function Get-Typed([IntPtr]$layout, [uint32]$scan, [int]$state) {
    $pressed = New-Object byte[] 256
    if ($state -band 1) { $pressed[0x10] = 0x80 }   # Shift
    if ($state -band 2) { $pressed[0x11] = 0x80 }   # Ctrl
    if ($state -band 4) { $pressed[0x12] = 0x80 }   # Alt
    $vk = [Kbd]::MapVirtualKeyExW($scan, 1, $layout)
    if ($vk -eq 0) { return '' }
    $buffer = New-Object System.Text.StringBuilder 8
    # Flag 4: do not change the keyboard state, so dead keys do not carry over.
    $count = [Kbd]::ToUnicodeEx($vk, $scan, $pressed, $buffer, $buffer.Capacity, 4, $layout)
    if ($count -eq 0) { return '' }
    $typed = $buffer.ToString()
    return $typed.Substring(0, [Math]::Min($typed.Length, [Math]::Abs($count)))
}

$script:installed = 0
function Install-Layout([string]$dll) {
    $n = $script:installed++
    $file = "wmci$n.dll"
    $klid = 'a{0:x3}0409' -f $n
    Copy-Item -LiteralPath $dll (Join-Path $env:SystemRoot "System32\$file") -Force
    $key = "HKLM:\SYSTEM\CurrentControlSet\Control\Keyboard Layouts\$klid"
    New-Item $key -Force | Out-Null
    Set-ItemProperty $key 'Layout File' $file
    Set-ItemProperty $key 'Layout Text' "Workman CI $file"
    Set-ItemProperty $key 'Layout Id' ('{0:x4}' -f (0xf0 + $n))
    # 0x80 is KLF_NOTELLSHELL.
    [Kbd]::LoadKeyboardLayoutW($klid, 0x80)
}

# Compare-Layout <layout handle> <parsed klc> : @{ Checked; Errors }.
function Compare-Layout([IntPtr]$layout, $klc) {
    $checked = 0
    $errors = @()
    foreach ($sc in $klc.Keys.Keys) {
        if ($sc -eq '53') { continue }   # numpad decimal: needs NumLock, not part of the layout
        foreach ($state in $klc.States) {
            if ($state -eq 2) { continue }   # Ctrl alone types control codes
            $want = $klc.Keys[$sc][$state]
            $got = Get-Typed $layout ([Convert]::ToUInt32($sc, 16)) $state
            $checked++
            if ($got -cne $want) { $errors += "scancode $sc state ${state}: typed '$got', .klc says '$want'" }
        }
    }
    @{ Checked = $checked; Errors = $errors }
}

$failed = $false

# Control: stock US QWERTY must not pass as Workman. If it does, this test proves nothing.
$us = [Kbd]::LoadKeyboardLayoutW('00000409', 0x80)
$control = Compare-Layout $us (Read-Klc 'windows/installer/workman-us/wm-us.klc')
if ($control.Errors.Count -eq 0) {
    Write-Host 'FAIL: control: stock US layout matched wm-us.klc'; $failed = $true
} else {
    Write-Host "ok:   control: stock US differs from wm-us.klc in $($control.Errors.Count) of $($control.Checked) checks"
}

$layouts = @(
    @{ Name = 'wm-us'; Dir = 'workman-us'; Committed = 'windows/installer/workman-us/resources/Workman (US) 1.0.3.40/Files/amd64/wm-us.dll' }
    @{ Name = 'wm-p-us'; Dir = 'workman-p-us'; Committed = 'windows/installer/workman-p-us/amd64/wm-p-us.dll' }
    @{ Name = 'wm-uk'; Dir = 'workman-uk'; Committed = 'windows/installer/workman-uk/amd64/wm-uk.dll' }
    @{ Name = 'wm-p-uk'; Dir = 'workman-p-uk'; Committed = 'windows/installer/workman-p-uk/amd64/wm-p-uk.dll' }
)

foreach ($l in $layouts) {
    $klc = Read-Klc "windows/installer/$($l.Dir)/$($l.Name).klc"
    $dlls = [ordered]@{ built = "$BuiltDir/$($l.Name)/amd64/$($l.Name).dll"; committed = $l.Committed }
    foreach ($kind in $dlls.Keys) {
        $label = "$($l.Name) $kind"
        $handle = Install-Layout $dlls[$kind]
        if ($handle -eq [IntPtr]::Zero) { Write-Host "FAIL: ${label}: Windows did not load it"; $failed = $true; continue }
        $result = Compare-Layout $handle $klc
        $top = -join (0x10..0x19 | ForEach-Object { Get-Typed $handle $_ 0 })
        if ($result.Checked -eq 0 -or $result.Errors.Count -gt 0) {
            Write-Host "FAIL: ${label}: $($result.Errors.Count) of $($result.Checked) checks differ (top row: $top)"
            $result.Errors | Select-Object -First 10 | ForEach-Object { Write-Host "error: ${label}: $_" }
            $failed = $true
        } else {
            Write-Host "ok:   ${label}: $($result.Checked) checks match the .klc (top row: $top)"
        }
    }
}
if ($failed) { exit 1 }
