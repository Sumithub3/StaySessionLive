# StaySessionLive: click, nudge the cursor 4px right, wait 10s, click, nudge 4px left, wait 10s, repeat.
# Stop with Ctrl+C or by closing the window / ending the powershell process.
$px = 4; $gap = 10
Add-Type -AssemblyName System.Windows.Forms
Add-Type -Namespace W -Name M -MemberDefinition '[DllImport("user32.dll")] public static extern void mouse_event(uint f, uint x, uint y, uint d, UIntPtr e);'
while ($true) {
    [W.M]::mouse_event(2, 0, 0, 0, [UIntPtr]::Zero); [W.M]::mouse_event(4, 0, 0, 0, [UIntPtr]::Zero)   # left click
    $p = [Windows.Forms.Cursor]::Position
    [Windows.Forms.Cursor]::Position = New-Object Drawing.Point(($p.X + $px), $p.Y)                       # move right / left
    $px = -$px
    Start-Sleep -Seconds $gap
}
