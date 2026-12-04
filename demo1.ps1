$ErrorActionPreference = "Stop"
$Host.UI.RawUI.WindowTitle = "Powershell"

try {
    [Console]::CursorVisible = $false
    [Console]::ForegroundColor = "Green"
    [Console]::BackgroundColor = "Black"
    [Console]::Clear()
} catch {}

function Pause-Ms([int]$Milliseconds) {
    Start-Sleep -Milliseconds $Milliseconds
}

function Write-At([int]$X, [int]$Y, [string]$Text, [ConsoleColor]$Color = [ConsoleColor]::Green) {
    try {
        $w = [Console]::WindowWidth
        $h = [Console]::WindowHeight
        if ($Y -ge 0 -and $Y -lt $h) {
            [Console]::ForegroundColor = $Color
            [Console]::SetCursorPosition([Math]::Max(0, [Math]::Min($X, $w - 1)), $Y)
            $safe = $Text
            $max = [Math]::Max(0, $w - [Console]::CursorLeft)
            if ($safe.Length -gt $max) { $safe = $safe.Substring(0, $max) }
            [Console]::Write($safe)
        }
    } catch {}
}

function Show-CursorPause([int]$Seconds = 3) {
    $until = (Get-Date).AddSeconds($Seconds)
    while ((Get-Date) -lt $until) {
        try { [Console]::Write(" ") ; [Console]::SetCursorPosition([Console]::CursorLeft - 1, [Console]::CursorTop) } catch {}
        Pause-Ms 450
        try { [Console]::Write(" ") ; [Console]::SetCursorPosition([Console]::CursorLeft - 1, [Console]::CursorTop) } catch {}
        Pause-Ms 450
    }
}

function Type-Line([string]$Text, [int]$Delay = 38, [ConsoleColor]$Color = [ConsoleColor]::Green) {
    [Console]::ForegroundColor = $Color
    foreach ($ch in $Text.ToCharArray()) {
        [Console]::Write($ch)
        Pause-Ms $Delay
    }
    [Console]::Write(" ")
    Show-CursorPause 1
}

function Show-MatrixRain([int]$Seconds = 5) {
    [Console]::Clear()
    $w = [Console]::WindowWidth
    $h = [Console]::WindowHeight
    if ($w -lt 40 -or $h -lt 12) { return }

    $heads = New-Object int[] $w
    $lengths = New-Object int[] $w
    for ($x = 0; $x -lt $w; $x++) {
        $heads[$x] = Get-Random -Minimum (-$h) -Maximum 0
        $lengths[$x] = Get-Random -Minimum 5 -Maximum ([Math]::Max(6, [Math]::Floor($h / 2)))
    }

    $end = (Get-Date).AddSeconds($Seconds)
    while ((Get-Date) -lt $end) {
        for ($x = 0; $x -lt $w; $x++) {
            $y = $heads[$x]
            if ($y -ge 0 -and $y -lt $h) {
                Write-At $x $y (Get-Random -InputObject @('0','1')) ([ConsoleColor]::White)
            }
            $tail = $y - $lengths[$x]
            if ($tail -ge 0 -and $tail -lt $h) {
                Write-At $x $tail ' '
            }
            $heads[$x]++
            if ($heads[$x] -gt ($h + $lengths[$x])) {
                $heads[$x] = Get-Random -Minimum (-$h) -Maximum 0
                $lengths[$x] = Get-Random -Minimum 5 -Maximum ([Math]::Max(6, [Math]::Floor($h / 2)))
            }
        }
        Pause-Ms 45
    }
}

function Show-Hacked {
    [Console]::Clear()
    $art = @(
' _   _    _    ____ _  _______ ____  ',
'| | | |  / \  / ___| |/ / ____|  _ \ ',
'| |_| | / _ \| |   |   /|  _| | | | |',
'|  _  |/ ___ \ |___|   \| |___| |_| |',
'|_| |_/_/   \_\____|_|\_\_____|____/ '
    )
    $startY = [Math]::Max(0, [Math]::Floor(([Console]::WindowHeight - $art.Count) / 2))
    $startX = [Math]::Max(0, [Math]::Floor(([Console]::WindowWidth - 40) / 2))
    for ($i = 0; $i -lt $art.Count; $i++) {
        Write-At $startX ($startY + $i) $art[$i] ([ConsoleColor]::Green)
        Pause-Ms 100
    }
    Pause-Ms 2000

    $w = [Console]::WindowWidth
    $h = [Console]::WindowHeight
    for ($n = 0; $n -lt 75; $n++) {
        $x = Get-Random -Minimum 0 -Maximum $w
        $y = Get-Random -Minimum 0 -Maximum $h
        Write-At $x $y (Get-Random -InputObject @('0','1','*','+',' ')) ([ConsoleColor]::DarkGreen)
        Pause-Ms 18
    }
    [Console]::Clear()
}

