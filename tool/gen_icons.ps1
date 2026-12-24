Add-Type -AssemblyName System.Drawing
$root = Split-Path -Parent $PSScriptRoot
$iconsDir = Join-Path $root 'web\icons'
New-Item -ItemType Directory -Force -Path $iconsDir | Out-Null

function New-PaylasIcon {
    param([int]$Size, [string]$OutPath, [double]$Pad)
    $bmp = [System.Drawing.Bitmap]::new($Size, $Size)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    $rect = [System.Drawing.Rectangle]::new(0, 0, $Size, $Size)
    $c1 = [System.Drawing.Color]::FromArgb(255, 0, 105, 92)
    $c2 = [System.Drawing.Color]::FromArgb(255, 38, 166, 154)
    $grad = [System.Drawing.Drawing2D.LinearGradientBrush]::new($rect, $c1, $c2, 45.0)
    $g.FillRectangle($grad, $rect)

    $w = $Size * (1.0 - 2.0 * $Pad)
    $x = $Size * $Pad
    $y = $Size * $Pad

    function Pt([double]$nx, [double]$ny) {
        return [System.Drawing.PointF]::new([single]($x + $nx * $w), [single]($y + $ny * $w))
    }

    $p0 = Pt 0.50 0.88
    $a1 = Pt 0.10 0.60; $a2 = Pt 0.02 0.26; $e1 = Pt 0.27 0.15
    $b1 = Pt 0.41 0.10; $b2 = Pt 0.50 0.25; $e2 = Pt 0.50 0.34
    $d1 = Pt 0.50 0.25; $d2 = Pt 0.59 0.10; $e3 = Pt 0.73 0.15
    $f1 = Pt 0.98 0.26; $f2 = Pt 0.90 0.60; $e4 = Pt 0.50 0.88

    $gp = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $gp.AddBezier($p0, $a1, $a2, $e1)
    $gp.AddBezier($e1, $b1, $b2, $e2)
    $gp.AddBezier($e2, $d1, $d2, $e3)
    $gp.AddBezier($e3, $f1, $f2, $e4)
    $gp.CloseFigure()

    $white = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::White)
    $g.FillPath($white, $gp)

    $bmp.Save($OutPath, [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose()
    $bmp.Dispose()
}

New-PaylasIcon -Size 192 -OutPath (Join-Path $iconsDir 'Icon-192.png') -Pad 0.0
New-PaylasIcon -Size 512 -OutPath (Join-Path $iconsDir 'Icon-512.png') -Pad 0.0
New-PaylasIcon -Size 192 -OutPath (Join-Path $iconsDir 'Icon-maskable-192.png') -Pad 0.16
New-PaylasIcon -Size 512 -OutPath (Join-Path $iconsDir 'Icon-maskable-512.png') -Pad 0.16
New-PaylasIcon -Size 64 -OutPath (Join-Path $root 'web\favicon.png') -Pad 0.0
Write-Host 'Icons OK v3'
