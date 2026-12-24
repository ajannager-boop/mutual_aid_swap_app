# Basit statik HTTP sunucusu: build/web klasorunu localhost:5001 uzerinden yayinlar.
# Bagimsiz calisir (WMI/Start-Process ile arka planda baslatilabilir).
$ErrorActionPreference = 'Stop'
$root = Join-Path $PSScriptRoot 'build\web'
$port = 5001
$log = 'C:\tmp\serve_static.log'

if (-not (Test-Path -LiteralPath $root)) {
    "build/web bulunamadi. Once 'flutter build web --release' calistirin." | Out-File $log -Encoding utf8
    exit 1
}

# Eski dinleyiciyi kapat
Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue |
    Select-Object -ExpandProperty OwningProcess -Unique |
    ForEach-Object { Stop-Process -Id $_ -Force -ErrorAction SilentlyContinue }

$listener = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, $port)
$listener.Start()
"=== ServeStatic start $(Get-Date -Format 'HH:mm:ss') port=$port root=$root ===" | Out-File $log -Encoding utf8 -Append

while ($true) {
    $client = $listener.AcceptTcpClient()
    try {
        $stream = $client.GetStream()
        $reader = New-Object System.IO.StreamReader($stream)

        $requestLine = $reader.ReadLine()
        while ($true) {
            $line = $reader.ReadLine()
            if ($null -eq $line -or $line.Length -eq 0) { break }
        }

        $path = '/'
        if ($requestLine) {
            $parts = $requestLine.Split(' ')
            if ($parts.Length -ge 2) { $path = $parts[1] }
        }
        $path = $path.Split('?')[0]
        if ($path -eq '/') { $path = '/index.html' }

        $rel = [Uri]::UnescapeDataString($path).TrimStart('/').Replace('/', '\')
        $file = Join-Path $root $rel
        if (-not (Test-Path -LiteralPath $file)) {
            $file = Join-Path $root 'index.html'
        }

        $ext = [System.IO.Path]::GetExtension($file).ToLower()
        $ct = 'application/octet-stream'
        switch ($ext) {
            '.html' { $ct = 'text/html; charset=utf-8' }
            '.js'   { $ct = 'application/javascript' }
            '.json' { $ct = 'application/json' }
            '.wasm' { $ct = 'application/wasm' }
            '.png'  { $ct = 'image/png' }
            '.svg'  { $ct = 'image/svg+xml' }
            '.css'  { $ct = 'text/css' }
            '.ttf'  { $ct = 'font/ttf' }
            '.otf'  { $ct = 'font/otf' }
            '.ico'  { $ct = 'image/x-icon' }
            '.txt'  { $ct = 'text/plain; charset=utf-8' }
        }

        $bytes = [System.IO.File]::ReadAllBytes($file)
        $header = "HTTP/1.1 200 OK`r`nContent-Type: $ct`r`nContent-Length: $($bytes.Length)`r`nConnection: close`r`nCache-Control: no-cache`r`n`r`n"
        $hb = [System.Text.Encoding]::ASCII.GetBytes($header)
        $stream.Write($hb, 0, $hb.Length)
        $stream.Write($bytes, 0, $bytes.Length)
        $stream.Flush()
    } catch {
        # Istemci baglantisini kapat
    } finally {
        $client.Close()
    }
}