function Show-GlitchList {
    $items = @(
        "Spyware;",
        "A Trojan;",
        "Ransomware;",
        "A keylogger;",
        "A Remote Access Trojan;",
        "A keylogger;"
    )
    $glitchChars = @('$','%','!','*','[',']','&')
    $startY = [Console]::CursorTop
    $maxWidth = 0
    foreach ($line in $items) { if ($line.Length -gt $maxWidth) { $maxWidth = $line.Length } }

    $lastDiagonal = ($maxWidth - 1) + ($items.Count - 1)
    for ($diagonal = 0; $diagonal -le $lastDiagonal; $diagonal++) {
        $cells = @()
        for ($row = 0; $row -lt $items.Count; $row++) {
            $column = $diagonal - $row
            if ($column -ge 0 -and $column -lt $items[$row].Length) {
                $character = [string]$items[$row][$column]
                if ($character -ne ' ') {
                    $cells += [pscustomobject]@{ X = $column; Y = ($startY + $row); Character = $character }
                }
            }
        }

        for ($frame = 0; $frame -lt 2; $frame++) {
            foreach ($cell in $cells) {
                Write-At $cell.X $cell.Y (Get-Random -InputObject $glitchChars) ([ConsoleColor]::DarkGreen)
            }
            Pause-Ms 35
        }

        foreach ($cell in $cells) {
            Write-At $cell.X $cell.Y $cell.Character ([ConsoleColor]::Green)
        }
        Pause-Ms 20
    }

    [Console]::SetCursorPosition(0, [Math]::Min(($startY + $items.Count), [Console]::WindowHeight - 1))
}

Show-MatrixRain 5
Show-Hacked

Type-Line "That's pretty cool right?" 42
[Console]::Clear()

Type-Line "I just executed a whole script on this computer in under 10 seconds." 34
[Console]::WriteLine()
Type-Line "That's cool in this demo. But if this was a malicious USB, within those 3 seconds, it could've installed:" 25

[Console]::WriteLine()
Show-GlitchList
[Console]::WriteLine()
[Console]::WriteLine()
Type-Line "Or... you know....... I could just format your C:\ drive....." 35
Pause-Ms 1000
[Console]::Clear()

Type-Line "And I don't just have the ability to type here or install something." 32
[Console]::WriteLine()
Type-Line "I can also open a page in your browser for example." 38

Pause-Ms 700
try {
    Start-Process -FilePath "msedge.exe" -ArgumentList "https://www.google.com" -ErrorAction Stop
} catch {
    Start-Process "https://www.google.com"
}

Pause-Ms 2200
try {
    $ws = New-Object -ComObject WScript.Shell
    [void]$ws.AppActivate("Google")
    Pause-Ms 350
    $ws.SendKeys("^l")
    Pause-Ms 150
    $ws.SendKeys("Like this")
    Pause-Ms 250
    $ws.SendKeys("{ENTER}")
} catch {
}

Pause-Ms 4000
try {
    [void]$ws.AppActivate("BadUSB Security Demonstration")
} catch {}

[Console]::Clear()
Type-Line "That was a harmless demonstration." 38
[Console]::WriteLine()
Type-Line "The same trust in external input can be abused by malicious devices." 32
[Console]::WriteLine()
Type-Line "Never plug in an unknown USB device. Lock your computer when unattended." 30
[Console]::WriteLine()
[Console]::WriteLine()
Type-Line "done" 25
[Console]::WriteLine()
[Console]::ForegroundColor = "DarkGreen"
[Console]::WriteLine("Press any key to close this demonstration...")
try { [void][Console]::ReadKey($true) } catch { Pause-Ms 5000 }

try { [Console]::CursorVisible = $true } catch {}
