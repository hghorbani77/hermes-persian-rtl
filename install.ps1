# Hermes Persian RTL — Windows installer | اسکریپت نصب ویندوز
# Installs the plugin + fa locale into your Hermes home and sets Persian defaults.
# افزونه و لوکال فارسی را در پوشهٔ هرمس نصب و گزینه‌های پیش‌فرض فارسی را ست می‌کند.
$ErrorActionPreference = 'Stop'
$HermesHome = if ($env:HERMES_HOME) { $env:HERMES_HOME } else { Join-Path $env:LOCALAPPDATA 'hermes' }
$dest = Join-Path $HermesHome 'desktop-plugins\persian-rtl'
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'desktop\plugin.js') $dest -Force
Copy-Item (Join-Path $PSScriptRoot 'fonts\OFL.txt') (Join-Path $dest 'OFL.txt') -Force
$loc = Join-Path $HermesHome 'locales'
New-Item -ItemType Directory -Force -Path $loc | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'locales\fa.yaml') $loc -Force
if (Get-Command hermes -ErrorAction SilentlyContinue) {
    hermes config set display.language fa
    hermes config set desktop.font_family Vazirmatn
}
Write-Host 'Installed successfully. Restart Hermes Desktop, then check Settings > Appearance > Language = فارسی.'
Write-Host 'نصب انجام شد. هرمس دسکتاپ را ری‌استارت کنید و تنظیمات > ظاهر > زبان را روی «فارسی» بگذارید.'
