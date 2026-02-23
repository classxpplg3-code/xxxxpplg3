$images = @('foto-batik.bmp', 'foto-maulid.jpg', 'foto-putih1.jpg', 'foto-putih2.jpg', 'foto-pramuka.jpg')
$galleryDir = "C:\Users\rajib zahir\OneDrive\Documents\puasa\images\gallery"

foreach ($img in $images) {
    $path = Join-Path $galleryDir $img
    if (Test-Path $path) {
        $bytes = [System.IO.File]::ReadAllBytes($path)
        $base64 = [Convert]::ToBase64String($bytes)
        $mime = if ($img -match 'bmp') { "image/bmp" } else { "image/jpeg" }
        $data = "data:$mime;base64,$base64"
        $outPath = "$path.txt"
        [System.IO.File]::WriteAllText($outPath, $data)
        Write-Output "Converted $img to $outPath"
    } else {
        Write-Output "File not found: $path"
    }
}
