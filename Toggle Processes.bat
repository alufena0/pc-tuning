@echo off
goto :MAIN

:: used with the windhawk mod "taskbar empty space clicks" clicking empty taskbar space triggers this script

:__PS_BEGIN__
$ErrorActionPreference = 'Stop'

$fluxPath = "C:\Users\Administrator\AppData\Local\FluxSoftware\Flux\flux.exe"

$running = @(Get-Process -Name flux -ErrorAction SilentlyContinue)
if ($running.Count -eq 0) {
    exit 0
}

Start-Process -FilePath $fluxPath

Add-Type -TypeDefinition @'
using System;
using System.Text;
using System.Runtime.InteropServices;

public static class FluxWindowCloser {
    private delegate bool EnumWindowsProc(IntPtr hWnd, IntPtr lParam);

    [DllImport("user32.dll")]
    private static extern bool EnumWindows(
        EnumWindowsProc callback, IntPtr lParam);

    [DllImport("user32.dll", CharSet = CharSet.Unicode)]
    private static extern int GetWindowText(
        IntPtr hWnd, StringBuilder text, int count);

    [DllImport("user32.dll")]
    private static extern uint GetWindowThreadProcessId(
        IntPtr hWnd, out uint processId);

    [DllImport("user32.dll", SetLastError = true)]
    public static extern bool PostMessage(
        IntPtr hWnd, uint msg, IntPtr wParam, IntPtr lParam);

    public static IntPtr FindFluxWindow(uint[] processIds) {
        IntPtr found = IntPtr.Zero;

        EnumWindows(delegate(IntPtr hWnd, IntPtr lParam) {
            uint pid;
            GetWindowThreadProcessId(hWnd, out pid);

            if (Array.IndexOf(processIds, pid) < 0)
                return true;

            StringBuilder title = new StringBuilder(512);
            GetWindowText(hWnd, title, title.Capacity);

            if (title.ToString().IndexOf(
                "f.lux:", StringComparison.OrdinalIgnoreCase) >= 0) {
                found = hWnd;
                return false;
            }

            return true;
        }, IntPtr.Zero);

        return found;
    }
}
'@

$deadline = (Get-Date).AddSeconds(10)
$hwnd = [IntPtr]::Zero

do {
    $ids = @(
        Get-Process -Name flux -ErrorAction SilentlyContinue |
        ForEach-Object { [uint32]$_.Id }
    )

    if ($ids.Count -gt 0) {
        $hwnd = [FluxWindowCloser]::FindFluxWindow([uint32[]]$ids)
    }

    if ($hwnd -eq [IntPtr]::Zero) {
        Start-Sleep -Milliseconds 250
    }
} while ($hwnd -eq [IntPtr]::Zero -and (Get-Date) -lt $deadline)

if ($hwnd -eq [IntPtr]::Zero) {
    exit 2
}

[void][FluxWindowCloser]::PostMessage(
    $hwnd, 0x0010, [IntPtr]::Zero, [IntPtr]::Zero
)

$deadline = (Get-Date).AddSeconds(5)

do {
    Start-Sleep -Milliseconds 250
    $remaining = @(Get-Process -Name flux -ErrorAction SilentlyContinue)
} while ($remaining.Count -gt 0 -and (Get-Date) -lt $deadline)

if ($remaining.Count -gt 0) {
    exit 3
}

exit 0
:__PS_END__

:MAIN
tasklist /fi "imagename eq Rainmeter.exe" | find /i "Rainmeter.exe" >nul && goto stop
tasklist /fi "imagename eq LibreHardwareMonitor.exe" | find /i "LibreHardwareMonitor.exe" >nul && goto stop
tasklist /fi "imagename eq flux.exe" | find /i "flux.exe" >nul && goto stop
goto start

:stop
powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "$f='%~f0';$s=[IO.File]::ReadAllText($f);$b=':__PS_BEGIN__';$e=':__PS_END__';$i=$s.IndexOf($b);$j=$s.IndexOf($e,$i);if($i -lt 0 -or $j -lt 0){exit 10};Invoke-Expression $s.Substring($i+$b.Length,$j-$i-$b.Length)" >nul 2>&1

if errorlevel 1 goto end

taskkill /f /im Rainmeter.exe >nul 2>&1
taskkill /f /im LibreHardwareMonitor.exe >nul 2>&1
timeout /t 1 /nobreak >nul
net stop R0LibreHardwareMonitor >nul 2>&1
goto end

:start
start "" /min "C:\Program Files (x86)\Rainmeter\Rainmeter.exe"
start "" /min "C:\Program Files (x86)\Libre Hardware Monitor\LibreHardwareMonitor.exe"
start "" "C:\Users\Administrator\AppData\Local\FluxSoftware\Flux\flux.exe" /noshow

:end
exit /b
