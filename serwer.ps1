# Maly serwer WWW tylko dla tego komputera (localhost). Nie wymaga instalowania niczego ani praw administratora.
param([int]$Port = 8060, [switch]$BezPrzegladarki)
$kat = [IO.Path]::GetFullPath($PSScriptRoot)
$typy = @{ '.html'='text/html; charset=utf-8'; '.js'='text/javascript'; '.wasm'='application/wasm'; '.png'='image/png'; '.woff2'='font/woff2'; '.md'='text/plain; charset=utf-8' }
$s = $null
foreach ($p in $Port..($Port + 20)) {
  $s = New-Object System.Net.HttpListener; $s.Prefixes.Add("http://localhost:$p/")
  try { $s.Start(); $Port = $p; break } catch { $s = $null }
}
if ($null -eq $s) { Write-Host 'Nie znaleziono wolnego portu.'; exit 1 }
Write-Host "Gra dziala pod adresem http://localhost:$Port/"
Write-Host 'Zostaw to okno otwarte na czas gry. Zamkniecie okna wylacza serwer.'
if ($Port -ne 8060) { Write-Host "UWAGA: port 8060 jest zajety. Zapisy gry sa osobne dla kazdego portu." }
if (-not $BezPrzegladarki) { Start-Process "http://localhost:$Port/" }
while ($s.IsListening) {
  $k = $s.GetContext(); $o = $k.Response
  try {
    $n = [Uri]::UnescapeDataString($k.Request.Url.AbsolutePath).TrimStart('/'); if ($n -eq '') { $n = 'index.html' }
    $f = [IO.Path]::GetFullPath([IO.Path]::Combine($kat, $n))
    if (-not $f.StartsWith($kat + [IO.Path]::DirectorySeparatorChar) -or -not [IO.File]::Exists($f)) { $o.StatusCode = 404 }
    else {
      $t = $typy[[IO.Path]::GetExtension($f).ToLower()]; if (-not $t) { $t = 'application/octet-stream' }
      $o.ContentType = $t; $o.Headers.Add('Cache-Control', 'no-cache')
      $b = [IO.File]::ReadAllBytes($f); $o.ContentLength64 = $b.Length
      if ($k.Request.HttpMethod -ne 'HEAD') { $o.OutputStream.Write($b, 0, $b.Length) }
    }
  } catch { } finally { try { $o.Close() } catch { } }
}
