<#
.SYNOPSIS
    Sincroniza la maqueta con el tema hijo cafe-alegra-child, regenera cafe-alegra-child.zip
    y lo sube automáticamente al WordPress de staging.

.DESCRIPTION
    Lee las credenciales desde .env.wp.local (archivo local ignorado por Git) o desde
    variables de entorno (WP_URL, WP_USER, WP_PASS).
#>
param(
    [switch]$SkipSync,
    [switch]$SkipBump,
    [switch]$ZipOnly
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$envFile  = Join-Path $repoRoot ".env.wp.local"
$themeDir = Join-Path $repoRoot "wp-content\themes\cafe-alegra-child"
$zipPath  = Join-Path $repoRoot "cafe-alegra-child.zip"
$styleCss = Join-Path $themeDir "style.css"

# Cargar variables desde .env.wp.local si existe
$cfg = @{}
if (Test-Path $envFile) {
    Get-Content $envFile | ForEach-Object {
        $line = $_.Trim()
        if ($line -and -not $line.StartsWith("#") -and $line.Contains("=")) {
            $idx = $line.IndexOf("=")
            $k = $line.Substring(0, $idx).Trim()
            $v = $line.Substring($idx + 1).Trim()
            $cfg[$k] = $v
        }
    }
}

$baseUrl = if ($env:WP_URL)  { $env:WP_URL }  elseif ($cfg["WP_URL"])  { $cfg["WP_URL"] }  else { "https://cafealegra.cl/myfreshinstall02" }
$wpUser  = if ($env:WP_USER) { $env:WP_USER } elseif ($cfg["WP_USER"]) { $cfg["WP_USER"] } else { "" }
$wpPass  = if ($env:WP_PASS) { $env:WP_PASS } elseif ($cfg["WP_PASS"]) { $cfg["WP_PASS"] } else { "" }

# 1. Sincronizar raíz -> tema hijo
if (-not $SkipSync) {
    Write-Output "[1/5] Sincronizando HTML y assets de la raíz hacia wp-content/themes/cafe-alegra-child/..."
    $pagesDir = Join-Path $themeDir "pages"
    New-Item -ItemType Directory -Force -Path $pagesDir | Out-Null
    Get-ChildItem -Path $repoRoot -Filter "*.html" -File | ForEach-Object {
        Copy-Item -Path $_.FullName -Destination (Join-Path $pagesDir $_.Name) -Force
    }
    foreach ($sub in @("assets\css\styles.css", "assets\js\main.js", "assets\js\products.js")) {
        $srcFile = Join-Path $repoRoot $sub
        $dstFile = Join-Path $themeDir $sub
        if (Test-Path $srcFile) {
            New-Item -ItemType Directory -Force -Path (Split-Path -Parent $dstFile) | Out-Null
            Copy-Item -Path $srcFile -Destination $dstFile -Force
        }
    }
    $rootImg = Join-Path $repoRoot "assets\img"
    $themeImg = Join-Path $themeDir "assets\img"
    if (Test-Path $rootImg) {
        New-Item -ItemType Directory -Force -Path $themeImg | Out-Null
        Get-ChildItem -Path $rootImg -File | ForEach-Object {
            $dst = Join-Path $themeImg $_.Name
            if (-not (Test-Path $dst) -or (Get-FileHash $_.FullName).Hash -ne (Get-FileHash $dst).Hash) {
                Copy-Item -Path $_.FullName -Destination $dst -Force
            }
        }
    }
}

# 2. Incrementar versión en style.css (para que WordPress refresque caché)
if (-not $SkipBump) {
    $cssText = Get-Content $styleCss -Raw -Encoding UTF8
    if ($cssText -match 'Version:\s*(\d+)\.(\d+)\.(\d+)') {
        $newVer = "$($Matches[1]).$($Matches[2]).$([int]$Matches[3] + 1)"
        $cssText = [regex]::Replace($cssText, 'Version:\s*\d+\.\d+\.\d+', "Version: $newVer", 1)
        [System.IO.File]::WriteAllText($styleCss, $cssText, [System.Text.UTF8Encoding]::new($false))
        Write-Output "[2/5] Versión actualizada en style.css -> $newVer"
    }
}

# 3. Regenerar cafe-alegra-child.zip con rutas '/' compatibles con Linux/WordPress
Write-Output "[3/5] Generando cafe-alegra-child.zip..."
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
$zip = [System.IO.Compression.ZipFile]::Open($zipPath, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    Get-ChildItem -Path $themeDir -Recurse -File | Sort-Object FullName | ForEach-Object {
        $rel = $_.FullName.Substring($themeDir.Length + 1).Replace('\', '/')
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
            $zip, $_.FullName, "cafe-alegra-child/$rel", [System.IO.Compression.CompressionLevel]::Optimal
        ) | Out-Null
    }
} finally {
    $zip.Dispose()
}
Write-Output "      Paquete generado: $zipPath ($((Get-Item $zipPath).Length) bytes)"

if ($ZipOnly) {
    Write-Output "Modo -ZipOnly finalizado."
    exit 0
}

if (-not $wpUser -or -not $wpPass) {
    Write-Error "Faltan WP_USER o WP_PASS. Configúralos en .env.wp.local (ignorado por Git) o como variables de entorno."
    exit 1
}

# 4. Iniciar sesión en WP-Admin y subir el zip
$tmpDir = Join-Path ([System.IO.Path]::GetTempPath()) ("ca-wp-deploy-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force -Path $tmpDir | Out-Null
$cookieJar     = Join-Path $tmpDir "cookies.txt"
$loginHtml     = Join-Path $tmpDir "login.html"
$installHtml   = Join-Path $tmpDir "install.html"
$uploadHtml    = Join-Path $tmpDir "upload.html"
$overwriteHtml = Join-Path $tmpDir "overwrite.html"

try {
    $basePath = ([Uri]$baseUrl).AbsolutePath.TrimEnd('/')
    Write-Output "[4/5] Conectando a $baseUrl/wp-admin/..."
    curl.exe -sS -L -c $cookieJar -b $cookieJar "$baseUrl/wp-login.php" -o $loginHtml
    $loginBody = Get-Content $loginHtml -Raw -Encoding UTF8
    if ($loginBody -match 'captcha|turnstile|recaptcha|hcaptcha|verify you are human') {
        throw "Bloqueado por CAPTCHA / verificación anti-bot en wp-login.php."
    }

    curl.exe -sS -L -c $cookieJar -b $cookieJar `
        -o $installHtml `
        --data-urlencode "log=$wpUser" `
        --data-urlencode "pwd=$wpPass" `
        --data-urlencode "wp-submit=Acceder" `
        --data-urlencode "redirect_to=$baseUrl/wp-admin/theme-install.php" `
        --data-urlencode "testcookie=1" `
        "$baseUrl/wp-login.php"

    $installBody = Get-Content $installHtml -Raw -Encoding UTF8
    if ($installBody -match 'id="login_error"') {
        throw "Error de autenticación en WP-Admin. Revisa WP_USER y WP_PASS en .env.wp.local."
    }

    $nonceMatch = [regex]::Match($installBody, 'name="_wpnonce"\s+value="([a-zA-Z0-9]+)"')
    if (-not $nonceMatch.Success) {
        throw "No se encontró el _wpnonce para subir temas en theme-install.php."
    }
    $nonce = $nonceMatch.Groups[1].Value

    Write-Output "[5/5] Subiendo cafe-alegra-child.zip a WordPress..."
    curl.exe -sS -L -c $cookieJar -b $cookieJar `
        -o $uploadHtml `
        -F "_wpnonce=$nonce" `
        -F "_wp_http_referer=$basePath/wp-admin/theme-install.php" `
        -F "themezip=@$zipPath;type=application/zip" `
        -F "install-theme-submit=Instalar ahora" `
        "$baseUrl/wp-admin/update.php?action=upload-theme"

    $uploadBody = Get-Content $uploadHtml -Raw -Encoding UTF8
    $owMatch = [regex]::Match($uploadBody, 'href="([^"]*action=upload-theme[^"]*overwrite=update-theme[^"]*)"')
    if ($owMatch.Success) {
        $owUrl = [System.Net.WebUtility]::HtmlDecode($owMatch.Groups[1].Value)
        if ($owUrl -notmatch '^https?://') {
            $owUrl = "$baseUrl/wp-admin/$($owUrl.TrimStart('/'))"
        }
        curl.exe -sS -L -c $cookieJar -b $cookieJar -o $overwriteHtml "$owUrl"
        $finalBody = Get-Content $overwriteHtml -Raw -Encoding UTF8
    } else {
        $finalBody = $uploadBody
    }

    if ($finalBody -match 'actualiz.*correctamente|instal.*correctamente|Theme updated successfully|Theme installed successfully') {
        Write-Output "OK: Tema hijo actualizado correctamente en $baseUrl/"
        $liveStyle = curl.exe -sS "$baseUrl/wp-content/themes/cafe-alegra-child/style.css"
        if ($liveStyle -match 'Version:\s*([^\r\n]+)') {
            Write-Output "    Versión activa en vivo: $($Matches[1])"
        }
    } else {
        throw "WordPress no devolvió confirmación de actualización exitosa. Revisa wp-admin manualmente."
    }
} finally {
    Remove-Item -Path $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
}
